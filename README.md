# Kute

Kute is a self-custodial Bitcoin wallet built with Flutter. On-chain savings
wallets use native BDK; Lightning and Spark use the Breez SDK. Wallets can be
backed by a passkey instead of a written 12-word phrase, and Ledger hardware
wallets are supported. Alongside Bitcoin, the app has Dollars (a USD stablecoin
balance), Predictions (Polymarket) and Investing (Hyperliquid). Orchestra
handles transfers between networks and venues, and Cash App purchases are
offered where available. Sal is an optional assistant that explains markets;
no private wallet data is sent to it. Provider availability comes from the
backend's runtime policy.

## Development

Prerequisites:

- Flutter from `.fvmrc`, installed with [fvm](https://fvm.app). A newer global
  Flutter rewrites `pubspec.lock` and `Podfile.lock`.
- For Android: JDK 17, Android SDK platform 37, build-tools 36.0.0,
  NDK 28.2.13676358, and Rust 1.96 with the `aarch64-linux-android`,
  `armv7-linux-androideabi` and `x86_64-linux-android` targets (the Breez SDK
  builds through cargokit).

CI pins these versions in `.github/actions/flutter-setup/action.yml`. Commit
`pubspec.lock`; dependency resolution must not silently change it.

In a fresh checkout without local configuration:

```sh
python3 .github/scripts/configure.py fixture
fvm flutter pub get --enforce-lockfile
fvm flutter gen-l10n
fvm flutter analyze --no-pub --no-fatal-infos
fvm flutter test --no-pub
fvm flutter build apk --debug --no-pub
```

The fixture writes `.env`, `lib/firebase_options.dart` and
`android/app/google-services.json` with placeholder values. It only lets the
project compile and run its tests; it is not a working wallet configuration.
A working app needs Kute's backend (`BACKEND`) and a Breez API key
(`BREEZ_API_KEY`). The fixture does not write `GoogleService-Info.plist`, so
iOS and macOS builds from a fresh checkout also need one in `ios/Runner/` and
`macos/Runner/`. `.env.sample` lists every key the app reads from `.env`.
The helper refuses to overwrite existing files. Keep real configuration and
signing files outside Git.

## Assistant connections

For a staging build, set `BACKEND` to the HTTPS origin of the matching
OAuth server. The server must expose `/mcp` and register each supported
assistant and its redirect URI. The connector is off by default.

```sh
fvm flutter run -d chrome --dart-define=KUTE_MCP=true
fvm flutter test --no-pub --dart-define=KUTE_MCP=true test/screens/settings/connected_ais_test.dart test/screens/settings/connector_setup_test.dart
```

Set `--dart-define=KUTE_MCP_ASSISTANTS=chatgpt,claude` for the
two-client staging issuer. Other builds default to all four providers.
Use the same list as the issuer’s registered callbacks. A configured
wallet needs its own Breez SDK key in the local, ignored `.env` file.
A key in the backend’s hosting environment cannot initialize the web SDK.

Unlock the spending wallet and open **Search → Connect your AI**. Selecting
**Claude** opens a prefilled form. Selecting **ChatGPT** shows the setup
steps in English or Portuguese. Choose **Copy URL and open ChatGPT** to
copy the public connector URL and open Plugins.

1. In the top right of Plugins, choose **Add → Add custom MCP server**.
2. Set **Name** to **Kute Staging** for staging. Paste the copied URL into
   **Server URL** and select **OAuth** under **Authentication**.
3. If you agree with the warning, check the box and choose **Create as a
   plugin**. Install and connect the plugin.

Choosing **Connect** in the assistant starts OAuth. On staging, select
**Open Kute** and unlock the local wallet. Choose permissions and approve
in Kute. The browser finishes automatically. If the wallet tab is blocked,
select **Show pairing code** and enter it under **Help** in the wallet
within five minutes. Only this fallback requires manual continuation.
Keep the code out of chat. The search shortcut hides after authorization. Use
**Settings → Connected assistants** to disconnect.

Each assistant uses its own path under the configured backend, such as
`/mcp/chatgpt` and `/mcp/claude`. Find the manual URL under **Help** for
ChatGPT or **Enter a code → Where’s my code?** for Claude.
See the [server configuration](https://github.com/Rexmo-Freedom/backend/blob/mcp-connection/internal/connector/README.md#connect-from-the-four-wallet-buttons)
for callback registration and per-host permissions.

For a read-only request offering 30 days, **Connect your AI** starts with
all requested reads selected. **Choose what to share** lets you narrow
access or turn off automatic updates before approving. Existing grants
keep their original permissions and expiry. Reconnect for a new term.
Shorter and mixed-permission requests start with Dollars only.

Automatic updates publish at approval, then check every 30 seconds in the
visible, unlocked spending wallet. A question about shared wallet data can
also request a refresh. The wallet verifies the grant again before sending
the current figures. If it cannot respond in 2.5 seconds, the assistant gets
the last shared snapshot and its timestamp. A new snapshot reflects the
wallet's local readings, which can lag the venues. Monthly approvals also
pick up changes on a five-second throttle and resume on this device after unlock. Locking,
switching wallets, hiding balances or closing Kute pauses updates. The
assistant can still read the last shared figures until access expires or
is revoked. Check the timestamp before treating a figure as current.

Where supported, choose **Send pages to Kute** to receive a single-use page
in **Connected assistants**. Open or dismiss it within five minutes, or sooner if
the connection expires. ChatGPT remains read-only. No assistant can prefill,
approve, sign or execute a financial transaction.

### Inbox and optional Web Push

An unlocked, visible spending wallet checks the inbox. It shows a small
alert and a count in Settings. **Open** displays Connected assistants. Opening a
specific page there consumes that request across devices. Reopening the
wallet after an outage retrieves any requests that are still valid. An
expired, unclaimed page displays a reminder to ask again while the connection
is active. The wallet never needs a push token to use the inbox.

On a supported device with Firebase configured, choose **Notify me on this
device** during consent or on an active connection. Only the last selected
device gets system alerts for that connection. **Turn off alerts** clears
that destination. For iPhone or iPad web push, install the web app on the
Home Screen and opt in there. A notification opens the inbox after unlock.
It carries no wallet, page or transaction information.

For a web release with notifications, run the following from the wallet
root with Node 22 or later. Supply the Firebase web app's public API key
through `KUTE_FIREBASE_WEB_API_KEY` or use a Firebase CLI session with read
access to the Kute web app in `rexmo-eca90`. Never use a service account
or a private Web Push key in the wallet build.

```sh
npm ci --prefix tool/web_push --ignore-scripts
fvm flutter build web --release --dart-define=KUTE_MCP=true
fvm dart run tool/web_hl_logos.dart
node tool/web_push/build.mjs build/web
fvm dart run tool/web_pwa_stamp.dart build/web
```

The bundle step uses the public VAPID certificate, adds the two Firebase
registration origins to the page policy and uses the existing Kute service
worker. If the host also sends a CSP header, allow those same origins in
its `connect-src`. Skip the bundle step for inbox-only builds. Always stamp
last and serve over HTTPS. Verify the service worker and opt-in logic locally
with `node test/platform/connector_pair.cjs` and
`node test/platform/connector_push.cjs`. Use a consenting test device and
staging backend to check delivery before release.

### Optional ChatGPT questions on local desktop

For an eligible local open-source macOS or Windows build, enable both flags.

```sh
fvm flutter run -d macos --dart-define=KUTE_MCP=true --dart-define=KUTE_CHATGPT_PLAN=true
```

Choose **Connected AIs → Ask ChatGPT inside Kute → Continue with ChatGPT**.
Verify the account and plan in the system browser. Choose fields for one
question, review the figures and tap **Send to ChatGPT**. This uses the
[plan usage flow](https://developers.openai.com/siwc/token-sharing-open-source)
directly from this installation. It uses the same local snapshot projection
as MCP. There is no hosted tool call, access to past chats or wallet control.
The app keeps a registration hint in secure storage. OAuth tokens live only
for the signed-in sheet. Closing it clears them and attempts refresh-token
revocation. Check account usage and revoke access in ChatGPT if needed.
Keep this flag off for hosted, paid or distributed commercial builds pending
provider approval. Mobile and web use the external assistant flow.

## Releases

GitHub CI checks pull requests and builds a debug APK with the fixture. Release
builds (Android APK and Play bundle, iOS) are built and signed by maintainers
outside CI, and every release candidate gets device acceptance checks.

## Security

See [SECURITY.md](SECURITY.md) for reporting vulnerabilities and verifying
releases.

## Contributing

Issues and pull requests are welcome; CI must pass before a change is merged.
Report security issues as described in SECURITY.md, not in public issues.

## Trademarks

"Kute", the Kute logo and the Sal character are trademarks of Rexmo
Technologies OÜ and are not licensed under the GPL. Forks must use their own
name and branding. Third-party names and logos (Bitcoin, Lightning,
Polymarket, Hyperliquid, Cash App, Ledger, Apple, Google and hardware wallet
brands) belong to their owners and are used only to identify those services.

## License

Kute is licensed under the GNU General Public License v3.0 or later, with
additional permissions under section 7 for distribution through app stores and
for combining with non-GPL platform and vendor SDKs. See [LICENSE](LICENSE).

Kute was originally forked from [Satsails](https://github.com/Satsails/Satsails).
Satsails shipped the GPLv2 text without specifying a version, so under GPLv2
section 9 any version of the GPL may be chosen; Kute is distributed under
GPLv3-or-later. The additional permissions cover only code whose copyright
holders granted them; Satsails-derived code remains under the GPL as received.
Release metadata identifies the corresponding source commit.

Copyright © 2024–2026 Rexmo Technologies OÜ and contributors; portions ©
Satsails contributors.
