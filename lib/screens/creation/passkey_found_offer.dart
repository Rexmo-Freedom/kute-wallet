// lib/screens/creation/passkey_found_offer.dart
//
// "WE FOUND YOUR WALLET" (founder, 1 December 2026: "if we detect a passkey
// we instantly open a sheet saying we have detected that you have had a
// wallet with you. would you like to recover it?" ... "and then we offer
// the options"; then, on the web start screen in Safari with passkeys on
// his Apple account: "why is the bottom modal sheet not showing up here,
// and i have accounts").
//
// A person who already has Kute wallets under a passkey is told so and
// offered them, instead of silently ending up with a new empty wallet. Two
// places find them:
//
//  * The phones' start screen (start.dart), ONCE per install, when the app
//    has no wallet at all and nobody arrived through a share link: one
//    quiet discovery on Breez's home (prefer immediately available
//    credentials, so a phone with no passkey there fails fast and shows
//    nothing), then, only if that found no wallet, the same on Kute
//    Money's home ([PasskeyStartCheck]; founder, 2 December 2026: "keep
//    like checking breez first and then kutemoney. breez has live users").
//    Nothing found, or the system sheet closed: nothing changes on screen.
//    The web never runs it (a browser's sheet is never quiet, Safari's
//    least of all).
//  * Create account, everywhere (passkey_choice.dart, [PasskeyWalletCreation]
//    `discoverFirst`): a device or browser that knows no Kute Money credential
//    yet runs a DISCOVERY as its first ceremony instead of the
//    label-deriving sign-in, so a passkey that already holds wallets is
//    offered before anything is created. This is what makes Safari and
//    every other browser work.
//
// TWO HOMES on the phones (founder, 1 December 2026; Kute Money's RP since
// 2 December 2026): Kute Money's RP and the older Breez RP, and a person
// can have wallets on both. The start check asks Kute Money's only when
// Breez's found no wallet (never two system sheets in a row nobody asked
// for). When the offer lists wallets from ONE home and the other was not
// asked in this run, it carries one quiet text action, "Find newer
// wallets" (list from Breez: asks Kute Money) or "Find older wallets" (the
// opposite); its wallets join the list, each restored on its own home.
// On the web (no Breez home) "Find older wallets" asks the LEGACY Kute
// home `kutewallet.com` instead, the only way a `'kute-1'` wallet is
// restored, and only on a page that can reach it (app.kutemoney.com lists
// as its related origin, in a browser that supports them). The phones
// never ask the legacy home: no released phone build ever created there.
//
// The offer ([showPasskeyFoundOffer]) is the restore picker's own sheet
// (recover_choice.dart: same container, title, rows, row buttons), with a
// one-line body naming the device's unlock method and two actions:
//
//  * Restore (a row, or the primary when there is one wallet): the existing
//    restore path in recover_choice.dart, with the discovery already in
//    hand ([PasskeyFoundHandoff.holdRestore]); one more system prompt for
//    the chosen wallet only when the SDK needs it (getWallet).
//  * Create a new wallet: a new label on the SAME passkey, pinned to the
//    discovered credential id ([PasskeyFoundHandoff.holdCreate] from the
//    start screen); never a new passkey.
//  * Dismissed: nothing is created; the person is back where they were.
//
// MEMORY ONLY: the handed-over wallet (label, home, credential id) and the
// create pin live in this file's statics for at most [PasskeyFoundHandoff.ttl]
// (10 minutes), never on disk; a restart forgets them. Only the flow the
// offer started consumes them: any other flow clears them first. The only thing
// stored is the once-per-install flag of the start check (OnceFlagsService
// key `passkey_start_check`, whatever its outcome).
//
// Analytics (collection only; never labels, wallet names, credential ids,
// keys or addresses): `passkey_found_offer_shown {surface, wallets,
// passkey_home}`, `passkey_found_offer_action {surface, action}` and
// `passkey_start_check {result, passkey_home}`.

import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/custom_button.dart';
import 'package:kute/services/once_flags_service.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// A wallet a passkey home's discovery listed: its label, the home it
/// lives on and the credential that owns it there. Never sent anywhere.
class FoundPasskeyWallet {
  const FoundPasskeyWallet({
    required this.label,
    required this.home,
    required this.credentialId,
  });

  final String label;
  final PasskeyHome home;
  final Uint8List? credentialId;

  /// Every wallet [discovery] lists, each tagged with its home and
  /// credential.
  static List<FoundPasskeyWallet> fromDiscovery(PasskeyDiscovery discovery) => [
        for (final label in discovery.labels)
          FoundPasskeyWallet(
            label: label,
            home: discovery.home,
            credentialId: discovery.credentialId,
          ),
      ];
}

/// Where the offer opened: the phones' start screen or Create account.
enum PasskeyFoundSurface {
  start('start'),
  create('create');

  const PasskeyFoundSurface(this.analyticsValue);
  final String analyticsValue;
}

/// What the person did with the offer.
enum PasskeyFoundAction {
  restore('restore'),
  createNew('create_new'),
  dismissed('dismissed'),

  /// "Find older wallets" / "Find newer wallets": the other passkey home
  /// asked from the open sheet (phones only). The sheet stays open.
  findOtherHome('find_other_home');

  const PasskeyFoundAction(this.analyticsValue);
  final String analyticsValue;
}

/// The offer's outcome. [wallet] is the one to restore; for
/// [PasskeyFoundAction.createNew] it is a Kute Money wallet of the list
/// (its credential is where the new wallet goes), or null when the list
/// holds other homes' wallets only (the new wallet is then created on Kute
/// Money's home exactly as creation does today).
class PasskeyFoundChoice {
  const PasskeyFoundChoice(this.action, [this.wallet]);
  final PasskeyFoundAction action;
  final FoundPasskeyWallet? wallet;
}

/// What the offer hands to the next screen, in memory only and for a short
/// time: the wallet to restore (the PIN screens sit between the start
/// screen and the restore), or the passkey a new wallet goes on.
abstract final class PasskeyFoundHandoff {
  /// How long a handed-over wallet or pin stays usable.
  static const Duration ttl = Duration(minutes: 10);

  /// Test seam: the clock.
  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  static bool _offered = false;
  static final Set<PasskeyHome> _checked = {};

  /// The passkey homes a discovery asked in this run of the app (the start
  /// check, Create account's discovery, the offer's other-home action).
  static Set<PasskeyHome> get homesChecked => Set.unmodifiable(_checked);
  static void markChecked(PasskeyHome home) => _checked.add(home);
  static FoundPasskeyWallet? _restore;
  static ({PasskeyHome home, Uint8List? credentialId})? _create;
  static DateTime? _heldAt;
  static int? _heldWalletCount;

  /// The person has been through the offer in this run of the app: Create
  /// account does not ask the discovery again.
  static bool get offeredThisSession => _offered;
  static void markOffered() => _offered = true;

  // ONLY THE FLOW THE OFFER STARTED may consume a hold (review, 1 December
  // 2026). A hold is dropped by [clear] whenever another flow starts (Log
  // in / Create account tapped on Start, Add wallet opened, the PIN screens
  // backed out of, a wallet created or restored), and a take refuses one
  // that is stale ([ttl]) or was made with a different number of wallets
  // on the device (a wallet was added in between), so an old pick can
  // never restore itself into a later flow.

  /// Drops both hand-offs.
  static void clear() {
    _restore = null;
    _create = null;
    _heldAt = null;
    _heldWalletCount = null;
  }

  static bool _valid(int walletCount) =>
      _heldAt != null &&
      clock().difference(_heldAt!) <= ttl &&
      _heldWalletCount == walletCount;

  /// The wallet chosen on the offer, for the restore screen. [walletCount]
  /// is the number of wallets on the device now.
  static void holdRestore(FoundPasskeyWallet wallet,
      {required int walletCount}) {
    clear();
    _restore = wallet;
    _heldAt = clock();
    _heldWalletCount = walletCount;
  }

  /// The handed-over wallet, once; null when none, stale or made for
  /// another flow. Taking it drops every hold.
  static FoundPasskeyWallet? takeRestore({required int walletCount}) {
    final wallet = _valid(walletCount) ? _restore : null;
    clear();
    return wallet;
  }

  /// "Create a new wallet" on the start screen: the passkey it goes on.
  static void holdCreate(PasskeyHome home, Uint8List? credentialId,
      {required int walletCount}) {
    clear();
    _create = (home: home, credentialId: credentialId);
    _heldAt = clock();
    _heldWalletCount = walletCount;
  }

  /// The passkey a new wallet goes on, once (the creation screen keeps it
  /// for its own retries); null when none, stale or made for another flow.
  /// Taking it drops every hold.
  static ({PasskeyHome home, Uint8List? credentialId})? takeCreate(
      {required int walletCount}) {
    final create = _valid(walletCount) ? _create : null;
    clear();
    return create;
  }

  @visibleForTesting
  static void debugReset() {
    _offered = false;
    _checked.clear();
    clear();
    clock = DateTime.now;
  }
}

/// The phones' quiet check on first open: Breez's home first (it has the
/// live users), then Kute Money's only when Breez's found no wallet. Every
/// seam null runs the real services.
class PasskeyStartCheck {
  const PasskeyStartCheck({this.discover, this.claimOnce, this.enabled});

  /// Discovery on one home. Null: the real one, on every home with prefer
  /// immediately available credentials, so a phone with no passkey on a
  /// home fails fast with `CredentialNotFound` and shows no sheet (the
  /// cross-device QR sheet included).
  final Future<PasskeyDiscovery> Function(PasskeyHome home)? discover;

  /// Claims the once-per-install flag. Null: [OnceFlagsService].
  final bool Function()? claimOnce;

  /// Whether the check applies here. Null: iOS / Android, never the web.
  final bool? enabled;

  /// The once-per-install flag, set whatever the outcome.
  static const String onceKey = 'passkey_start_check';

  /// The order the homes are asked in: Breez's, then Kute Money's, as the
  /// restore asks them ([PasskeyHomes.restoreOrder]).
  static const List<PasskeyHome> order = [
    PasskeyHome.breez,
    PasskeyHome.kuteMoney,
  ];

  bool get applies => enabled ?? !kIsWeb;

  bool claim() =>
      claimOnce != null ? claimOnce!() : OnceFlagsService.claimOnce(onceKey);

  Future<PasskeyDiscovery> _discover(PasskeyHome home) {
    if (discover != null) return discover!(home);
    // Breez's home too, explicitly: asked FIRST now, it must never show a
    // sheet to a phone with no Breez passkey. (The SDK's native providers
    // already default to it when the field is unset; this does not lean
    // on that default.)
    return PasskeyService.home(home)
        .discoverWallets(preferImmediatelyAvailable: true);
  }

  static bool _cancelled(Object e) =>
      (e is PlatformException && e.code == 'USER_CANCELLED') ||
      PasskeyService.isUserCancelledError(e);

  /// Runs the check and returns the wallets found (empty when none, closed
  /// or failed). Reports `passkey_start_check` once.
  Future<List<FoundPasskeyWallet>> run() async {
    var home = order.first;
    for (home in order) {
      PasskeyFoundHandoff.markChecked(home);
      try {
        final discovery = await _discover(home);
        if (discovery.labels.isNotEmpty) {
          _track('found', home);
          return FoundPasskeyWallet.fromDiscovery(discovery);
        }
        // A passkey with no wallet listed: the next home.
      } catch (e) {
        if (_cancelled(e)) {
          _track('cancelled', home);
          return const [];
        }
        // No credential on this home, or the platform refusing its RP:
        // the next home. Anything else ends the check quietly.
        if (!PasskeyService.isCredentialNotFoundError(e) &&
            !PasskeyService.isRpNotAssociatedError(e)) {
          _track('error', home);
          return const [];
        }
      }
    }
    _track('none', home);
    return const [];
  }

  static void _track(String result, PasskeyHome home) =>
      TrackingService.track('passkey_start_check', params: {
        'result': result,
        'passkey_home': home.analyticsValue,
      });
}

/// Opens the offer for [wallets] (all from one passkey) and resolves to
/// what the person chose; a dismissed sheet is [PasskeyFoundAction.dismissed].
/// [methodName] is the device's own unlock name (`unlockMethodName`).
///
/// TWO HOMES (founder, 1 December 2026): on iOS / Android, when the list
/// comes from ONE home and the other was not asked in this run, the sheet
/// carries one quiet text action, "Find newer wallets" (the list is from
/// Breez's home: asks Kute Money's) or "Find older wallets" (the
/// opposite). Its wallets join the same list, each kept on its own home.
/// Nothing found or the sheet closed: the list stays and the action goes
/// away. On the web ([web], null: [kIsWeb]), which has no Breez home, a
/// list from Kute Money's home carries "Find older wallets" for the legacy
/// `kutewallet.com` home instead, only when this page and browser can
/// reach it ([legacyKuteReachable], null: asked of the page,
/// PasskeyHomes.webPasskeyBlockReason). [discoverOther] is a test seam for
/// that discovery.
Future<PasskeyFoundChoice> showPasskeyFoundOffer(
  BuildContext context, {
  required List<FoundPasskeyWallet> wallets,
  required PasskeyFoundSurface surface,
  required String methodName,
  bool? web,
  bool? legacyKuteReachable,
  Future<PasskeyDiscovery> Function(PasskeyHome home)? discoverOther,
}) async {
  PasskeyFoundHandoff.markOffered();
  final homes = {for (final w in wallets) w.home};
  final onWeb = web ?? kIsWeb;
  PasskeyHome? candidate;
  if (homes.length == 1) {
    final single = homes.single;
    if (!onWeb) {
      candidate = switch (single) {
        PasskeyHome.kuteMoney => PasskeyHome.breez,
        PasskeyHome.breez => PasskeyHome.kuteMoney,
        PasskeyHome.kute => null,
      };
    } else if (single == PasskeyHome.kuteMoney) {
      candidate = PasskeyHome.kute;
    }
  }
  if (candidate != null &&
      PasskeyFoundHandoff.homesChecked.contains(candidate)) {
    candidate = null;
  }
  if (candidate == PasskeyHome.kute) {
    final reachable = legacyKuteReachable ??
        (PasskeyHomes.webPageReaches(PasskeyHome.kute) &&
            await PasskeyHomes.webPasskeyBlockReason(
                    home: PasskeyHome.kute) ==
                null);
    if (!reachable) candidate = null;
  }
  final other = candidate;
  if (!context.mounted) {
    return const PasskeyFoundChoice(PasskeyFoundAction.dismissed);
  }
  TrackingService.track('passkey_found_offer_shown', params: {
    'surface': surface.analyticsValue,
    'wallets': wallets.length,
    'passkey_home': wallets.first.home.analyticsValue,
  });
  final c = context.colors;
  final choice = await showKuteModalSheet<PasskeyFoundChoice>(
    context: context,
    backgroundColor: c.surface,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
    ),
    builder: (ctx) => PasskeyFoundOfferSheet(
      wallets: wallets,
      methodName: methodName,
      otherHome: other,
      findOther: other == null
          ? null
          : () async {
              final home = other;
              PasskeyFoundHandoff.markChecked(home);
              TrackingService.track('passkey_found_offer_action', params: {
                'surface': surface.analyticsValue,
                'action': PasskeyFoundAction.findOtherHome.analyticsValue,
              });
              try {
                final discovery = await (discoverOther ?? _discoverOn)(home);
                return FoundPasskeyWallet.fromDiscovery(discovery);
              } catch (_) {
                // Nothing there, the sheet closed, or a failure: the list
                // stays as it was.
                return const <FoundPasskeyWallet>[];
              }
            },
    ),
  );
  final result =
      choice ?? const PasskeyFoundChoice(PasskeyFoundAction.dismissed);
  TrackingService.track('passkey_found_offer_action', params: {
    'surface': surface.analyticsValue,
    'action': result.action.analyticsValue,
  });
  return result;
}

/// One home's discovery as the restore asks it: a Kute home's quietly on
/// the phones (the browser's own sheet on the web), Breez's with the SDK
/// default.
Future<PasskeyDiscovery> _discoverOn(PasskeyHome home) => home.isKute
    ? PasskeyService.home(home)
        .discoverWallets(preferImmediatelyAvailable: kIsWeb ? null : true)
    : PasskeyService.discoverWallets();

/// The offer's body: the restore picker's title, a one-line body, the
/// wallets as the picker lists them, the other-home action when there is
/// one, then the actions.
class PasskeyFoundOfferSheet extends StatefulWidget {
  const PasskeyFoundOfferSheet({
    super.key,
    required this.wallets,
    required this.methodName,
    this.otherHome,
    this.findOther,
  });

  final List<FoundPasskeyWallet> wallets;
  final String methodName;

  /// The home "Find older / newer wallets" asks; null: no such action.
  final PasskeyHome? otherHome;
  final Future<List<FoundPasskeyWallet>> Function()? findOther;

  @override
  State<PasskeyFoundOfferSheet> createState() => _PasskeyFoundOfferSheetState();
}

class _PasskeyFoundOfferSheetState extends State<PasskeyFoundOfferSheet> {
  late List<FoundPasskeyWallet> _wallets = [...widget.wallets];
  late bool _canFindOther =
      widget.otherHome != null && widget.findOther != null;
  bool _finding = false;

  Future<void> _findOther() async {
    if (_finding) return;
    setState(() => _finding = true);
    final more = await widget.findOther!();
    if (!mounted) return;
    setState(() {
      _finding = false;
      _canFindOther = false;
      _wallets = [..._wallets, ...more];
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    final wallets = _wallets;
    final methodName = widget.methodName;
    final one = wallets.length == 1;
    // A new wallet goes on Kute Money's home: pinned to a Kute Money
    // passkey of the list when there is one, else created as creation
    // does today. Never on another home's passkey.
    final kuteWallets =
        wallets.where((w) => w.home == PasskeyHomes.newWalletHome);
    final createOn = kuteWallets.isEmpty ? null : kuteWallets.first;
    void pick(PasskeyFoundChoice choice) => Navigator.of(context).pop(choice);
    // Same name and date: the time too (PasskeyService.creationDatesForPicker).
    final dates = PasskeyService.creationDatesForPicker(
        [for (final w in wallets) w.label],
        locale: l10n.localeName);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                one ? l10n.passkeyFoundTitleOne : l10n.passkeyFoundTitleMany,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                one
                    ? l10n.passkeyFoundBodyOne(methodName)
                    : l10n.passkeyFoundBodyMany(methodName),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 13.sp,
                  height: 1.3,
                ),
              ),
              SizedBox(height: 14.h),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, wallet) in wallets.indexed)
                        RestorePickerRowButton(
                          title: PasskeyService.displayNameForLabel(
                              wallet.label),
                          subtitle: dates[i].isEmpty
                              ? null
                              : l10n.recoverPasskeyCreated(dates[i]),
                          onPressed: () => pick(PasskeyFoundChoice(
                              PasskeyFoundAction.restore, wallet)),
                        ),
                    ],
                  ),
                ),
              ),
              if (_canFindOther)
                AppTextButton(
                  text: widget.otherHome == PasskeyHome.kuteMoney
                      ? l10n.passkeyFoundFindNewer
                      : l10n.passkeyFoundFindOlder,
                  onPressed: _finding ? null : _findOther,
                ),
              SizedBox(height: 8.h),
              if (one) ...[
                AppButton(
                  text: l10n.passkeyFoundRestore,
                  onPressed: () => pick(PasskeyFoundChoice(
                      PasskeyFoundAction.restore, wallets.single)),
                ),
                SizedBox(height: 8.h),
              ],
              AppButton(
                text: l10n.passkeyFoundCreateNew,
                variant: AppButtonVariant.secondary,
                onPressed: () => pick(
                    PasskeyFoundChoice(PasskeyFoundAction.createNew, createOn)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One row of the restore pickers (recover_choice.dart and the offer): a
/// wallet's name over its creation date, in the pickers' one style.
class RestorePickerRowButton extends StatelessWidget {
  const RestorePickerRowButton({
    super.key,
    required this.title,
    this.subtitle,
    required this.onPressed,
  });

  final String title;
  final String? subtitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: c.surfaceLight,
          foregroundColor: c.textPrimary,
          minimumSize: Size.fromHeight(48.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          elevation: 0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
            ),
            if (subtitle != null)
              Padding(
                padding: EdgeInsets.only(top: 2.h),
                child: Text(
                  subtitle!,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: c.textSecondary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
