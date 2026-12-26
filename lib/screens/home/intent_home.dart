import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/helpers/wallet_intent.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/active_shell_tab_provider.dart';
import 'package:kute/screens/activity/activity_history_screen.dart';
import 'package:kute/screens/home/components/desktop_top_bar_money.dart';
import 'package:kute/screens/home/components/kute_bottom_action_bar.dart';
import 'package:kute/screens/home/components/seed_unavailable_banner.dart';
import 'package:kute/screens/home/home_wallet_switcher.dart';
import 'package:kute/screens/search/intent_search.dart';
import 'package:kute/screens/shared/all_activity.dart' show ActivityScope;
import 'package:kute/screens/shared/bitcoin_wallet_actions.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_dog_rig.dart';
import 'package:kute/screens/shared/kute_refresh_indicator.dart';
import 'package:kute/screens/shared/kute_wordmark.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/screens/shared/wallet_money_actions.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';

/// Spending account. The dashboard remains reachable by its explicit
/// tab URL. Other wallets keep their own capabilities and navigation.
class IntentHome extends ConsumerWidget {
  const IntentHome({
    super.key,
    required this.wallet,
    required this.onRefresh,
    required this.needsBackup,
  });

  final WalletConfig wallet;
  final RefreshCallback onRefresh;
  final bool needsBackup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final l = context.l10n;
    final wide = MediaQuery.sizeOf(context).width >= 600;
    final actions =
        bitcoinHomeDockActions(context, ref, wallet, source: 'home');
    KuteDockAction action(String id) =>
        actions.singleWhere((item) => item.trackingId == id);
    void run(KuteDockAction item) {
      if (item.onTap == null) return;
      TrackingService.quickAction(item.trackingId, source: 'home');
      item.onTap!();
    }

    void wallets() => showWalletMoneyActions(context, source: 'home_plus');
    void activity() => unawaited(showActivityHistory(context,
        source: 'home', scope: ActivityScope.bitcoin));
    void open(WalletIntent intent, String text) {
      switch (intent) {
        case WalletIntent.send:
          run(action('send'));
        case WalletIntent.receive:
          run(action('receive'));
        case WalletIntent.activity:
          activity();
        case WalletIntent.search:
          unawaited(showIntentSearch(context, text));
      }
    }

    final scan = action('scan');
    return KuteBarContextScope(
      barContext: const KuteBarContext.hidden(),
      active: TickerMode.valuesOf(context).enabled,
      child: Scaffold(
        backgroundColor: c.background,
        drawer: Drawer(
          backgroundColor: c.surface,
          elevation: 0,
          shape: const RoundedRectangleBorder(),
          child: SafeArea(
            child: Builder(builder: (drawer) {
              Widget item(IconData icon, String name, VoidCallback tap) =>
                  ListTile(
                    leading: Icon(icon, color: c.textPrimary, size: 21),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    title: Text(name,
                        style: TextStyle(
                            color: c.textPrimary, fontWeight: FontWeight.w500)),
                    onTap: () {
                      Scaffold.of(drawer).closeDrawer();
                      tap();
                    },
                  );
              return ListView(
                padding: const EdgeInsets.all(14),
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 16, bottom: 24),
                    child: Row(children: [
                      KuteWordmark(size: 26),
                      Spacer(),
                      CloseButton()
                    ]),
                  ),
                  item(Icons.currency_bitcoin_rounded, l.bitcoin,
                      () => context.go('/home?tab=activity')),
                  item(Icons.attach_money_rounded, l.portfolioBalanceDollars,
                      () => context.go('/usd')),
                  item(Icons.history_rounded, l.activity, activity),
                  item(Icons.add_circle_outline_rounded, l.purchaseShort,
                      () => run(action('purchase'))),
                  Divider(height: 32, color: c.border),
                  item(Icons.account_balance_wallet_outlined, l.wallets,
                      wallets),
                  item(Icons.settings_outlined, l.settings,
                      () => context.push('/settings')),
                ],
              );
            }),
          ),
        ),
        body: SafeArea(
          child: Column(children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: wide ? 22 : 8, vertical: wide ? 14 : 6),
              child: Row(children: [
                const DrawerButton(),
                const SizedBox(width: 6),
                const KuteWordmark(size: 26),
                const SizedBox(width: 18),
                const Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: KuteDesktopMoney.balance(
                        activeTab: ActiveNavTab.home, compact: true),
                  ),
                ),
                SizedBox(width: wide ? 14 : 4),
                IconButton(
                  tooltip: l.financialHubAndSettings,
                  onPressed: wallets,
                  icon: const Icon(Icons.account_balance_wallet_outlined,
                      size: 22),
                ),
              ]),
            ),
            Expanded(
              child: KuteRefreshIndicator(
                onRefresh: onRefresh,
                child: LayoutBuilder(builder: (context, box) {
                  final short = box.maxHeight < 540;
                  final salSize =
                      short ? 88.0 : (box.maxHeight * .20).clamp(120.0, 178.0);
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: wide ? 36 : 16),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: box.maxHeight),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 700),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SeedUnavailableBanner(),
                              ExcludeSemantics(
                                child: SalIdleDirector(
                                  scene: SalIdleScene.welcome,
                                  size: salSize,
                                  minGap: const Duration(seconds: 2),
                                  maxGap: const Duration(seconds: 5),
                                  fallback: KuteDogIdle(size: salSize),
                                ),
                              ),
                              SizedBox(height: short ? 8 : 18),
                              Text(
                                walletIntentPrompt(context),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: c.textPrimary,
                                  fontSize: wide ? 34 : 26,
                                  height: 1.15,
                                  letterSpacing: wide ? -1.2 : -.7,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: short ? 18 : 28),
                              WalletComposer(
                                key: ValueKey(wallet.id),
                                onIntent: open,
                                onScan: () => run(scan),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final id in ['send', 'receive'])
                                    _Shortcut(
                                      icon: action(id).icon,
                                      label: action(id).label,
                                      onTap: () => run(action(id)),
                                    ),
                                  _Shortcut(
                                      icon: Icons.history_rounded,
                                      label: l.activity,
                                      onTap: activity),
                                ],
                              ),
                              SizedBox(height: short ? 24 : 56),
                              if (needsBackup)
                                ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 470),
                                  child: const SecurityActionCard(),
                                ),
                              const SizedBox(height: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut(
      {required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 17, color: c.textSecondary),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: c.textPrimary,
        side: BorderSide(color: c.border),
        minimumSize: const Size(0, 42),
        padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.sizeOf(context).width < 400 ? 10 : 16),
        shape: const StadiumBorder(),
        textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
      ),
    );
  }
}

/// A local command and search field. Both input paths share the same
/// destination, with the actual amount and approval left to wallet forms.
class WalletComposer extends StatefulWidget {
  const WalletComposer(
      {super.key, required this.onIntent, required this.onScan});
  final void Function(WalletIntent, String) onIntent;
  final VoidCallback onScan;

  @override
  State<WalletComposer> createState() => _WalletComposerState();
}

class _WalletComposerState extends State<WalletComposer> {
  final _text = TextEditingController();
  final _focus = FocusNode();

  // The labels on the shortcuts also work as commands in every app language.
  WalletIntent _resolve(String input) {
    final l = context.l10n;
    final command = input.toLowerCase();
    if (command == l.send.toLowerCase()) return WalletIntent.send;
    if (command == l.receive.toLowerCase()) return WalletIntent.receive;
    if (command == l.activity.toLowerCase()) return WalletIntent.activity;
    return resolveWalletIntent(input);
  }

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _submit() {
    final input = _text.text.trim();
    if (input.isEmpty) return;
    _focus.unfocus();
    _text.clear();
    widget.onIntent(_resolve(input), input);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l = context.l10n;
    return ListenableBuilder(
      listenable: _focus,
      builder: (context, child) => AnimatedContainer(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(34),
          border:
              Border.all(color: _focus.hasFocus ? c.textSecondary : c.border),
          boxShadow: const [
            BoxShadow(
                color: Color(0x0D000000), blurRadius: 22, offset: Offset(0, 4)),
          ],
        ),
        padding: const EdgeInsets.all(8),
        child: child,
      ),
      child: Row(children: [
        IconButton(
          onPressed: widget.onScan,
          icon: Icon(Icons.qr_code_scanner_rounded,
              color: c.textSecondary, size: 22),
          tooltip: l.scan,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: TextField(
            key: const ValueKey('wallet-intent-input'),
            controller: _text,
            focusNode: _focus,
            textInputAction: TextInputAction.search,
            autocorrect: false,
            enableSuggestions: false,
            style: TextStyle(fontSize: 16, color: c.textPrimary),
            decoration: InputDecoration.collapsed(
                hintText: walletIntentPrompt(context) == l.searchYourWallet
                    ? l.searchAction
                    : l.searchYourWallet,
                hintStyle: TextStyle(color: c.textSecondary)),
            onSubmitted: (_) => _submit(),
          ),
        ),
        const SizedBox(width: 6),
        ValueListenableBuilder(
          valueListenable: _text,
          builder: (context, value, _) {
            final input = value.text.trim();
            final intent = _resolve(input);
            final tooltip = switch (intent) {
              WalletIntent.send => l.send,
              WalletIntent.receive => l.receive,
              WalletIntent.activity => l.activity,
              WalletIntent.search => l.searchAction,
            };
            return IconButton.filled(
              tooltip: tooltip,
              onPressed: input.isEmpty ? null : _submit,
              style: IconButton.styleFrom(
                minimumSize: const Size.square(44),
                backgroundColor: c.textPrimary,
                foregroundColor: c.background,
                disabledBackgroundColor: c.border,
                disabledForegroundColor: c.textSecondary,
              ),
              icon: const Icon(Icons.arrow_upward_rounded, size: 23),
            );
          },
        ),
      ]),
    );
  }
}
