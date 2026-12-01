require 'digest'
require 'fileutils'
require 'pathname'

# Scoped to breez-sdk-spark-flutter v0.29.0, commit b9652a54c1b2edbc105405883a39ee514b551222.
# Re-reviewed on the bump: BreezSdkSparkPasskeyPlugin.swift is unchanged since
# v0.23.0 (5943a3e7); PasskeyAssertionCore.swift changed in v0.29.0 only where
# upstream adopted the throwing randomBytes and its `try` call sites, which this
# patch used to add itself.
# Sources are read-only: CocoaPods compiles generated copies inside Pods instead
# of modifying Flutter's shared package cache. An SDK change needs a new review.
module BreezPasskeyPatch
  HASHES = {
    'PasskeyAssertionCore.swift' => '5cdac9c54ef948f1c4a2b7f7a1dd0bdd383f573a67f62167cd24b517cb120c49', # gitleaks:allow -- public SDK source SHA-256
    'BreezSdkSparkPasskeyPlugin.swift' => '7cb4d8acde28c65a4b3a25bd722b78b12d77bef1d888f8bb65de7727b06a9b21' # gitleaks:allow -- public SDK source SHA-256
  }.freeze

  def self.replace_once(source, before, after)
    raise "Breez passkey patch no longer matches: #{before.lines.first.strip}" unless source.scan(before).length == 1

    source.sub(before, after)
  end

  def self.transform(name, source)
    # Upstream's standalone ObjC module is already in the CocoaPods umbrella.
    # This also accepts a cache normalized by the previous build-only hook.
    source = source.sub(/^import PasskeyPRFHelperObjC\r?\n/, '')
    unless Digest::SHA256.hexdigest(source) == HASHES.fetch(name)
      raise "Unreviewed Breez passkey source #{name}; review the SDK before building"
    end

    if name == 'PasskeyAssertionCore.swift'
      # Upstream (v0.29.0) already throws from makeAssertionRequest and
      # randomBytes and `try`s every call site; only the user-verification
      # requirement and the injectable, all-or-nothing randomBytes remain ours.
      source = replace_once(source,
        'let request = provider.createCredentialAssertionRequest(challenge: try Self.randomBytes(count: 32))',
        "let request = provider.createCredentialAssertionRequest(challenge: try Self.randomBytes(count: 32))\n        request.userVerificationPreference = .required")
      source = replace_once(source,
        "            userID: resolvedUserId\n        )",
        "            userID: resolvedUserId\n        )\n        request.userVerificationPreference = .required")
      source = replace_once(source, <<~'BEFORE'.chomp, <<~'AFTER'.chomp)
        private static func randomBytes(count: Int) throws -> Data {
                var bytes = [UInt8](repeating: 0, count: count)
                let status = SecRandomCopyBytes(kSecRandomDefault, count, &bytes)
                guard status == errSecSuccess else {
                    throw PasskeyAssertionError.generic(
                        "Secure random generation failed (OSStatus \(status))"
                    )
                }
                return Data(bytes)
            }
      BEFORE
        public static func randomBytes(
                count: Int,
                generator: (Int, UnsafeMutableRawPointer) -> OSStatus = {
                    SecRandomCopyBytes(kSecRandomDefault, $0, $1)
                }
            ) throws -> Data {
                guard count > 0 else {
                    throw PasskeyAssertionError.generic("Invalid random byte count")
                }
                var bytes = Data(count: count)
                let status = bytes.withUnsafeMutableBytes { buffer in
                    generator(buffer.count, buffer.baseAddress!)
                }
                guard status == errSecSuccess else {
                    throw PasskeyAssertionError.generic("Secure random generation failed")
                }
                return bytes
            }
      AFTER
    else
      source = replace_once(source, 'if #available(iOS 18.0, *) {', 'if #available(iOS 18.4, *) {')
      source = replace_once(source,
        'public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {',
        <<~'SWIFT'.chomp)
          public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
                  if call.method == "createPasskey" || call.method == "deriveSeeds" {
                      guard #available(iOS 18.4, *) else {
                          result(FlutterError(code: "ERR_PRF_NOT_SUPPORTED",
                              message: "Passkey PRF requires iOS 18.4 or newer", details: nil))
                          return
                      }
                  }
        SWIFT
    end
    source
  end

  def self.install!(installer, ios_dir:)
    targets = installer.pods_project.targets.select { |target| target.name == 'breez_sdk_spark_flutter' }
    raise 'Expected exactly one Breez SDK CocoaPods target' unless targets.length == 1

    source_dir = File.join(ios_dir, '.symlinks/plugins/breez_sdk_spark_flutter/ios/Classes')
    output_dir = installer.sandbox.root.join('KutePasskey')
    replacements = HASHES.keys.map do |name|
      refs = targets.first.source_build_phase.files_references.select { |ref| File.basename(ref.path) == name }
      raise "Expected exactly one Breez compile reference for #{name}" unless refs.length == 1

      [refs.first, name, transform(name, File.binread(File.join(source_dir, name)))]
    end
    FileUtils.mkdir_p(output_dir)
    replacements.each do |ref, name, source|
      destination = output_dir.join(name)
      File.binwrite(destination, source)
      ref.source_tree = 'SOURCE_ROOT'
      ref.path = destination.relative_path_from(installer.pods_project.path.dirname).to_s
    end
  end
end
