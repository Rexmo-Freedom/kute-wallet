import AppIntents
import Flutter
import Foundation

// Only navigation crosses this channel. The wallet still requires unlock and
// chooses the current wallet. Nothing is returned to Siri or the lock screen.
@MainActor
enum WalletShortcuts {
  private static var channel: FlutterMethodChannel?
  private static var pending: String?
  private static var expires: TimeInterval = 0

  static func register(_ registrar: FlutterPluginRegistrar) {
    let events = FlutterMethodChannel(name: "kute/shortcuts", binaryMessenger: registrar.messenger())
    channel = events
    events.setMethodCallHandler { call, result in
      guard call.method == "take" else {
        result(FlutterMethodNotImplemented)
        return
      }
      let next = expires > ProcessInfo.processInfo.systemUptime ? pending : nil
      pending = nil
      result(next)
    }
  }

  static func show(_ destination: String) {
    pending = destination
    expires = ProcessInfo.processInfo.systemUptime + 60
    channel?.invokeMethod("ready", arguments: nil)
  }
}

@available(iOS 16.0, *)
struct ShowKuteDollars: AppIntent {
  static let title: LocalizedStringResource = "Show Dollars"
  static let authenticationPolicy: IntentAuthenticationPolicy = .requiresAuthentication
  static let openAppWhenRun = true

  @MainActor
  func perform() async throws -> some IntentResult {
    WalletShortcuts.show("dollars")
    return .result()
  }
}

@available(iOS 16.0, *)
struct ShowKuteBitcoin: AppIntent {
  static let title: LocalizedStringResource = "Show Bitcoin"
  static let authenticationPolicy: IntentAuthenticationPolicy = .requiresAuthentication
  static let openAppWhenRun = true

  @MainActor
  func perform() async throws -> some IntentResult {
    WalletShortcuts.show("bitcoin")
    return .result()
  }
}

@available(iOS 16.0, *)
struct KuteAppShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    AppShortcut(intent: ShowKuteDollars(), phrases: [
      "Show my dollars in \(.applicationName)"
    ], shortTitle: "Show Dollars", systemImageName: "dollarsign.circle")
    AppShortcut(intent: ShowKuteBitcoin(), phrases: [
      "Show my bitcoin in \(.applicationName)"
    ], shortTitle: "Show Bitcoin", systemImageName: "bitcoinsign.circle")
  }
}
