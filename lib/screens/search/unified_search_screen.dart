// lib/screens/search/unified_search_screen.dart
//
// THE SAL SHEET (founder, 31 October 2026: "it must be and look much
// better"): ONE surface for search AND Sal, opened from the floating pill
// (kute_shell_bar.dart). Typing shows the live results, send asks Sal (the
// chat takes over the body once a conversation is active).
//
// FLAT AND TYPOGRAPHIC (founder, 31 October 2026: the tile idea was "2019
// fintech"): no cards, no boxed input, no hairlines between rows, no
// filter pill row. The sheet stands at 96% of the screen with the KEYBOARD
// DOWN; under the drag handle the COMPOSER LINE is pinned at the top (Sal
// at 28, the text at 20 sp, a hairline under it, the send arrow only with
// text; search_composer.dart) and the content scrolls under it. Blocks
// are a 13 sp w600 title 12 over 56 px rows 14 apart, 28 between blocks;
// titles 16 w500, figures 16 w600 (search_rows.dart). Two variants:
//
//   * HOME (the bar on the Bitcoin or Dollars home): while nothing is
//     typed, first the CONNECT YOUR OWN AI card (founder, 2 November 2026:
//     the wallet run by the person's own Claude, ChatGPT or Grok; the
//     big action card with the three marks, not live yet: it opens the
//     Unavailable sheet; gone once anything is typed), then at most three
//     blocks: "Recent" (the last things opened from
//     search, with Clear; only when there are any), "Moving now" (six of
//     the day's biggest liquid moves in a two-column grid of flat rows;
//     "See all ›" to Investing's Trending), "Trending predictions" (three
//     one-line rows with the chance gauge). Typing cross-fades (150 ms)
//     to the results, Predictions, Investing (with sparklines),
//     Transactions, three per group under All with a "See all" row, and
//     puts the SCOPE CHIP ("All ⌄") at the end of the composer line: it
//     opens a short menu of the four scopes (All · Predictions ·
//     Investing · Transactions) in the app's own sheet. Nothing found is
//     Sal's sad face over one line.
//   * SEND MODE (founder, 7 November 2026: the send-a-pick sheet "should
//     be basically the same" as this one; [showKuteSearch] with a
//     [SendPickSession], send_pick_market_sheet.dart): Send's "A
//     prediction or investment" opens THIS sheet under the first steps'
//     own heading (founder, 8 November 2026, on the small "For Anna" chip
//     that was here: "should be more clear and better"; SheetTitleHeader,
//     as on Send and Receive, the title big on the left and the compact X
//     at the top right): "Pick a gift for Anna", "Pick a gift" with no
//     contact ([sendPickSheetTitle]), the body on that heading's edge (20,
//     not the plain sheet's 16). Then the composer with Sal reading
//     "Search predictions and investments", no Connect your own AI card,
//     the same Recent, Moving now (no "See all": it
//     would leave the send) and Trending predictions, and the same
//     results, markets only (Predictions and Investing, no
//     Transactions), of the venues whose browse is open (sendPickVenues):
//     a refused trade is told on the market's slip, never here.
//     Typing searches and the send arrow searches (Sal answers nothing
//     here). A result opens its market page IN SEND MODE, whose slip's
//     primary sends the pick (screens/share/slip_share.dart);
//     `send_pick_market_picked {venue, searched}` on that tap.
//   * CONTEXT (the bar on a market, position, send or receive screen):
//     the screen's preview row and its action rows (Sal's `share` face
//     leading a row that sends a pick, the share icon in a tinted circle
//     for a link), no scope chip. An [initialQuestion] is sent to Sal as
//     the sheet settles.
//
// THE PILL MORPHS INTO THE COMPOSER (search_morph.dart): the bar hands
// [showKuteSearch] the pill's rect ([KuteSearchMorphSource]) and the pill
// travels to the composer's rect on the sheet spring while the sheet rises
// behind it, and back on close. Blocks stagger in 20 ms apart
// (KuteStaggerIn). Reduce Motion: a plain sheet, no travel.
//
// Local results (transactions + the user's own positions, both under
// Transactions: Predictions and Investing list markets only) come from
// `unifiedSearchResultsProvider` and update instantly. The market groups
// stream in from the debounced remote providers, the named market first,
// with skeleton rows holding their place while they load
// (search_result_order.dart).
//
// WIDE (lib/platform/kute_layout.dart; founder, 24 November 2026: "Search
// the app and make it super super good, with what we already have"). On a
// phone, the sheet above, untouched. From MEDIUM up [showKuteSearch] opens
// the same surface as a CENTRED PANEL ([_showSearchPanel]):
// KuteLayout.columnMaxWidth wide on MEDIUM, up to [kSearchPanelMaxWidth]
// on EXPANDED, the composer at its top as on the phone, the close X on
// the handle's row (a panel has no drag). Like a command palette its top
// stands still at a tenth of the window's height and it hugs its content
// (at least [kSearchPanelMinHeight], at most the window less its top and
// 48 under it), growing and shrinking downward on the sheet spring as
// results land; past its tallest the results scroll inside, and a Sal
// conversation takes the tallest. No pill travel (the morph is a
// phone's sheet rising under the thumb). The composer takes the keyboard
// focus as the panel opens, so typing searches at once; Escape closes it
// (the dialog route's dismiss). On EXPANDED the results under All lay
// Predictions and Investing side by side in two columns, Transactions
// full width under them, and Moving now is one row of three across
// ([SearchMoverGrid.columns]).
//
// THE TOP BAR'S FIELD IS TYPED IN, THE PANEL IS ITS DROPDOWN (founder, 9
// December 2026: on a laptop the card in the middle "does not feel
// natural"; of the field: "the button itself seems like I'm going to
// write and I don't actually", "so we must fix, while still showing the
// options"). On EXPANDED, opened FROM the desktop top bar's search
// control (its field, its icon button on a narrow window, the "/" and
// Cmd/Ctrl+K keys: [KuteSearchAnchor], kute_shell_bar.dart's
// KuteTopSearchField) the panel is not centred and has no composer line
// of its own ([_showAttachedSearchPanel]; the places and the surface are
// THE ATTACHED PANEL's, kute_wide_frames.dart):
//   * THE FIELD ITSELF IS THE COMPOSER. A field of the very same look
//     ([KuteSearchFieldLine], search_composer.dart: the same outline,
//     search icon, words and Sal's face, to the pixel) is laid exactly
//     over the bar's, with the caret in it: the placeholder stays where
//     it was until the first letter, which is written in its place.
//     Nothing travels, no second field appears. The scope chip ("All ⌄")
//     and the send arrow join before Sal's face once there is a query.
//     The icon button opens into such a field at its own spot, over its
//     neighbours in the bar: the bar's own background covers them on
//     that stretch of its row ([_AttachedSearchFrame.clear]).
//   * THE PANEL HANGS UNDER IT, at once on focus, before anything is
//     typed: Connect your own AI, Recent, Moving now, Trending
//     predictions, then the results, on the field's left edge (the
//     field's own width when that is wide enough for the two result
//     columns; its right edge when the left would pass the window),
//     hugging its content down to the window's bottom, or to just above
//     the on-screen keyboard (an iPad's browser). Narrower than
//     [kSearchTwoColumnsMinWidth] the results are one column and Moving
//     now two across.
//   * A Sal conversation takes the panel as before (its header with the
//     close X, its own composer under the answers); the bar's field
//     rests above it.
// No row for the close X: a click or tap outside, Escape and a chosen
// result close it ([_leaveAttachedSearch]: a market's page takes the
// panel's place at once; a transaction's detail opens over it and the
// panel goes with that detail). The page is not dimmed: the panel wears
// the app's hairline and the floating card's shadow. It fades in where
// it stands on the settle easing (at once under Reduce Motion). Opened
// from anywhere else (the floating pill of a page with no top field, a
// venue's Search chip, Send) the panel is the centred one above, and
// MEDIUM and the phones are as they were.
//
// Public entrypoint: `showKuteSearch(BuildContext)`. The surface itself is
// `UnifiedSearchSurface`, which a host can also embed (the "+" sheet grows
// into it) by pairing `beginKuteSearchSession` / `endKuteSearchSession`.

import 'package:kute/services/search_recent_store.dart';
import 'package:kute/screens/search/components/search_composer.dart';
import 'package:kute/screens/search/components/search_morph.dart';
import 'package:kute/screens/search/components/search_rows.dart';
import 'package:kute/screens/shared/components/sheet_detail_row.dart'
    show SheetAnimatedSize;
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/screens/shared/kute_action_cards.dart';
import 'package:kute/screens/shared/capability_unavailable_sheet.dart'
    show showCapabilityUnavailableSheet;
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_share_actions.dart'
    show KuteBarPreview, KuteMarketBarAction, KuteMarketBarContext;
import 'package:kute/screens/shared/kute_dog_scenes.dart' show KuteDogGlance;
import 'package:kute/screens/hyperliquid/components/hl_coin_icon.dart';
import 'dart:async';
import 'dart:math' as math;
import 'package:kute/platform/kute_wide_frames.dart'
    show
        kuteAttachedPanelDecoration,
        kuteAttachedPanelFrames,
        kuteAttachedPanelGap,
        kuteAttachedPanelGutter,
        kutePanelBarrier,
        kutePanelDecoration,
        kutePanelTallest,
        kutePanelTop,
        kutePanelTransition;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:kute/config/feature_flags.dart' show socialSendEnabled;
import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/models/polymarket_model.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/providers/hyperliquid_search_provider.dart';
import 'package:kute/models/transactions_model.dart' show BaseTransaction;
import 'package:kute/providers/polymarket_browse_provider.dart';
import 'package:kute/providers/transactions_provider.dart'
    show walletTransactionCacheProvider;
import 'package:kute/providers/polymarket_sports_provider.dart'
    show sportsLiveProvider, sportsUpdateFor, SportsMatchUpdate;
import 'package:kute/providers/unified_search_provider.dart';
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart';
import 'package:kute/providers/ledger/ledger_identity_provider.dart';
import 'package:kute/screens/ledger/ledger_account_body.dart'
    show openLedgerInvestingSetup;
import 'package:kute/screens/polymarket/market_detail_sheet.dart';
import 'package:kute/screens/shared/animations/bouncy_touch.dart';
import 'package:kute/screens/shared/kute_back_button.dart'
    show KuteCloseButton;
import 'package:kute/screens/shared/app_bottom_sheet.dart';
import 'package:kute/screens/shared/kute_skeleton.dart'
    show KuteSkeleton, SkeletonBar, SkeletonCircle, SkeletonRowList;
import 'package:kute/screens/shared/kute_motion.dart'
    show
        ArrivalSwitcher,
        KutePressable,
        KuteStaggerIn,
        kuteMotion,
        kuteReduceMotion;
import 'package:kute/theme/kute_motion.dart';
import 'package:kute/screens/search/search_result_order.dart';
import 'package:kute/screens/search/search_category_match.dart';
import 'package:kute/screens/polymarket/components/poly_browse_bar.dart'
    show PolyAutoScrollRow, polyPillLabel;
import 'package:kute/screens/shared/kute_pill_tabs.dart'
    show KutePill, kutePillRowHeight;
import 'package:kute/screens/polymarket/components/live_token_scope.dart';
import 'package:kute/screens/polymarket/components/poly_sport_icon.dart';
import 'package:kute/models/hyperliquid_market.dart'
    show HlMarket;
import 'package:kute/providers/polymarket_live_prices_provider.dart'
    show livePriceProvider;
import 'package:kute/screens/shared/message_display.dart';
import 'package:kute/screens/shared/open_once.dart';
import 'package:kute/screens/shared/receive_surface.dart'
    show SheetTitleHeader;
import 'package:kute/screens/shared/transactions_builder.dart'
    show buildUnifiedTransactionItem, openTransactionDetails;
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/models/advisor_context.dart';
import 'package:kute/services/advisor/advisor_input_guard.dart';
import 'package:kute/screens/search/components/sal_chat_panel.dart';
import 'package:kute/screens/share/send_pick_session.dart';
import 'package:kute/services/runtime_capabilities_service.dart'
    show runtimeCapabilitiesProvider;

// ── Search analytics ──
//
// Never the query text, a market or a transaction: only the category,
// bucketed lengths and counts, and the categorical row kind
// (`transaction` | `owned_position` | `global_market` |
// `hyperliquid_market`).

/// Length bucket for typed text. The same cut points as the Sal events so
/// search and Sal read on one scale.
String _searchLengthBucket(int n) => n <= 20
    ? '1-20'
    : n <= 60
        ? '21-60'
        : n <= 200
            ? '61-200'
            : '200+';

String _searchCountBucket(int n) => n == 0
    ? '0'
    : n == 1
        ? '1'
        : n <= 5
            ? '2-5'
            : n <= 20
                ? '6-20'
                : '20+';

String _searchTimeBucket(Duration d) => d.inSeconds < 10
    ? '<10s'
    : d.inSeconds < 30
        ? '10-30s'
        : d.inSeconds < 120
            ? '30s-2m'
            : d.inMinutes < 10
                ? '2-10m'
                : '10m+';

/// What happened during one search open, reported once by
/// [endKuteSearchSession] as `search_closed`. Only one search surface is
/// ever on screen, so a single slot is enough.
class _SearchSessionStats {
  final Stopwatch watch = Stopwatch()..start();
  int resultsTapped = 0;
  int settledQueries = 0;
  bool submitted = false;

  /// How the sheet went: `close_button` (the X beside the drag handle),
  /// else `other` (dragged down, back, a result that closed it).
  String closeMethod = 'other';
}

_SearchSessionStats? _searchStats;

/// One `search_result_tapped` per row tap. [position] is the row's 0-based
/// place in the visible result list; [target] is 'ledger' for a Ledger
/// account search. Same event name the dashboards already read.
void _trackSearchResultTap(
  WidgetRef ref,
  String resultType, {
  int? position,
  String? target,
}) {
  _searchStats?.resultsTapped++;
  TrackingService.track('search_result_tapped', params: {
    'result_type': resultType,
    'category': ref.read(selectedSearchCategoryProvider).name,
    if (position != null) 'position': position,
    if (target != null) 'target': target,
  });
}

/// The control the search was opened from, for the panel that opens
/// ATTACHED to it on EXPANDED (see THE TOP BAR'S FIELD in the file
/// header): the desktop top bar's search field or its icon button
/// (kute_shell_bar.dart).
class KuteSearchAnchor {
  const KuteSearchAnchor({
    required this.rect,
    required this.label,
    this.clip = 'search',
    this.button = false,
    this.now,
  });

  /// The control's rect in the root navigator's overlay.
  final Rect rect;

  /// The control's words: the placeholder of the field typed in over it.
  final String label;

  /// Sal's clip at the control's end.
  final String clip;

  /// The control is the icon button: it opens into a field at its spot.
  final bool button;

  /// The same, read again: a resize moves the control, and a narrower
  /// window swaps the field for the button. Null when it cannot be read
  /// (the control is gone): the panel stays where it last stood.
  final KuteSearchAnchor? Function()? now;
}

/// Opens the unified search surface as a scroll-controlled bottom sheet
/// using the app's shared sheet chrome. The query starts empty unless
/// [initialQuery] is provided. The category is seeded to [initialCategory]
/// (default [SearchCategory.all]) so callers can pre-select a section —
/// e.g. the Predictions screen passes [SearchCategory.predictions].
///
/// Home, Investing and Predictions combine search with Sal: typing filters
/// results in the initial category and submitting starts a general conversation.
/// [searchHint] lets a venue describe its initial market context in the field.
///
/// [source] is the categorical screen the search was opened from
/// ('home' | 'predictions' | 'portfolio' | 'wallet_detail' | 'trading'),
/// tagged onto the `search_opened` analytics event.
Future<void> showKuteSearch(
  BuildContext context, {
  SearchCategory initialCategory = SearchCategory.all,
  // Results-first open (the pool screens' Search chip): the sheet opens
  // straight into the typeahead surface — no mascot / AI intro.
  // Submitting can still ask Sal a general question.
  bool searchFirst = false,
  // Domain-scoped open (user decision: the pool screens search ONLY their
  // own markets): the category is fixed, the filter chips are hidden, and
  // only that category's result leg renders.
  bool lockCategory = false,
  // Pool-scoped set: when non-null, the scope menu offers THESE scopes
  // (even under lockCategory) so a scoped sheet can offer e.g.
  // Custom filters without exposing the global categories.
  List<(SearchCategory, String)>? scopedTabs,
  String source = 'unknown',
  String? walletId,
  // Ledger account market search (Predictions / Investing tabs): only the
  // public market legs render, locked to [initialCategory], and every
  // result opens on that Ledger wallet's targets. Never combined with
  // [walletId] (the transactions-only scope).
  String? ledgerWalletId,
  String? searchHint,
  // Prefill a regular search. Unlike initialQuestion, this never submits
  // to Sal or saves to Recent on open.
  String? initialQuery,
  // The bar's context (kute_bar_context.dart): its recommended rows and
  // prompts on top of the sheet, the composer scoped to its venue.
  KuteBarContext? barContext,
  // A question sent to Sal the moment the sheet has slid in (an
  // informational screen's "What is this?" bar): the answer streams in
  // through the ordinary advisor path; nothing else is special.
  String? initialQuestion,
  // The floating pill's rect and label (kute_shell_bar.dart): the pill
  // travels to the composer as the sheet rises and back as it drops
  // (search_morph.dart). Null (every other caller, Reduce Motion): a
  // plain sheet.
  KuteSearchMorphSource? morph,
  // SEND MODE (see the file header): the sheet opened from Send to pick
  // a market to send; its results open their pages in send mode.
  SendPickSession? sendPick,
  // The desktop top bar's search control (kute_shell_bar.dart): on
  // EXPANDED it becomes the field that is typed in and the panel its
  // dropdown (see THE TOP BAR'S FIELD in the file header). Null (every
  // other caller), MEDIUM and the phones: as before.
  KuteSearchAnchor? anchor,
}) async {
  assert(walletId == null || ledgerWalletId == null);
  assert(initialQuestion == null || initialQuery == null);
  // The social send off (config/feature_flags.dart): never in send mode,
  // the plain search instead.
  if (!socialSendEnabled) sendPick = null;
  // A centred panel from MEDIUM up (see WIDE in the file header): no
  // pill travel.
  final panel = KuteLayout.isWide(context);
  if (panel) morph = null;
  // Attached to the control it was opened from, on EXPANDED only.
  final attach =
      KuteLayout.isExpanded(context) && sendPick == null ? anchor : null;
  // One search sheet at a time: a second tap while it slides in must not
  // reseed (and so empty) the session of the sheet already opening.
  if (OpenOnce.isOpen(_kSearchSheetKey)) return;
  final container = ProviderScope.containerOf(context, listen: false);
  final ledgerMarkets = ledgerWalletId != null;
  final effectiveCategory = beginKuteSearchSession(
    container,
    initialCategory: initialCategory,
    lockCategory: lockCategory,
    walletId: walletId,
    ledgerWalletId: ledgerWalletId,
    marketsOnly: sendPick != null,
  );
  // Single search entry point — emit `search_opened` (+ a `search`
  // screen_view) here so every affordance is covered exactly once.
  TrackingService.searchOpened(
    source: source,
    initialCategory: effectiveCategory.name,
  );
  // The app's sheet (showAppBottomSheet): over the ROOT navigator so it
  // sits above tab-scoped routes, with the surface drawn by the shared
  // AppBottomSheetContainer, which lifts the field + results with the
  // keyboard frame for frame.
  // The shell bar hides while this sheet is up (a hidden bar context),
  // unless its own pill is the one travelling: then the bar keeps its
  // place and draws the pill transparent (kute_shell_bar.dart reads
  // kuteSearchMorphing / kuteSearchSheetOpen), so the pill's return lands
  // exactly where it rests; a hidden context would slide the bar down and
  // back and miss the landing. A context placed in the page's header (the
  // Investing position's) has no pill of its own, so the hidden context
  // goes up as for any sheet (or the bar would rise behind the tall sheet
  // with the default pill); when its round Sal button in the bar is the
  // one travelling, the bar holds its place regardless.
  const hiddenBar = KuteBarContext.hidden();
  final overlay =
      morph == null ? null : Navigator.of(context, rootNavigator: true).overlay;
  final travels = morph != null && overlay != null;
  final keepBar = travels && !(barContext?.inHeader ?? false);
  if (!keepBar) container.read(kuteBarContextProvider.notifier).push(hiddenBar);
  final composerKey = GlobalKey(debugLabel: 'kute-search-composer');
  final hint = sendPick != null
      ? context.l10n.sendPickSearchHint
      : searchManageAiHint(context, effectiveCategory);
  Rect? restRect;
  if (travels) {
    // The way in: from the pill to where the composer will rest, on the
    // same frame the sheet starts to rise.
    restRect = KuteSearchMorph.composerRestRect(overlay.context);
    kuteSearchMorphing.value = true;
    unawaited(KuteSearchMorph.run(
      overlay,
      from: morph.rect,
      to: restRect,
      opening: true,
      label: morph.label,
      hint: hint,
    ).whenComplete(() {
      // Cut short by a close: the way back is already running.
      if (!KuteSearchMorph.running) kuteSearchMorphing.value = false;
    }));
  }
  try {
    kuteSearchSheetOpen.value = true;
    // The sheet's route, for the bar (kuteSearchSheetCovered).
    Widget surface(BuildContext _) => _SearchSheetRouteProbe(
          child: UnifiedSearchSurface(
            panel: panel,
            attached: attach != null,
            initialCategory: effectiveCategory,
            searchFirst: searchFirst || ledgerMarkets,
            lockCategory: walletId != null || ledgerMarkets || lockCategory,
            scopedTabs: walletId == null && !ledgerMarkets ? scopedTabs : null,
            walletId: walletId,
            searchHint: searchHint,
            initialQuery: initialQuery,
            barContext: barContext,
            initialQuestion: initialQuestion,
            composerKey: composerKey,
            sendPick: sendPick,
          ),
        );
    await OpenOnce.run(
        _kSearchSheetKey,
        () => attach != null
            ? _showAttachedSearchPanel<void>(
                context: context, anchor: attach, builder: surface)
            : (panel ? _showSearchPanel<void> : showAppBottomSheet<void>)(
                context: context, builder: surface));
  } finally {
    if (travels) {
      // The way back, as the sheet drops: from the composer where it
      // stands (over the keyboard if it is up) to the pill where it rests.
      final from = KuteSearchMorph.rectOf(
              composerKey.currentContext?.findRenderObject(), overlay) ??
          restRect!;
      final to = morph.rectNow?.call() ?? morph.rect;
      kuteSearchMorphing.value = true;
      await KuteSearchMorph.run(
        overlay,
        from: from,
        to: to,
        opening: false,
        label: morph.label,
        hint: hint,
      );
      kuteSearchMorphing.value = false;
    }
    if (!keepBar) {
      container.read(kuteBarContextProvider.notifier).remove(hiddenBar);
    }
    kuteSearchSheetOpen.value = false;
    kuteSearchLoading.value = false;
    _searchSheetRoute = null;
    endKuteSearchSession(container);
  }
}

const _kSearchSheetKey = 'kute_search';

/// The panel's widest on EXPANDED (see WIDE in the file header).
const double kSearchPanelMaxWidth = 760;

/// The panel's centred states' height (nothing found, searching).
const double _kPanelStateHeight = 240;

/// The panel's shortest (see WIDE in the file header).
const double kSearchPanelMinHeight = 360;


/// The search as a centred panel from MEDIUM up (see WIDE in the file
/// header): over the root navigator like the sheet, the sheet's barrier,
/// dismissed by a tap outside or Escape; it fades and rises a little on
/// the settle easing (at once under Reduce Motion). The surface draws its
/// own panel ([UnifiedSearchSurface.panel]).
Future<T?> _showSearchPanel<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  return showGeneralDialog<T>(
    context: context,
    useRootNavigator: true,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    // THE PANEL's dim, place and motion (kute_wide_frames.dart), shared
    // with every sheet's panel on EXPANDED (kute_dialog.dart).
    barrierColor: kutePanelBarrier,
    transitionDuration: kuteMotion(context, KuteMotion.settleDuration),
    pageBuilder: (dialogContext, _, __) {
      final window = MediaQuery.sizeOf(dialogContext);
      final keyboard = MediaQuery.viewInsetsOf(dialogContext).bottom;
      final width = KuteLayout.isExpanded(dialogContext)
          ? kSearchPanelMaxWidth
          : KuteLayout.columnMaxWidth;
      // The top stands still; the panel hugs its content under it.
      final top = kutePanelTop(window);
      final tallest = kutePanelTallest(window, keyboard: keyboard, top: top);
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: top),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: width,
                minHeight: math.min(kSearchPanelMinHeight, tallest),
                maxHeight: tallest,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: KuteLayout.paneGap),
                child: builder(dialogContext),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, _, child) {
      final curved =
          CurvedAnimation(parent: animation, curve: KuteMotion.settle);
      return kutePanelTransition(curved, child);
    },
  );
}

/// The search as the dropdown of the control it was opened from (see THE
/// TOP BAR'S FIELD in the file header): over the root navigator like the
/// centred panel, with no dim, dismissed by a click outside or Escape; it
/// fades in where it stands on the settle easing (at once under Reduce
/// Motion). The surface draws the field and the panel itself
/// ([UnifiedSearchSurface.attached]) in the places [_AttachedSearchFrame]
/// gives it.
Future<T?> _showAttachedSearchPanel<T>({
  required BuildContext context,
  required KuteSearchAnchor anchor,
  required WidgetBuilder builder,
}) {
  return Navigator.of(context, rootNavigator: true).push<T>(
    _AttachedSearchRoute<T>(
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      transitionDuration: kuteMotion(context, KuteMotion.settleDuration),
      pageBuilder: (_, __, ___) =>
          _AttachedSearchPanel(anchor: anchor, builder: builder),
      transitionBuilder: (context, animation, _, child) => FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: KuteMotion.settle),
        child: child,
      ),
    ),
  );
}

/// The attached panel's route: a dialog's with no dim (the barrier still
/// takes the click outside), which leaves when a result is chosen from it
/// ([_leaveAttachedSearch]).
class _AttachedSearchRoute<T> extends RawDialogRoute<T> {
  _AttachedSearchRoute({
    required super.pageBuilder,
    required String super.barrierLabel,
    required super.transitionDuration,
    super.transitionBuilder,
  }) : super(barrierDismissible: true, barrierColor: null);

  /// A result's sheet stands on the panel: the panel goes with it.
  bool _leaveWhenUncovered = false;

  /// A result was chosen and has opened (or not) over the panel. A page
  /// takes the panel's place at once; with [keepUnder] (a sheet built
  /// with the row's own context and ref, which must outlive it) the panel
  /// stays under what opened and goes when that closes.
  void resultOpened({required bool keepUnder}) {
    final navigator = this.navigator;
    if (navigator == null || !isActive) return;
    if (isCurrent) {
      // Nothing opened over it (a tab was chosen instead): it closes.
      if (!keepUnder) navigator.pop();
    } else if (keepUnder) {
      _leaveWhenUncovered = true;
    } else {
      navigator.removeRoute(this);
    }
  }

  @override
  void didPopNext(Route<dynamic> nextRoute) {
    super.didPopNext(nextRoute);
    if (!_leaveWhenUncovered) return;
    // After the navigator has finished with the pop that uncovered it.
    scheduleMicrotask(() {
      if (isActive && isCurrent) navigator?.pop();
    });
  }
}

/// The attached panel, closed by the result chosen from it (see THE TOP
/// BAR'S FIELD in the file header): called right after a result has opened its page
/// or its sheet. The centred panel and the phone's sheet stay open under
/// what they open, as before; nothing to do then.
void _leaveAttachedSearch({bool keepUnder = false}) {
  final route = _searchSheetRoute;
  if (route is _AttachedSearchRoute) route.resultOpened(keepUnder: keepUnder);
}

/// [_leaveAttachedSearch] for the tests, which open their own page or
/// sheet over the attached panel in place of a market's.
@visibleForTesting
void debugLeaveAttachedSearch({bool keepUnder = false}) =>
    _leaveAttachedSearch(keepUnder: keepUnder);

/// Under this width the attached panel's results are one column and
/// Moving now two across (a narrow browser window, an iPad upright).
const double kSearchTwoColumnsMinWidth = 640;

/// Where the attached surface draws its field and its panel, within the
/// box [_AttachedSearchPanel] gives it (the two together), and the words
/// and Sal's clip of the control the field stands on.
class _AttachedSearchFrame extends InheritedWidget {
  const _AttachedSearchFrame({
    required this.field,
    required this.panel,
    required this.label,
    required this.clip,
    this.clear,
    required super.child,
  });

  /// The field's rect in the box.
  final Rect field;

  /// Only where an icon button opened into the field: how far round the
  /// field the bar's own background is drawn (out to the bar's row and,
  /// on the right, to the window's edge when the field ends at the
  /// gutter), over the button's neighbours in the bar (the actions, the
  /// hub), so nothing of them shows round the field.
  final EdgeInsets? clear;

  /// The panel's rect in the box; its height is the panel's tallest.
  final Rect panel;
  final String label;
  final String clip;

  /// Whether the panel has the width for two result columns.
  bool get twoColumns => panel.width >= kSearchTwoColumnsMinWidth;

  static _AttachedSearchFrame? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_AttachedSearchFrame>();

  @override
  bool updateShouldNotify(_AttachedSearchFrame old) =>
      old.field != field ||
      old.panel != panel ||
      old.label != label ||
      old.clip != clip ||
      old.clear != clear;
}

/// The bar's background round the field an icon button opened into.
const double _kAttachedFieldClear = 8;

/// Places the attached surface on its control ([kuteAttachedPanelFrames])
/// and keeps it there: after a resize the control is read again
/// ([KuteSearchAnchor.now]) over the next frames (the top bar settles its
/// own row in a frame or two) and the field and the panel follow it.
class _AttachedSearchPanel extends StatefulWidget {
  const _AttachedSearchPanel({required this.anchor, required this.builder});

  final KuteSearchAnchor anchor;
  final WidgetBuilder builder;

  @override
  State<_AttachedSearchPanel> createState() => _AttachedSearchPanelState();
}

class _AttachedSearchPanelState extends State<_AttachedSearchPanel> {
  late KuteSearchAnchor _place = widget.anchor;
  Size? _window;
  int _reads = 0;

  void _readAgain() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Its place and its form only: its words are the ones it wore when
      // the search opened (the bar's context is hidden while it is up).
      final now = widget.anchor.now?.call();
      if (now != null &&
          (now.rect != _place.rect || now.button != _place.button)) {
        setState(() => _place = KuteSearchAnchor(
            rect: now.rect,
            label: _place.label,
            clip: _place.clip,
            button: now.button));
      }
      if (--_reads > 0) {
        _readAgain();
        WidgetsBinding.instance.scheduleFrame();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final window = MediaQuery.sizeOf(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    if (window != _window) {
      _window = window;
      final reading = _reads > 0;
      _reads = 3;
      if (!reading) _readAgain();
    }
    final frames = kuteAttachedPanelFrames(window, _place.rect,
        expand: _place.button, keyboard: keyboard);
    // One box for the two: from the field's top to the panel's foot.
    final box = Rect.fromLTRB(
        math.min(frames.field.left, frames.panel.left),
        frames.field.top,
        math.max(frames.field.right, frames.panel.right),
        frames.panel.bottom);
    final field = frames.field;
    final toEdge = field.right >= window.width - kuteAttachedPanelGutter - 0.5;
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: EdgeInsets.only(left: box.left, top: box.top),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: box.width,
            maxWidth: box.width,
            maxHeight: box.height,
          ),
          child: _AttachedSearchFrame(
            field: field.shift(-box.topLeft),
            panel: frames.panel.shift(-box.topLeft),
            label: _place.label,
            clip: _place.clip,
            // The bar's row: the field's own margin above it, under it too.
            clear: !_place.button
                ? null
                : EdgeInsets.fromLTRB(
                    _kAttachedFieldClear,
                    field.top,
                    toEdge ? window.width - field.right : _kAttachedFieldClear,
                    field.top),
            child: Builder(builder: widget.builder),
          ),
        ),
      ),
    );
  }
}

/// The open search sheet's route, read by the bar; null while none is up
/// (or before it has built).
Route<dynamic>? _searchSheetRoute;

/// Whether a page or a sheet the bar shows over stands on the open search
/// sheet (KuteBarRouteObserver.covered): a result's market page, its
/// slip, a transaction's detail. The sheet holds the bar only while it is
/// on top (kute_bar_context.dart, THE SEARCH SHEET ONLY HOLDS THE BAR
/// WHILE IT IS ON TOP): covered, the bar is the covering surface's own
/// (its trade row, its primary and round share button), whether the pill
/// travelled to the composer or the sheet hid the bar (Reduce Motion).
bool kuteSearchSheetCovered() {
  final route = _searchSheetRoute;
  return route != null && KuteBarRouteObserver.covered(route);
}

/// Records the search sheet's route as the sheet builds. Only this probe
/// depends on the route's status; the surface under it is the same
/// widget and is not rebuilt.
class _SearchSheetRouteProbe extends StatelessWidget {
  const _SearchSheetRouteProbe({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    _searchSheetRoute = ModalRoute.of(context) ?? _searchSheetRoute;
    return child;
  }
}

/// True while the search sheet is up. The dock's "Search or manage with
/// AI" pill shrinks and fades while it is (kute_bottom_action_bar.dart), and
/// springs back when it closes.
final ValueNotifier<bool> kuteSearchSheetOpen = ValueNotifier<bool>(false);

/// True while the open search sheet is reading results for a query. The
/// dock's Sal sweeps faster while it is and is happy for a beat when it
/// turns false again.
final ValueNotifier<bool> kuteSearchLoading = ValueNotifier<bool>(false);

/// Seeds the providers [UnifiedSearchSurface] reads and starts a clean Sal
/// session, exactly as the surface expects on entry. [showKuteSearch] calls
/// it before opening its own sheet; a host that EMBEDS the surface (the "+"
/// sheet, which grows into it instead of opening a second window) calls it
/// when the surface appears and pairs it with [endKuteSearchSession] when the
/// host goes away. Returns the category actually seeded — a wallet-scoped
/// open forces transactions.
SearchCategory beginKuteSearchSession(
  ProviderContainer container, {
  SearchCategory initialCategory = SearchCategory.all,
  bool lockCategory = false,
  String? walletId,
  String? ledgerWalletId,
  // Only the public market legs, whatever the category (send mode).
  bool marketsOnly = false,
}) {
  final effectiveCategory =
      walletId == null ? initialCategory : SearchCategory.transactions;
  marketsOnly = marketsOnly ||
      ledgerWalletId != null ||
      walletId == null &&
          lockCategory &&
          (effectiveCategory == SearchCategory.predictions ||
              effectiveCategory == SearchCategory.perpetuals);
  // An embedded host can reopen without ending: close the previous open
  // out first so every `search_opened` gets its `search_closed`.
  _reportSearchClosed(container);
  container.read(searchQueryProvider.notifier).state = '';
  container.read(searchWalletScopeProvider.notifier).state = walletId;
  container.read(searchLedgerWalletIdProvider.notifier).state = ledgerWalletId;
  container.read(searchMarketsOnlyProvider.notifier).state = marketsOnly;
  container.read(selectedSearchCategoryProvider.notifier).state =
      effectiveCategory;
  container.read(searchPredictionsTopicProvider.notifier).state = null;
  container.read(advisorSessionProvider.notifier).clear();
  _searchStats = _SearchSessionStats();
  return effectiveCategory;
}

/// Reports the open search session (if any) as `search_closed`, plus
/// `sal_closed` when it turned into a Sal conversation. Reads the
/// conversation before it is cancelled or cleared: a turn still loading
/// here is one the user closed on. Once per session: the slot is emptied.
void _reportSearchClosed(ProviderContainer container) {
  final stats = _searchStats;
  _searchStats = null;
  if (stats == null) return;
  final advisor = container.read(advisorSessionProvider);
  if (advisor.isActive) {
    trackSalClosed(advisor, entry: 'search', surface: 'search');
  }
  TrackingService.track('search_closed', params: {
    'outcome': stats.resultsTapped > 0
        ? 'result_tapped'
        : advisor.isActive
            ? 'asked_sal'
            : stats.settledQueries > 0 || stats.submitted
                ? 'searched_no_tap'
                : 'no_query',
    'results_tapped': stats.resultsTapped,
    'queries': stats.settledQueries,
    'close_method': stats.closeMethod,
    'time_in_flow_ms': stats.watch.elapsed.inMilliseconds,
    'time_in_flow_bucket': _searchTimeBucket(stats.watch.elapsed),
  });
}

/// Undoes [beginKuteSearchSession]: the Sal turn in flight is cancelled and
/// every scope the surface set is released, so the next open starts clean.
void endKuteSearchSession(ProviderContainer container) {
  _reportSearchClosed(container);
  container.read(advisorSessionProvider.notifier).cancel();
  container.read(searchQueryProvider.notifier).state = '';
  container.read(searchWalletScopeProvider.notifier).state = null;
  container.read(searchLedgerWalletIdProvider.notifier).state = null;
  container.read(searchMarketsOnlyProvider.notifier).state = false;
}

/// The composer's hint with Sal available: the bar's own words, "Search
/// or Manage with AI", narrowed to the venue the sheet opens on
/// ("Search predictions or Manage with AI", "Search investments or
/// manage with AI"). The pill's travel lands on the same words.
String searchManageAiHint(BuildContext context, SearchCategory category) {
  final l10n = context.l10n;
  return switch (category) {
    SearchCategory.predictions => l10n.searchPredictionsOrManageAi,
    SearchCategory.perpetuals => l10n.searchInvestmentsOrManageAi,
    SearchCategory.all || SearchCategory.transactions => l10n.searchOrManageAi,
  };
}

/// The unified search surface itself: category tabs, live results and the
/// one composer that searches while you type and asks Sal on send.
///
/// [showKuteSearch] hosts it as a modal sheet with its own chrome. With
/// [embedded] true it renders as a bare content column instead, for a host
/// that already owns the sheet surface, the drag handle and the keyboard
/// inset (the "+" sheet). An embedded host must run
/// [beginKuteSearchSession] / [endKuteSearchSession] itself.
class UnifiedSearchSurface extends ConsumerStatefulWidget {
  final SearchCategory initialCategory;
  final bool searchFirst;
  final bool lockCategory;
  final List<(SearchCategory, String)>? scopedTabs;
  final String? walletId;
  final String? searchHint;
  final String? initialQuery;
  final bool embedded;

  /// A centred panel from MEDIUM up (see WIDE in the file header): the
  /// panel's own surface, no drag handle, the composer focused on open.
  final bool panel;

  /// The dropdown of the desktop top bar's search control (see THE TOP
  /// BAR'S FIELD in the file header): the composer is the field typed
  /// in over that control, the panel hangs under it on the attached
  /// panel's surface (no row for the close X), nothing rising. Built
  /// under an [_AttachedSearchFrame].
  final bool attached;

  /// The bar's context this sheet opened with (kute_bar_context.dart).
  final KuteBarContext? barContext;

  /// Sent to Sal once the sheet has slid in (see [showKuteSearch]).
  final String? initialQuestion;

  /// On the composer, so [showKuteSearch] can read where it stands when
  /// the sheet closes (the pill travels back from there).
  final GlobalKey? composerKey;

  /// SEND MODE (see the file header); null: the ordinary sheet.
  final SendPickSession? sendPick;
  const UnifiedSearchSurface({
    super.key,
    this.initialCategory = SearchCategory.all,
    this.searchFirst = false,
    this.lockCategory = false,
    this.scopedTabs,
    this.walletId,
    this.searchHint,
    this.initialQuery,
    this.embedded = false,
    this.panel = false,
    this.attached = false,
    this.barContext,
    this.initialQuestion,
    this.composerKey,
    this.sendPick,
  });

  @override
  ConsumerState<UnifiedSearchSurface> createState() =>
      _UnifiedSearchSurfaceState();
}

class _UnifiedSearchSurfaceState extends ConsumerState<UnifiedSearchSurface> {
  int _queryGeneration = 0;
  Timer? _queryDebounce;
  // `search_results_settled`: fires once per distinct settled query +
  // category, after the remote legs stop loading. Never the query itself;
  // the key only lives in memory for the dedupe.
  Timer? _settleTimer;
  String? _lastSettledKey;
  // What the last build showed, read by the settle timer (no events fire
  // from build).
  int _visibleResults = 0;
  List<String> _visibleTypes = const [];
  bool _resultsLoading = false;
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  // Whether the field holds text: flipped from the composer's onChanged so
  // the scope chip comes and goes on the first and the last keystroke, not
  // only once a query is published.
  bool _draft = false;
  bool _blocked = false;
  @override
  void initState() {
    super.initState();
    // Rebuild on focus change so the live type-ahead overlay appears while the
    // composer is focused and hides when the keyboard is dismissed / on send.
    _focusNode.addListener(() {
      if (mounted) setState(() {});
    });
    // The keyboard stays DOWN on open, every variant (founder, 31 October
    // 2026: "still too dense"): the blocks have the screen and the
    // composer waits at the bottom edge until the person taps it. Nothing
    // else runs on open: results, and the live sports feed they use, wait
    // for the first query. A supplied question waits for the sheet to settle.
    final question = widget.initialQuestion?.trim() ?? '';
    if (question.isNotEmpty) {
      _controller.text = question;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _initialQuestion = Timer(KuteMotion.sheetInDuration, () {
          if (mounted) unawaited(_submit());
        });
      });
    } else {
      final query = widget.initialQuery?.trim() ?? '';
      if (query.isEmpty) return;
      _controller.value = TextEditingValue(
        text: query,
        selection: TextSelection.collapsed(offset: query.length),
      );
      _draft = true;
      // Use the same privacy check as a typed query. An edit or dismissal
      // before the first frame wins over this handoff.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _queryGeneration == 0) _onChanged(query);
      });
    }
  }

  Timer? _initialQuestion;

  /// A sheet opened from the bar on a screen with its own action rows
  /// (kute_bar_context.dart): the market page's preview card and rows take
  /// the top, the filter pills (search scoping) stay out, and the sheet
  /// fits its content while nothing is typed.
  bool get _contextScreen =>
      widget.barContext != null && widget.barContext!.hasRecommendations;

  @override
  void dispose() {
    _initialQuestion?.cancel();
    _queryDebounce?.cancel();
    _settleTimer?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  // Keep editing immediate, but coalesce privacy checks and local matching.
  // Remote providers cancel their own delayed/in-flight work on query change.
  void _onChanged(String value) {
    final generation = ++_queryGeneration;
    _queryDebounce?.cancel();
    ref.read(searchQueryProvider.notifier).state = '';
    final draft = value.trim().isNotEmpty;
    if (draft != _draft || _blocked) {
      setState(() {
        _draft = draft;
        _blocked = false;
      });
    }
    if (!draft) return;
    _queryDebounce = Timer(
      const Duration(milliseconds: 150),
      () => _publishSafeQuery(value, generation),
    );
  }

  Future<void> _publishSafeQuery(String value, int generation) async {
    var safe = false;
    try {
      safe = await AdvisorInputGuard.isSafe(value);
    } catch (_) {
      // Unchecked text never reaches a public search provider.
    }
    if (!mounted || generation != _queryGeneration) return;
    if (!safe) {
      ref.read(searchQueryProvider.notifier).state = '';
      setState(() => _blocked = true);
      return;
    }
    if (!ref.read(advisorSessionProvider).isActive) {
      // The first query joins the live sports feed, so in-play prediction
      // markets in the results get tagged live with a real scoreline even
      // when search was opened from a surface that never connected it.
      // Idempotent: `connect()` does nothing when already connected.
      if (widget.walletId == null) {
        ref.read(sportsLiveProvider.notifier).connect();
      }
      ref.read(searchQueryProvider.notifier).state = value.trim();
      _scheduleSettle(value.trim(), generation);
    }
  }

  /// Reports the results a query settled on: once the user has stopped
  /// typing and the remote legs have answered (bounded wait), once per
  /// distinct query + category. Counts and the categorical row kinds only.
  void _scheduleSettle(String query, int generation, [int attempt = 0]) {
    _settleTimer?.cancel();
    if (widget.walletId != null || query.isEmpty) return;
    _settleTimer = Timer(Duration(milliseconds: attempt == 0 ? 1200 : 600), () {
      if (!mounted || generation != _queryGeneration) return;
      if (ref.read(advisorSessionProvider).isActive) return;
      if (ref.read(searchQueryProvider).trim() != query) return;
      if (_resultsLoading && attempt < 6) {
        _scheduleSettle(query, generation, attempt + 1);
        return;
      }
      final category = ref.read(selectedSearchCategoryProvider).name;
      final key = '$category|$query';
      if (key == _lastSettledKey) return;
      _lastSettledKey = key;
      _searchStats?.settledQueries++;
      TrackingService.track('search_results_settled', params: {
        'category': category,
        'query_length': query.length,
        'query_length_bucket': _searchLengthBucket(query.length),
        'result_count': _visibleResults,
        'result_count_bucket': _searchCountBucket(_visibleResults),
        'has_results': _visibleResults > 0,
        'result_types': _visibleTypes.join(','),
        'still_loading': _resultsLoading,
        'ai_enabled': ref.read(aiEnabledProvider).valueOrNull ?? true,
      });
    });
  }

  /// Search results update while typing; submitting asks Sal a general question.
  /// With AI disabled, submit only publishes a privacy-checked search query.
  Future<void> _submit() async {
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    HapticFeedback.lightImpact();
    // Kept in Recent (on the device only).
    unawaited(SearchRecentStore.record(
        SearchRecentEntry(kind: SearchRecentKind.query, id: q, label: q)));
    _focusNode.unfocus();
    final aiEnabled = ref.read(aiEnabledProvider).valueOrNull ?? true;
    if (!mounted) return;
    // Send mode searches on send too: Sal answers nothing there.
    if (!aiEnabled || widget.sendPick != null) {
      // Its length only; the query text never leaves the device.
      _searchStats?.submitted = true;
      TrackingService.track('search_submitted', params: {
        'query_length': q.length,
        'query_length_bucket': _searchLengthBucket(q.length),
        'category': ref.read(selectedSearchCategoryProvider).name,
        'ai_enabled': aiEnabled,
      });
      _queryDebounce?.cancel();
      await _publishSafeQuery(q, ++_queryGeneration);
      return;
    }
    // Send to the assistant — appends a chat turn (history is preserved).
    _queryGeneration++;
    _queryDebounce?.cancel();
    _settleTimer?.cancel();
    // The first question turns this search into a Sal conversation: that
    // is Sal opening (the bar is the one way in). Follow-ups in the same
    // conversation don't re-open.
    final session = ref.read(advisorSessionProvider.notifier);
    if (!ref.read(advisorSessionProvider).isActive) {
      TrackingService.salOpened(entry: 'search', surface: 'search');
    }
    session.setAnalyticsSurface('search');
    session.setEntrySource('search');
    // The bar's context (a receipt, a market) grounds the answer.
    session.ask(q,
        context: widget.barContext?.advisorContext,
        input: 'typed',
        locale: Localizations.localeOf(context).languageCode);
    _controller.clear();
    ref.read(searchQueryProvider.notifier).state = '';
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(searchQueryProvider).trim();
    final advisor = ref.watch(advisorSessionProvider);
    if (advisor.isActive && ref.watch(aiEnabledProvider).valueOrNull != false) {
      // Active chat does not subscribe to account or market search providers.
      // The conversation is only content inside this sheet's own chrome.
      return _buildSheet(
        context,
        chat: true,
        children: [
          Expanded(
            child: SalChatPanel(
              advisorContext:
                  advisor.context ?? const AdvisorContext(surface: 'chat'),
            ),
          ),
          if (widget.embedded) SizedBox(height: 8.h),
        ],
      );
    }
    final category = ref.watch(selectedSearchCategoryProvider);
    final hasDraft = _controller.text.trim().isNotEmpty;
    // Send mode (see the file header): markets only, on the venues where
    // a pick can be sent; the sheet's route kept for the send's close.
    final send = widget.sendPick;
    send?.attach(ModalRoute.of(context));
    final sendVenues = send == null
        ? null
        : sendPickVenues(ref.watch(runtimeCapabilitiesProvider));
    final localAsync = ref.watch(unifiedSearchResultsProvider);
    final local = localAsync.valueOrNull ?? UnifiedSearchResults.empty;
    final globalAsync = ref.watch(globalMarketResultsProvider);
    final hlAsync = ref.watch(globalHyperliquidResultsProvider);

    final globalResults = globalAsync.valueOrNull ?? const [];
    final globalLoading = query.isNotEmpty && globalAsync.isLoading;
    final hlResults = hlAsync.valueOrNull ?? const [];
    final hlLoading = query.isNotEmpty && hlAsync.isLoading;

    // Master AI kill switch (fail-open while loading). When AI is off the
    // surface degrades to search-only: no chat, no send-to-Sal.
    final aiEnabled = ref.watch(aiEnabledProvider).valueOrNull ?? true;

    // Visibility per category filter.
    final showTx = send == null &&
        (category == SearchCategory.all ||
            category == SearchCategory.transactions);
    final showPredictions = (category == SearchCategory.all ||
            category == SearchCategory.predictions) &&
        (sendVenues?.predictions ?? true);
    // Hyperliquid markets (perps + stock tokens) show under All and the
    // dedicated Perpetuals filter.
    final showPerpetuals = (category == SearchCategory.all ||
            category == SearchCategory.perpetuals) &&
        (sendVenues?.investing ?? true);
    // A query that names a category ("soccer", "nfl", "art") leads the
    // Predictions group with that category, a row that opens the browse on
    // it (search_category_match.dart). The leagues are known under the
    // Predictions scope, where their list is read for the topic row. Every
    // category, whatever the policy refuses here (founder, 12 November
    // 2026): a refused category's bet slip opens shut.
    final categoryHit = showPredictions && query.isNotEmpty
        ? polySearchCategoryHit(
            query,
            context.l10n,
            pills: PolyPill.values,
            leagues: category == SearchCategory.predictions
                ? ref.watch(polySportsLeaguesProvider)
                : const [],
          )
        : null;
    // "Show more" under the Predictions scope: the next venue page.
    final paging = ref.watch(searchPredictionsPagingProvider);
    // The person's own positions are history and sit with Transactions;
    // Predictions and Investing list markets only.
    final txSection = showTx &&
        (local.transactions.isNotEmpty || local.ownedPositions.isNotEmpty);
    final predictionSection = showPredictions &&
        (globalResults.isNotEmpty || globalLoading || categoryHit != null);
    final perpetualsSection =
        showPerpetuals && (hlResults.isNotEmpty || hlLoading);

    final hasAnyResult = txSection || predictionSection || perpetualsSection;

    // Result rows grouped by type: Investing, Predictions and Transactions,
    // nothing else. Under the "All" scope all three can appear at once, so
    // each group is a block (its 13 sp title over its rows) and shows its
    // first [kSearchSectionCap] with a "See all" that switches the scope
    // to it. Under a single scope only one group shows, whole and
    // unlabelled (the scope chip already names it).
    //
    // Within Investing the market the person named leads (exact ticker or
    // name, then prefixes, then the rest); within Predictions the markets
    // about the query lead (its title, a game's team), the ones listing it
    // among many outcomes after, a game in play first within each
    // (search_result_order.dart). The
    // groups themselves always read Predictions, Investing, Transactions,
    // so a group never jumps when the remote results land.
    final sportsLive = ref.read(sportsLiveProvider);
    final rankedHl = rankInvestingResults(query, hlResults);
    final rankedGlobal = rankPredictionResults(
      globalResults,
      (r) => r.event,
      query: query,
      isLive: (r) =>
          r.event.isInPlay ||
          (_liveUpdateFor(r.event, sportsLive)?.isInPlay ?? false),
    );
    final investing = _ResultGroup(
      key: 'investing',
      label: context.l10n.trading,
      filter: SearchCategory.perpetuals,
      loading: hlLoading,
      rows: [
        for (final r in rankedHl)
          (int p) => _HlMarketRow(
              key: ValueKey('hl-${r.kind.name}-${r.wireCoin}'),
              result: r,
              position: p),
      ],
    );
    final predictions = _ResultGroup(
      key: 'predictions',
      label: context.l10n.predictions,
      filter: SearchCategory.predictions,
      loading: globalLoading,
      rows: [
        if (categoryHit != null)
          (int p) => _CategoryHitRow(
              key: ValueKey('poly-category-${categoryHit.key}'),
              hit: categoryHit,
              position: p),
        for (final r in rankedGlobal)
          (int p) => _GlobalMarketRow(
              key: ValueKey('poly-${r.event.slug}-${r.event.id}'),
              result: r,
              position: p),
      ],
      more: paging.hasMore && !paging.loadingMore
          ? _SeeAllRow(
              key: const ValueKey('search-show-more'),
              label: context.l10n.searchShowMore,
              onTap: () => ref
                  .read(polySearchFeedProvider(ref.read(polySearchQueryProvider)).notifier)
                  .loadMore(),
            )
          : null,
    );
    // The wallet tag only tells rows apart when they come from more than
    // one wallet; from one wallet it would repeat on every row.
    final showWalletTags =
        local.transactions.map((r) => r.walletName).toSet().length > 1;
    final transactions = _ResultGroup(
      key: 'transactions',
      label: context.l10n.transactions,
      filter: SearchCategory.transactions,
      rows: [
        // The person's own prediction positions first, then the rest.
        for (final r in local.ownedPositions)
          (int p) => _OwnedPositionRow(result: r, position: p),
        for (final r in local.transactions)
          (int p) => _TransactionRow(
              result: r, position: p, showWallet: showWalletTags),
      ],
    );
    // Under All: Predictions, then Investing, then Transactions, always
    // (founder, 2026-10-27); a group with nothing to show is left out.
    final groups = <_ResultGroup>[
      if (predictionSection) predictions,
      if (perpetualsSection) investing,
      if (txSection) transactions,
    ];
    // `pos` numbers the result rows in display order (analytics position
    // on tap); skeletons and "See all" take no number.
    var pos = 0;
    final labelGroups = category == SearchCategory.all;
    final resultChildren = <Widget>[];
    // The panel on EXPANDED (see WIDE in the file header): under All,
    // Predictions and Investing side by side, Transactions under them.
    final sideBySide = widget.panel &&
        labelGroups &&
        predictionSection &&
        perpetualsSection &&
        KuteLayout.isExpanded(context) &&
        // The attached panel in a narrow window: one column.
        (_AttachedSearchFrame.maybeOf(context)?.twoColumns ?? true);
    final columns = <List<Widget>>[];
    for (final (gi, g) in groups.indexed) {
      final capped = labelGroups && g.rows.length > kSearchSectionCap;
      final shown = capped ? g.rows.take(kSearchSectionCap) : g.rows;
      final rows = [for (final build in shown) build(pos++)];
      final waiting = rows.isEmpty && g.loading;
      final paired = sideBySide && gi < 2;
      final blockChildren = paired ? <Widget>[] : resultChildren;
      if (paired) columns.add(blockChildren);
      // 28 between groups; under All each group is a block (its title
      // over its rows, 14 apart, nothing drawn between them); under one
      // scope the rows alone, whole and unlabelled.
      if (gi > 0 && !paired) {
        resultChildren.add(SizedBox(height: kSearchBlockGap.h));
      }
      if (labelGroups) {
        blockChildren.add(
            SearchBlockHeader(key: ValueKey('header-${g.key}'), text: g.label));
      }
      blockChildren.add(ArrivalSwitcher(
        key: ValueKey('group-${g.key}'),
        // Skeleton rows hold the group's place until its rows land, then
        // cross-fade into them while the height eases.
        state: waiting ? 'loading' : 'rows',
        child: waiting
            ? const _GroupSkeleton()
            : SearchRowList(
                children: [
                  ...rows,
                  if (capped)
                    _SeeAllRow(onTap: () {
                      TrackingService.searchCategoryChanged(g.filter.name,
                          source: 'see_all');
                      ref.read(selectedSearchCategoryProvider.notifier).state =
                          g.filter;
                    })
                  else if (!labelGroups && g.more != null)
                    g.more!,
                ],
              ),
      ));
      if (paired && gi == 1) {
        resultChildren.insert(
          0,
          Row(
            key: const ValueKey('search-results-side-by-side'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (ci, column) in columns.indexed) ...[
                if (ci > 0) SizedBox(width: kSearchBlockGap.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: column,
                  ),
                ),
              ],
            ],
          ),
        );
      }
    }
    // Snapshot for the settle timer: plain fields, no event from build.
    _visibleResults = pos;
    _visibleTypes = [
      for (final g in groups)
        if (g.rows.isNotEmpty) g.key,
    ];
    _resultsLoading = localAsync.isLoading || globalLoading || hlLoading;
    // The dock's Sal follows (faster while loading, a beat when results
    // land); after the frame, never from inside the build.
    final loadingNow = _resultsLoading && query.isNotEmpty;
    if (kuteSearchLoading.value != loadingNow) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) kuteSearchLoading.value = loadingNow;
      });
    }

    // Warm the HL universe while the Investing result leg can show, so
    // tapping a searched market resolves to the detail sheet
    // (`hyperliquidMarketProvider(coin)` needs the perp/spot lists loaded).
    if (query.isNotEmpty && showPerpetuals) {
      ref.watch(hyperliquidAllMarketsProvider);
    }

    final typing = query.isNotEmpty || hasDraft;

    // Active chat returns above. The remaining content is deterministic
    // search. [bodyKey] names the state the body is in: the home, the
    // results, nothing found, a draft; a change cross-fades over 150 ms.
    final Widget body;
    final String bodyKey;
    final gutters = EdgeInsets.fromLTRB(
        kSearchSheetGutter.w, 12.h, kSearchSheetGutter.w, 16.h);
    if (widget.walletId != null) {
      body = _WalletActivityResults(walletId: widget.walletId!, query: query);
      bodyKey = 'wallet';
    } else if (query.isNotEmpty) {
      if (!hasAnyResult && localAsync.isLoading) {
        body = Padding(padding: gutters, child: const _GroupSkeleton());
        bodyKey = 'loading';
      } else if (!hasAnyResult) {
        body = SearchEmptyState(text: context.l10n.searchNoResultsFor(query));
        bodyKey = 'empty';
      } else {
        body = ListView(
          // The panel hugs its rows (see WIDE in the file header).
          shrinkWrap: widget.panel,
          // Manual (not onDrag) — scrolling the results must NOT dismiss
          // the keyboard out from under the user mid-search.
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
          padding: gutters,
          children: resultChildren,
        );
        bodyKey = 'results';
      }
    } else if (hasDraft) {
      body = SearchEmptyState(
        text: _blocked
            ? context.l10n.salPrivateInputBlocked
            : context.l10n.searchSearching,
        sad: false,
      );
      bodyKey = 'draft';
    } else {
      // The search home: Recent, Moving now and the trending predictions,
      // scoped by the pills (search_rows.dart). On a context screen it is
      // the screen's preview card and its action rows, sized to them.
      body = _SearchHome(
        category: category,
        panel: widget.panel,
        barContext: widget.barContext,
        sendVenues: sendVenues,
        onRecentQuery: (q) {
          _controller.text = q;
          _controller.selection = TextSelection.collapsed(offset: q.length);
          _onChanged(q);
        },
      );
      bodyKey = 'home';
    }
    // The scope chip ("All ⌄") at the end of the composer line, only once
    // there is a query: it narrows the results through a short menu
    // (_showScopeMenu). The empty home has none (founder, 31 October
    // 2026: "still too dense"); a context screen never has one (its rows
    // are not a search). A pool-scoped sheet offers its OWN set even
    // under lockCategory.
    final scopes = sendVenues != null
        // Send mode: the market scopes it offers, never Transactions.
        ? [
            (SearchCategory.all, context.l10n.searchFilterAll),
            if (sendVenues.predictions)
              (SearchCategory.predictions, context.l10n.predictions),
            if (sendVenues.investing)
              (SearchCategory.perpetuals, context.l10n.trading),
          ]
        : widget.scopedTabs ??
            (!widget.lockCategory && !_contextScreen
                ? _ScopeChip.standardScopes(context)
                : null);
    final Widget? scope = typing && scopes != null
        ? _ScopeChip(selected: category, scopes: scopes)
        : null;
    // Under the Predictions scope the topics row (All, Politics, Sports …
    // Art) narrows the venue search to one category, the same pills as
    // the Predictions browse.
    final topics = scope != null && category == SearchCategory.predictions
        ? const _PredictionTopicsRow()
        : null;

    final sendLabel = send != null
        ? context.l10n.searchAction
        : context.l10n.salSendQuestion;
    // The panel: typing searches at once (a hardware keyboard), unless a
    // question is already on its way to Sal.
    final autofocus =
        widget.panel && (widget.initialQuestion?.trim() ?? '').isEmpty;
    final attachedFrame =
        widget.attached ? _AttachedSearchFrame.maybeOf(context) : null;
    final Widget composer = attachedFrame != null
        // The top bar's field itself, typed in where it stands (see THE
        // TOP BAR'S FIELD in the file header): its own words stay as the
        // placeholder.
        ? KuteSearchFieldLine(
            surfaceKey: const ValueKey('search-field-composer'),
            label: attachedFrame.label,
            clip: attachedFrame.clip,
            height: attachedFrame.field.height,
            focused: _focusNode.hasFocus,
            autofocus: autofocus,
            controller: _controller,
            focusNode: _focusNode,
            onChanged: _onChanged,
            onSubmit: _submit,
            aiEnabled: aiEnabled,
            sendLabel: sendLabel,
            scope: scope,
          )
        // The composer line, pinned at the top under the handle: searches
        // while typing, asks Sal on send; the content scrolls under it.
        // Transparent while the pill is travelling to or from it
        // (search_morph.dart): the travelling copy is the one on screen
        // then.
        : ValueListenableBuilder<bool>(
            valueListenable: kuteSearchMorphing,
            builder: (context, morphing, child) =>
                Opacity(opacity: morphing ? 0 : 1, child: child),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: KuteSearchComposer.gutter(context)),
              child: KuteSearchComposer(
                key: widget.composerKey,
                autofocus: autofocus,
                controller: _controller,
                focusNode: _focusNode,
                onChanged: _onChanged,
                onSubmit: _submit,
                aiEnabled: aiEnabled,
                // Send mode's arrow searches (Sal answers nothing there).
                sendLabel: sendLabel,
                scope: scope,
                // With Sal available the field names both jobs, the words
                // the pill wears; search-only keeps the scoped hint. Send
                // mode says what the search is for.
                hint: send != null
                    ? context.l10n.sendPickSearchHint
                    : aiEnabled
                        ? searchManageAiHint(context, widget.initialCategory)
                        : (widget.initialCategory ==
                                    SearchCategory.perpetuals ||
                                widget.initialCategory ==
                                    SearchCategory.predictions)
                            ? context.l10n.searchMarketsHint
                            : context.l10n.searchYourWallet,
              ),
            ),
          );
    return _buildSheet(
      context,
      composer: composer,
      children: [
        if (topics != null) topics,
        _bodySlot(
          AnimatedSwitcher(
            duration: kuteMotion(context, const Duration(milliseconds: 150)),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            layoutBuilder: (current, previous) => Stack(
              // The panel: as tall as the state on screen.
              fit: widget.panel ? StackFit.loose : StackFit.expand,
              alignment: Alignment.topCenter,
              children: [...previous, if (current != null) current],
            ),
            child: KeyedSubtree(
                key: ValueKey(bodyKey),
                // The panel's centred states (nothing found, searching,
                // the skeleton) at a set height: a Center takes all the
                // room it is given, and the panel hugs its content.
                child: widget.panel &&
                        const {'empty', 'draft', 'loading'}.contains(bodyKey)
                    ? SizedBox(height: _kPanelStateHeight, child: body)
                    : body),
          ),
        ),
        // Sal's disclaimer sits under its answers, once; the search
        // composer carries none. The host of an embedded surface owns the
        // keyboard inset; its content always ends this gap above the
        // sheet's edge.
        if (widget.embedded) SizedBox(height: 8.h),
      ],
    );
  }

  /// The body's slot in the column: all the room on the phone's sheet;
  /// in the panel only what the body needs, up to the room there is (see
  /// WIDE in the file header).
  Widget _bodySlot(Widget child) => widget.panel
      ? Flexible(fit: FlexFit.loose, child: child)
      : Expanded(child: child);

  Widget _buildSheet(
    BuildContext context, {
    required List<Widget> children,
    // The composer: the first of [children], but for the attached panel,
    // whose composer is the field over the bar's.
    Widget? composer,
    bool chat = false,
  }) {
    final attachedFrame =
        widget.attached ? _AttachedSearchFrame.maybeOf(context) : null;
    if (composer != null && attachedFrame == null) {
      children = [composer, ...children];
    }
    // Send mode: the rows open their markets in send mode (SendPickScope).
    final send = widget.sendPick;
    Widget scoped(Widget sheet) =>
        send == null ? sheet : SendPickScope(session: send, child: sheet);
    // Embedded: the host sheet already draws the surface, the drag handle
    // and the keyboard / bottom inset (AppBottomSheetContainer), so the
    // surface is only its content column. Adding any of it again would
    // double the padding and stack two handles.
    if (widget.embedded) return scoped(Column(children: children));
    // The shared sheet: AppBottomSheetContainer owns the surface, the
    // keyboard (followed frame by frame) and the home-indicator inset.
    // Searching keeps only the drag handle, where the shared header draws
    // it; a conversation wears the shared header with its close X, as the
    // Ask Sal sheet does.
    // The content rises a little and fades in, staggered 80 ms after the
    // sheet starts (its route animation, from a fifth in), on the settle
    // easing; at once under Reduce Motion.
    final route = ModalRoute.of(context);
    Widget entrance(Widget child) {
      final animation = route?.animation;
      // The attached panel fades in where it stands, under the field.
      if (attachedFrame != null) return child;
      if (animation == null || kuteReduceMotion(context)) return child;
      final curved = CurvedAnimation(
          parent: animation,
          curve: const Interval(0.2, 1.0, curve: KuteMotion.settle));
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position:
              Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero)
                  .animate(curved),
          child: child,
        ),
      );
    }

    void close() {
      // Named on search_closed; the pop is the button's own.
      _searchStats?.closeMethod = 'close_button';
      Navigator.of(context).pop();
    }

    final content = Column(
      mainAxisSize: widget.panel ? MainAxisSize.min : MainAxisSize.max,
        children: [
          if (chat)
            AppBottomSheetHeader(
              title: context.l10n.salChatWith,
              trailing: const AppBottomSheetCloseButton(),
            )
          else if (send != null)
            // Send mode's heading says what this sheet is for, and for
            // whom (send_pick_session.dart): the first steps' own header.
            SheetTitleHeader(
              title: sendPickSheetTitle(context.l10n, send),
              onClose: close,
            )
          else if (attachedFrame == null)
            // (The attached panel has no such row: a click outside it.)
            // The drag handle with the shared close X at the row's end
            // (founder, 27 October 2026: a way out besides dragging down).
            // The same circled X the bet and order slips wear
            // (KuteCloseButton; founder, 28 October 2026).
            SizedBox(
              height: kSearchSheetHandleRow.h,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (!widget.panel)
                    Positioned(
                      top: 12.h,
                      child: AppDecorations.dragHandle(context),
                    ),
                  Positioned(
                    right: 16.w,
                    top: 6.h,
                    child: KuteCloseButton(onPressed: close),
                  ),
                ],
              ),
            ),
          _bodySlot(
            entrance(send == null
                ? Column(
                    mainAxisSize:
                        widget.panel ? MainAxisSize.min : MainAxisSize.max,
                    children: children)
                // The heading's edge (20, the first steps' content edge):
                // the title, the line, the rows and the X on one line.
                : Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal:
                            20.w - KuteSearchComposer.gutter(context)),
                    child: Column(
                        mainAxisSize: widget.panel
                            ? MainAxisSize.min
                            : MainAxisSize.max,
                        children: children),
                  )),
          ),
        ],
      );
    if (attachedFrame != null) {
      // The attached panel (see THE TOP BAR'S FIELD in the file header):
      // the field typed in at the bar's own place, the same content
      // hanging under it on the attached panel's surface. The surface is
      // outside the size's easing, so its hairline and shadow follow the
      // height and are never cut by it. A conversation has its own
      // composer: the bar's field rests above it.
      final field = attachedFrame.field;
      final panel = attachedFrame.panel;
      return scoped(Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: field.left),
              child: SizedBox(
                width: field.width,
                height: field.height,
                child: chat
                    ? null
                    : attachedFrame.clear == null
                        ? composer
                        : Stack(
                            clipBehavior: Clip.none,
                            fit: StackFit.expand,
                            children: [
                              Positioned(
                                left: -attachedFrame.clear!.left,
                                top: -attachedFrame.clear!.top,
                                right: -attachedFrame.clear!.right,
                                bottom: -attachedFrame.clear!.bottom,
                                child: IgnorePointer(
                                  child: ColoredBox(
                                      color: context.colors.background),
                                ),
                              ),
                              if (composer != null) composer,
                            ],
                          ),
              ),
            ),
            const SizedBox(height: kuteAttachedPanelGap),
            Flexible(
              child: Padding(
                padding: EdgeInsets.only(left: panel.left),
                child: ConstrainedBox(
                  // As wide as its frame, as tall as its content (no
                  // least height: a dropdown hugs what it lists).
                  constraints: BoxConstraints(
                      minWidth: panel.width, maxWidth: panel.width),
                  child: DecoratedBox(
                    decoration: kuteAttachedPanelDecoration(context),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.xxl),
                      child: AnimatedSize(
                        duration:
                            kuteMotion(context, KuteMotion.sheetInDuration),
                        curve: KuteMotion.sheetIn,
                        alignment: Alignment.topCenter,
                        child: Container(
                          key: const ValueKey('search-panel'),
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: content,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ));
    }
    if (widget.panel) {
      // The panel: the sheet's own surface, rounded all round, its content
      // the sheet's (the close X on the handle's row, no handle: a panel
      // is not dragged).
      // Its height eases on the sheet spring as its content changes; the
      // top stands still, so it only grows and shrinks downward.
      return scoped(Material(
        type: MaterialType.transparency,
        child: AnimatedSize(
          duration: kuteMotion(context, KuteMotion.sheetInDuration),
          curve: KuteMotion.sheetIn,
          alignment: Alignment.topCenter,
          child: Container(
            key: const ValueKey('search-panel'),
            clipBehavior: Clip.antiAlias,
            decoration: kutePanelDecoration(context),
            padding: EdgeInsets.only(bottom: 16.h),
            child: content,
          ),
        ),
      ));
    }
    return scoped(AppBottomSheetContainer(
      maxHeight: kSearchSheetFraction,
      followKeyboard: true,
      child: content,
    ));
  }
}

/// The scope chip at the end of the composer line while a query is typed:
/// the selected scope's name and a ⌄ ("All ⌄"), 13 w500 on a small
/// surfaceLight pill. Tapped, it opens a short menu of the scopes (All ·
/// Predictions · Investing · Transactions) in the app's own sheet
/// ([_showScopeMenu]); picking one writes [selectedSearchCategoryProvider],
/// which the sheet's `showTx` / `showPredictions` / `showPerpetuals`
/// visibility already reads to narrow the result groups.
class _ScopeChip extends StatelessWidget {
  const _ScopeChip({required this.selected, required this.scopes});

  final SearchCategory selected;

  /// The scopes on offer; a pool-scoped sheet passes its own set.
  final List<(SearchCategory, String)> scopes;

  static const chipKey = ValueKey('search-scope-chip');

  /// The global set, in All's section order: Predictions, Investing,
  /// Transactions. The Hyperliquid leg keeps its `perpetuals` category key
  /// (analytics stay stable) but reads Investing.
  static List<(SearchCategory, String)> standardScopes(BuildContext context) =>
      [
        (SearchCategory.all, context.l10n.searchFilterAll),
        (SearchCategory.predictions, context.l10n.predictions),
        (SearchCategory.perpetuals, context.l10n.trading),
        (SearchCategory.transactions, context.l10n.transactions),
      ];

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final label = scopes.where((s) => s.$1 == selected).firstOrNull?.$2 ??
        scopes.first.$2;
    return Semantics(
      button: true,
      label: label,
      child: KutePressable(
        child: GestureDetector(
          key: chipKey,
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.selectionClick();
            // ignore: discarded_futures
            _showScopeMenu(context, scopes: scopes, selected: selected);
          },
          child: Container(
            height: 28,
            padding: EdgeInsets.only(left: 10.w, right: 6.w),
            decoration: BoxDecoration(
              color: c.surfaceLight,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.2,
                  ),
                ),
                Icon(Icons.expand_more_rounded,
                    size: 16, color: c.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The scope menu: the app's sheet (the unit picker's chrome) with one row
/// per scope, the selected one checked; picking one closes it and narrows
/// the results. The same `search_category_changed` event as the old pills.
Future<void> _showScopeMenu(
  BuildContext context, {
  required List<(SearchCategory, String)> scopes,
  required SearchCategory selected,
}) {
  final container = ProviderScope.containerOf(context, listen: false);
  return showAppBottomSheet<void>(
    context: context,
    builder: (sheetContext) => AppBottomSheetContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppBottomSheetHeader(title: sheetContext.l10n.searchScopeTitle),
          SizedBox(height: 8.h),
          for (final (category, label) in scopes)
            AppBottomSheetListTile(
              title: label,
              isSelected: category == selected,
              onTap: () {
                HapticFeedback.selectionClick();
                Navigator.of(sheetContext).pop();
                if (category != selected) {
                  TrackingService.searchCategoryChanged(category.name);
                }
                container.read(selectedSearchCategoryProvider.notifier).state =
                    category;
              },
            ),
          SizedBox(height: 16.h),
        ],
      ),
    ),
  );
}

/// A Bitcoin/hardware wallet keeps the search history within its account.
class _WalletActivityResults extends ConsumerWidget {
  final String walletId;
  final String query;
  const _WalletActivityResults({required this.walletId, required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = query.trim().toLowerCase();
    final rows = (ref
                .watch(walletTransactionCacheProvider)[walletId]
                ?.allTransactionsSorted ??
            const <BaseTransaction>[])
        .where((tx) => q.isEmpty || transactionSearchableText(tx).contains(q))
        .toList();
    if (rows.isEmpty) {
      return SearchEmptyState(
          text: q.isEmpty
              ? context.l10n.ledgerActivityEmpty
              : context.l10n.searchNoMatchingActivity,
          sad: q.isNotEmpty);
    }
    return ListView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: rows.length,
      itemBuilder: (context, index) =>
          buildUnifiedTransactionItem(rows[index], context, ref),
    );
  }
}

/// Transaction result row. Reuses the canonical activity-feed row builder
/// so the per-type leading icon (Bitcoin / Spark / swap / Outlogic /
/// Polymarket / USDB) matches the rest of the app exactly, and, when the
/// results span more than one wallet, tags each row with the OWNING
/// WALLET's name so it is clear which wallet a tx belongs to.
///
/// The canonical builder doesn't show the wallet, so we render a small
/// wallet-name pill under it. Tapping does NOT pop the search sheet: the
/// detail surface is dispatched directly so it stacks ON TOP of the
/// still-open search, and closing it returns the user to the search.
class _TransactionRow extends ConsumerWidget {
  final TransactionSearchResult result;
  final int? position;

  /// Whether the owning wallet's tag shows: only when the results span
  /// more than one wallet.
  final bool showWallet;
  const _TransactionRow(
      {required this.result, this.position, this.showWallet = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tx = result.transaction;
    final walletName = result.walletName;
    // The canonical builder already renders the row with the correct
    // leading icon, title, subtitle, amount + an internal onTap that
    // opens the detail sheet. We keep the search sheet OPEN and dispatch
    // the detail through the public opener so it mounts ON TOP of search
    // (closing the detail returns here, not the underlying screen).
    return BouncyTouch(
      onTap: () {
        HapticFeedback.lightImpact();
        _trackSearchResultTap(ref, 'transaction', position: position);
        openTransactionDetails(context, ref, tx);
        // The detail keeps this row's context and ref: the attached
        // panel stays under it and goes when it closes.
        _leaveAttachedSearch(keepUnder: true);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AbsorbPointer(
            child: buildUnifiedTransactionItem(tx, context, ref),
          ),
          if (showWallet && walletName.isNotEmpty)
            Padding(
              // Align under the row text (leading icon ≈ 40w + 16w gap),
              // lifted up so it tucks beneath the row, above the divider.
              padding: EdgeInsets.fromLTRB(72.w, 0, 16.w, 10.h),
              child: _WalletTag(name: walletName),
            ),
        ],
      ),
    );
  }
}

/// Small rounded pill showing the wallet a transaction belongs to.
class _WalletTag extends StatelessWidget {
  final String name;
  const _WalletTag({required this.name});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: c.surfaceLight,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.account_balance_wallet_rounded,
            size: 11.sp,
            color: c.textTertiary,
          ),
          SizedBox(width: 5.w),
          Flexible(
            child: Text(
              name,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.1,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// Opens [event]'s page from the sheet, stacked over it (root navigator):
/// in send mode ([SendPickScope]) the page in send mode, whose slip sends
/// the pick (`send_pick_market_picked`); else the ordinary page, on the
/// sheet's Ledger wallet when it is a Ledger search.
void _openPredictionPage(
    BuildContext context, WidgetRef ref, PolymarketEvent event) {
  final send = SendPickScope.maybeOf(context);
  if (send != null) {
    _trackSendPicked(ref, 'polymarket');
    if (SendPickSession.debugOpened(event)) return;
    MarketDetailSheet.show(context,
        event: event, source: kSendPickMarketSource, sendPick: send);
    return;
  }
  MarketDetailSheet.show(context,
      event: event,
      ledgerWalletId: ref.read(searchLedgerWalletIdProvider),
      source: 'search');
  _leaveAttachedSearch();
}

/// Opens [market]'s Investing page from the sheet, in send mode when the
/// sheet is in it (see [_openPredictionPage]).
void _openInvestingPage(BuildContext context, WidgetRef ref, HlMarket market) {
  final send = SendPickScope.maybeOf(context);
  if (send != null) {
    _trackSendPicked(ref, 'hyperliquid');
    if (SendPickSession.debugOpened(market)) return;
    HlMarketDetailSheet.show(context,
        market: market, source: kSendPickMarketSource, sendPick: send);
    return;
  }
  HlMarketDetailSheet.show(context, market: market, source: 'search');
  _leaveAttachedSearch();
}

/// Send mode's tap on a market: the venue and whether it was searched for
/// (never the query, never the market).
void _trackSendPicked(WidgetRef ref, String venue) =>
    TrackingService.track('send_pick_market_picked', params: {
      'venue': venue,
      'searched': ref.read(searchQueryProvider).trim().isNotEmpty,
    });

/// One of the user's own positions that matches the query, in the sheet's
/// row ([SearchPositionRow]): the market's picture and question, the
/// position in one line, its value with the profit or loss under it,
/// following the held outcome's live price. Tapping keeps search's
/// destination: the market's detail sheet.
class _OwnedPositionRow extends ConsumerWidget {
  final OwnedPositionSearchResult result;
  final int? position;
  const _OwnedPositionRow({required this.result, this.position});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = result.position;
    final live = ref.watch(
        livePriceProvider.select((s) => s.live ? s.prices[p.tokenId] : null));
    final price = p.isResolved ? p.currentPrice : live ?? p.currentPrice;
    return LiveTokenScope(
      tokens: [if (!p.isResolved && p.tokenId != null) p.tokenId!],
      child: SearchPositionRow(
        position: p,
        price: price,
        onTap: () {
          _trackSearchResultTap(ref, 'owned_position', position: position);
          _openMarket(context, ref, p);
        },
      ),
    );
  }

  Future<void> _openMarket(
      BuildContext context, WidgetRef ref, PolymarketPosition p) async {
    // Keep the search sheet open — `MarketDetailSheet.show` pushes on the
    // root navigator so it stacks ON TOP of search; closing it returns
    // here rather than dropping to the underlying screen.
    final slug = p.eventSlug;
    PolymarketEvent? event;
    if (slug != null && slug.isNotEmpty) {
      try {
        event = await ref.read(polymarketEventDetailsProvider(slug).future);
      } catch (_) {
        event = null;
      }
    }
    if (!context.mounted) return;
    final ledgerWalletId = ref.read(searchLedgerWalletIdProvider);
    if (event != null) {
      MarketDetailSheet.show(context,
          event: event, ledgerWalletId: ledgerWalletId, source: 'search');
    } else if (ledgerWalletId == null) {
      // No resolvable event — fall back to the predictions tab. A Ledger
      // search never routes to the hot Predictions tab.
      context.go('/polymarket');
    }
    _leaveAttachedSearch();
  }
}

/// A Polymarket market from the remote search, in the sheet's row
/// ([SearchPredictionRow]): the picture, the question, the leading
/// chance, or the outcome the query named and its chance. Search stays open — the market detail stacks on top (root
/// navigator) and closing it returns to the results.
class _GlobalMarketRow extends ConsumerWidget {
  final GlobalMarketSearchResult result;
  final int? position;
  const _GlobalMarketRow({super.key, required this.result, this.position});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final e = result.event;
    return SearchPredictionRow(
      event: e,
      outcome: result.matchedOutcome,
      onTap: () {
        // A Ledger account search opens the market on that wallet's
        // Ledger bet target (MarketDetailSheet forwards ledgerWalletId).
        final ledgerWalletId = ref.read(searchLedgerWalletIdProvider);
        _trackSearchResultTap(ref, 'global_market',
            position: position,
            target: ledgerWalletId != null ? 'ledger' : null);
        // ignore: discarded_futures
        SearchRecentStore.record(SearchRecentEntry(
            kind: SearchRecentKind.prediction,
            id: e.slug,
            label: e.displayTitle,
            image: e.imageUrl));
        _openPredictionPage(context, ref, e);
      },
    );
  }
}

/// The category a query names ("soccer", "nfl", "art"), first in the
/// Predictions group: the topic's glyph (lib/assets/polymarket_tags, as
/// the category sheet draws it), its name over where it lives
/// ("Predictions", "Predictions · Sports") and a chevron. Tapping closes
/// the sheet and opens the Predictions browse on it, exactly as a pick in
/// the category sheet does; reported as a `category` result.
class _CategoryHitRow extends ConsumerWidget {
  final PolyCategoryHit hit;
  final int? position;
  const _CategoryHitRow({super.key, required this.hit, this.position});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final l10n = context.l10n;
    final pill = hit.pill;
    final where = hit.sub == null
        ? l10n.predictions
        : '${l10n.predictions} · ${polyPillLabel(l10n, pill)}';
    return SearchListRow(
      leading: Container(
        width: kSearchRowLogo,
        height: kSearchRowLogo,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: c.surfaceLight,
          borderRadius: BorderRadius.circular(kSearchRowLogo / 4),
          border: Border.all(color: c.borderSubtle, width: 0.5),
        ),
        child: hit.chip != null
            ? polySubIcon(pill, hit.chip!, 20)
            : SvgPicture.asset(
                'lib/assets/polymarket_tags/${pill.key}.svg',
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(c.textPrimary, BlendMode.srcIn),
              ),
      ),
      title: hit.label,
      subtitle: where,
      titleLines: 1,
      trailing:
          Icon(Icons.chevron_right_rounded, color: c.textTertiary, size: 20.sp),
      onTap: () {
        _trackSearchResultTap(ref, 'category', position: position);
        TrackingService.track('category_pill_tapped', params: {
          'section': pill.key,
          if (hit.sub != null) 'subcategory': hit.sub!,
          'source': 'search',
        });
        ref.read(polyBrowseSelectionProvider.notifier).state = hit.selection;
        final router = GoRouter.maybeOf(context);
        Navigator.of(context).maybePop();
        router?.go('/polymarket');
      },
    );
  }
}

/// The Predictions topics under the composer while the Predictions scope
/// is on: All, then the categories as the browse's own pills (Politics,
/// Sports, Crypto … Art, every one whatever the policy refuses), one row that scrolls
/// sideways and keeps the picked one in view ([PolyAutoScrollRow]).
/// Picking one scopes the venue search to that category
/// ([searchPredictionsTopicProvider]) and says so to PostHog as the scope
/// chip does, the category's slug and never the words typed.
class _PredictionTopicsRow extends ConsumerWidget {
  const _PredictionTopicsRow();

  static const rowKey = ValueKey('search-prediction-topics');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final picked = ref.watch(searchPredictionsTopicProvider);
    final topics = [
      for (final p in PolyPill.values)
        if (p.isTopic) p,
    ];
    void pick(PolyPill? topic) {
      if (topic == picked) return;
      HapticFeedback.selectionClick();
      TrackingService.searchCategoryChanged(
          topic?.key ?? SearchCategory.predictions.name,
          source: 'topic');
      ref.read(searchPredictionsTopicProvider.notifier).state = topic;
    }

    final index = picked == null ? 0 : topics.indexOf(picked) + 1;
    return Padding(
      key: rowKey,
      padding: EdgeInsets.only(top: 4.h),
      child: PolyAutoScrollRow(
        height: kutePillRowHeight(),
        padding: kSearchSheetGutter,
        itemCount: topics.length + 1,
        selectedIndex: index,
        itemBuilder: (context, i) {
          if (i == 0) {
            return KutePill(
              label: l10n.polySubAll,
              selected: picked == null,
              onTap: () => pick(null),
            );
          }
          final topic = topics[i - 1];
          return KutePill(
            label: polyPillLabel(l10n, topic),
            selected: topic == picked,
            onTap: () => pick(topic),
          );
        },
      ),
    );
  }
}

/// An Investing market from [globalHyperliquidResultsProvider], in the
/// sheet's row ([SearchInvestingRow]): the logo, the name over its ticker,
/// the price over the day's change. Tapping re-resolves the full
/// [HlMarket] and opens the Investing detail sheet on the root navigator
/// (so it stacks ON TOP of search); if the universe hasn't loaded yet it
/// falls back to the Investing tab.
///
/// A market that trades more than one way carries its other listings
/// ([HlMarketSearchResult.alternatives]): "2 more ways to trade NVDA ›"
/// under the row ([SearchMoreWaysRow]) opens them in place, each a row of
/// its own that opens its own market. A tap on one is the same
/// `search_result_tapped` as the row's, at the row's position.
class _HlMarketRow extends ConsumerStatefulWidget {
  final HlMarketSearchResult result;
  final int? position;
  const _HlMarketRow({super.key, required this.result, this.position});

  @override
  ConsumerState<_HlMarketRow> createState() => _HlMarketRowState();
}

class _HlMarketRowState extends ConsumerState<_HlMarketRow> {
  /// Whether the other listings are open under the row.
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.result;
    final row = SearchInvestingRow(result: r, onTap: () => _open(r));
    if (r.alternatives.isEmpty) return row;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row,
        SearchMoreWaysRow(
          key: ValueKey('hl-more-${r.kind.name}-${r.wireCoin}'),
          count: r.alternatives.length,
          ticker: r.groupTicker ?? r.coin,
          expanded: _expanded,
          onTap: () => setState(() => _expanded = !_expanded),
        ),
        SheetAnimatedSize(
          child: !_expanded
              ? const SizedBox(width: double.infinity)
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: kSearchRowGap.h,
                  children: [
                    for (final alt in r.alternatives)
                      SearchInvestingRow(
                        key: ValueKey('hl-alt-${alt.kind.name}-${alt.wireCoin}'),
                        result: alt,
                        alternative: true,
                        onTap: () => _open(alt),
                      ),
                  ],
                ),
        ),
      ],
    );
  }

  void _open(HlMarketSearchResult result) {
    final position = widget.position;
    // Re-resolve the full descriptor (order-wire ids, book) from the loaded
    // universe. Keep search OPEN — the detail sheet pushes on the root
    // navigator so it stacks on top and closing it returns here.
    // Resolve THIS row's instrument: the wire id pins the exact market, so
    // a row badged Own never opens the leveraged contract behind the same
    // ticker (and vice versa).
    final market = ref.read(hyperliquidExactMarketProvider(
            '${result.kind.name}:${result.wireCoin}')) ??
        result.market;
    final ledgerWalletId = ref.read(searchLedgerWalletIdProvider);
    if (ledgerWalletId != null) {
      // Ledger account search: the Ledger order sheet is the only target
      // (same identity check as the Ledger Investing tab); never the hot
      // slip or the hot Investing tab.
      _trackSearchResultTap(ref, 'hyperliquid_market',
          position: position, target: 'ledger');
      final identity = ref.read(ledgerIdentityProvider(ledgerWalletId));
      if (identity == null || !identity.hasVerifiedEvm) {
        openLedgerInvestingSetup(context, ledgerWalletId);
        return;
      }
      if (market == null) {
        showMessageSnackBar(
            context: context, message: context.l10n.notAvailable, error: true);
        return;
      }
      HlMarketDetailSheet.show(context,
          market: market, ledgerWalletId: ledgerWalletId, source: 'search');
      return;
    }
    _trackSearchResultTap(ref, 'hyperliquid_market', position: position);
    // ignore: discarded_futures
    SearchRecentStore.record(SearchRecentEntry(
        kind: SearchRecentKind.investing,
        id: result.coin,
        label: result.coin,
        image: result.iconUrl));
    if (market != null) {
      _openInvestingPage(context, ref, market);
    } else if (SendPickScope.maybeOf(context) != null) {
      // Send mode never leaves the send for the Trading tab.
      showMessageSnackBar(
          context: context, message: context.l10n.notAvailable, error: true);
    } else {
      // Universe not loaded yet — fall back to the Trading tab.
      context.go('/hyperliquid');
      _leaveAttachedSearch();
    }
  }
}

/// Look up the live WS update for an event by its Gamma slug, then by the
/// stable `game:<gameId>` key, then cricket's `eventMetadata.gameId` (the WS
/// slug isn't guaranteed to match Gamma's event slug — mirrors the
/// Predictions screen's lookup).
SportsMatchUpdate? _liveUpdateFor(
  PolymarketEvent e,
  Map<String, SportsMatchUpdate> sportsLive,
) =>
    sportsUpdateFor(sportsLive,
        slug: e.slug, gameId: e.gameId, metadataGameId: e.metadataGameId);

/// One result group: its rows (each built with its analytics position),
/// the filter its "See all" switches to, and whether its remote leg is
/// still loading (skeleton rows hold its place then).
class _ResultGroup {
  final String key;
  final String label;
  final SearchCategory filter;
  final List<Widget Function(int position)> rows;
  final bool loading;

  /// A row after the group's rows when it is shown whole under its own
  /// scope ("Show more"); null for none.
  final Widget? more;

  const _ResultGroup({
    required this.key,
    required this.label,
    required this.rows,
    required this.filter,
    this.loading = false,
    this.more,
  });
}

/// Three skeleton rows, flat and 14 apart like the rows they stand in
/// for: a group's place while its markets load, and the whole body's
/// while the first local results are read.
class _GroupSkeleton extends StatelessWidget {
  const _GroupSkeleton();

  @override
  Widget build(BuildContext context) {
    return KuteSkeleton(
      child: SearchRowList(
        children: [
          for (var i = 0; i < 3; i++)
            SizedBox(
              height: kSearchRowHeight,
              child: Row(
                children: [
                  const SkeletonCircle(kSearchRowLogo),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      // Unscaled heights: the row is a fixed 56.
                      children: [
                        SkeletonBar(160.w, 14),
                        const SizedBox(height: 6),
                        SkeletonBar(90.w, 12),
                      ],
                    ),
                  ),
                  SkeletonBar(56.w, 14),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// "See all" as a group's last row when it is capped at
/// [kSearchSectionCap]: switches the scope to that group. With a [label]
/// the same row reads otherwise ("Show more": the next venue page).
class _SeeAllRow extends StatelessWidget {
  final VoidCallback onTap;
  final String? label;
  const _SeeAllRow({super.key, required this.onTap, this.label});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final text = label ?? context.l10n.seeAll;
    return Semantics(
      button: true,
      label: text,
      child: KutePressable(
        child: InkWell(
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: Container(
            constraints: const BoxConstraints(minHeight: kSearchRowHeight),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text,
                    style: SearchListRow.titleStyle(context),
                  ),
                ),
                Icon(Icons.chevron_right_rounded,
                    color: c.textTertiary, size: 20.sp),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bumped when [HlIconAvailability.ensure] settles logos, so the search
/// home chooses its "Moving now" markets again.
final _hlLogoRevisionProvider = Provider.autoDispose<int>((ref) {
  final revision = HlIconAvailability.revision;
  void changed() => ref.invalidateSelf();
  revision.addListener(changed);
  ref.onDispose(() => revision.removeListener(changed));
  return revision.value;
});

/// The search home (founder, 31 October 2026; flat): the Connect your own
/// AI card ([_ConnectOwnAiCard]; founder, 2 November 2026), then at most
/// three blocks on the sheet's surface, 28 apart, each a 13 sp w600 title
/// 12 over its rows (search_rows.dart), rising in 20 ms apart
/// (KuteStaggerIn):
///
///   1. "Recent" (the last things opened from search, SearchRecentStore;
///      only when there are any): 56 px rows with the logo or a magnifier,
///      the name, its ✕; "Clear" at the title's end.
///   2. "Moving now": six of the day's largest moves among the loaded
///      liquid Investing markets that have a logo of their own
///      ([searchMoversWithLogos]), a two-column grid of flat rows (the
///      ticker, the move); "See all ›" opens Investing on Trending.
///      While the logos are still unknown, skeleton rows.
///   3. "Trending predictions": three one-line rows from the loaded
///      trending feed, the chance gauge and the chance at the right.
///
/// No Investing block here (it is a results group) and no prompt chips:
/// the composer is the way to Sal. On a context screen it is the
/// surface's own home instead ([KuteBarContext.sheetHome]: over the
/// category sheet, every category of the venue as the grid's tiles), or
/// a market page's preview row and its send cards. Never generic arrow
/// cards: action cards are drawn only with a market's preview.
class _SearchHome extends ConsumerWidget {
  const _SearchHome(
      {required this.category,
      required this.onRecentQuery,
      this.barContext,
      this.sendVenues,
      this.panel = false});

  /// The centred panel (see WIDE in the file header).
  final bool panel;

  final SearchCategory category;

  /// Send mode's venues (see the file header): no Connect your own AI
  /// card, no "See all" out of the send, and only the venues whose browse
  /// is open; null: the ordinary home.
  final ({bool predictions, bool investing})? sendVenues;

  /// A recent query tapped: back into the field, searched again.
  final ValueChanged<String> onRecentQuery;

  /// The bar's context: with action rows, the context screen in place of
  /// the home's blocks.
  final KuteBarContext? barContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final send = sendVenues;
    final showInvesting = (category == SearchCategory.all ||
            category == SearchCategory.perpetuals) &&
        (send?.investing ?? true);
    final showPredictions = (category == SearchCategory.all ||
            category == SearchCategory.predictions) &&
        (send?.predictions ?? true);
    final gutters = EdgeInsets.fromLTRB(
        kSearchSheetGutter.w, 12.h, kSearchSheetGutter.w, 16.h);
    final gap = SizedBox(height: kSearchBlockGap.h);

    final ctx = barContext;
    final sheetHome = ctx?.sheetHome;
    if (sheetHome != null) {
      // The surface's own home under the composer (the category tiles).
      return ListView(
        key: const ValueKey('context-sheet-home'),
        padding: gutters,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        shrinkWrap: panel,
        children: [sheetHome(context)],
      );
    }
    if (ctx is KuteMarketBarContext && ctx.hasRecommendations) {
      // The context screen: the preview row, then the send cards.
      final preview = ctx.preview;
      return ListView(
        padding: gutters,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        shrinkWrap: panel,
        children: [
          KuteStaggerIn(index: 0, child: _ContextPreviewRow(preview: preview)),
          gap,
          KuteStaggerIn(
              index: 1,
              child:
                  _ContextActionCards(actions: ctx.actions, preview: preview)),
        ],
      );
    }

    // Moving now: the biggest moves, liquid markets only, one per
    // underlying (its primary listing, as the results and the Investing
    // lists show it: Nvidia moving on two exchanges is one row), and
    // only those with a logo of their own (founder, 11 November 2026: a
    // market with no logo is a thin one). Logos not known yet are
    // settled in the background; the grid chooses again when they are.
    final universe =
        ref.watch(hyperliquidBrowseUniverseProvider).valueOrNull ?? const [];
    ref.watch(_hlLogoRevisionProvider);
    final movers =
        showInvesting ? searchMoversWithLogos(searchMoverPool(universe)) : null;
    if (movers != null && movers.pending.isNotEmpty) {
      unawaited(HlIconAvailability.ensure(movers.pending));
    }
    final moving = movers?.shown ?? const <HlMarket>[];
    final movingLoading = movers?.loading ?? false;

    // Trending predictions: the trending feed as it is loaded. While it
    // is still on its way (a cold start) the block stands with skeleton
    // rows and the rows land in place: it never vanishes (founder, 31
    // October 2026, the sheet showing Moving now alone).
    final trendingFeed = showPredictions
        ? ref.watch(polyBrowseFeedProvider(
            const PolyFeedQuery(pill: PolyPill.trending)))
        : null;
    final trending =
        trendingFeed?.events.take(3).toList() ?? const <PolymarketEvent>[];
    final trendingLoading =
        trendingFeed != null && trending.isEmpty && trendingFeed.loading;

    // ignore: discarded_futures
    SearchRecentStore.load();

    // The blocks, in order, each with its stagger index; 28 between them.
    Widget block(int index, String header, Widget rows, {Widget? trailing}) =>
        KuteStaggerIn(
          index: index,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              SearchBlockHeader(text: header, trailing: trailing),
              rows,
            ],
          ),
        );

    return ListView(
      padding: gutters,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      shrinkWrap: panel,
      children: [
        // Under the composer, before anything else; the home (and so the
        // card) gives way to the results as soon as there is a query.
        // Never in send mode.
        if (send == null) ...[
          const KuteStaggerIn(index: 0, child: _ConnectOwnAiCard()),
          gap,
        ],
        ValueListenableBuilder<List<SearchRecentEntry>>(
          valueListenable: SearchRecentStore.entries,
          builder: (context, all, _) {
            // Send mode: only what can be sent from here.
            final recent = [
              for (final e in all)
                if (switch (e.kind) {
                  SearchRecentKind.query => true,
                  SearchRecentKind.prediction => showPredictions,
                  SearchRecentKind.investing => showInvesting,
                })
                  e,
            ];
            return recent.isEmpty
              ? const SizedBox.shrink()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    block(
                      0,
                      l10n.searchHomeRecent,
                      SearchRowList(
                        key: const ValueKey('search-home-recent'),
                        children: [
                          for (final e in recent)
                            _RecentRow(
                                entry: e,
                                onQuery: onRecentQuery,
                                universe: universe),
                        ],
                      ),
                      trailing: SearchBlockAction(
                        label: l10n.searchHomeClear,
                        onTap: () {
                          // ignore: discarded_futures
                          SearchRecentStore.clear();
                        },
                      ),
                    ),
                    if (moving.isNotEmpty ||
                        movingLoading ||
                        trending.isNotEmpty ||
                        trendingLoading)
                      gap,
                  ],
                );
          },
        ),
        if (moving.isNotEmpty || movingLoading) ...[
          block(
            1,
            l10n.searchHomeMovingNow,
            // Logos still on their way on a cold start: the skeleton,
            // as Trending predictions loads, never letter tiles.
            movingLoading
                ? SkeletonRowList(
                    key: const ValueKey('search-home-moving-loading'),
                    count: (SearchMoverGrid.count + 1) ~/ 2,
                    padding: EdgeInsets.zero,
                  )
                : SearchMoverGrid(
                    key: const ValueKey('search-home-moving'),
                    // The panel on EXPANDED: one row of three across.
                    // (The attached panel in a narrow window: two.)
                    columns: panel &&
                            KuteLayout.isExpanded(context) &&
                            (_AttachedSearchFrame.maybeOf(context)
                                    ?.twoColumns ??
                                true)
                        ? 3
                        : 2,
                    markets: moving,
                    onTap: (m) => _openInvestingPage(context, ref, m),
                  ),
            // Send mode stays in the send: no way out to Investing.
            trailing: send != null
                ? null
                : SearchBlockAction(
                    label: l10n.seeAll,
                    chevron: true,
                    onTap: () => _openInvestingTrending(context, ref),
                  ),
          ),
          if (trending.isNotEmpty || trendingLoading) gap,
        ],
        if (trendingLoading)
          block(
            2,
            l10n.searchHomeTrendingPredictions,
            SkeletonRowList(
              key: const ValueKey('search-home-trending-loading'),
              count: 3,
              padding: EdgeInsets.zero,
            ),
          )
        else if (trending.isNotEmpty)
          block(
            2,
            l10n.searchHomeTrendingPredictions,
            SearchRowList(
              key: const ValueKey('search-home-trending'),
              children: [
                for (final e in trending)
                  SearchPredictionRow(
                    event: e,
                    titleLines: 1,
                    onTap: () => _openPredictionPage(context, ref, e),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  /// "See all ›" on Moving now: the sheet closes and Investing opens on
  /// its Trending category.
  void _openInvestingTrending(BuildContext context, WidgetRef ref) {
    ref
        .read(hlBrowseSelectionProvider.notifier)
        // Named with its subcategory, so the way in keeps it (Investing
        // otherwise opens on its Watchlist: enterInvestingOnDefault).
        .update((s) =>
            s.copyWith(tab: HlBrowseTab.trending, sub: HlBrowseSub.all));
    final router = GoRouter.maybeOf(context);
    Navigator.of(context).maybePop();
    router?.go('/hyperliquid');
  }
}

/// The marks on the Connect your own AI card, in order: Claude, ChatGPT,
/// Grok (the official marks, from Simple Icons and Lobe Icons; lib/assets/ai).
const List<String> kConnectOwnAiLogos = [
  'lib/assets/ai/claude.svg',
  'lib/assets/ai/chatgpt.svg',
  'lib/assets/ai/grok.svg',
];

/// CONNECT YOUR OWN AI (founder, 2 November 2026: "the option to connect
/// the wallet with your own local AI ... shown as a bigger card ... on the
/// search sheet", then "must be smaller"): one short full-width band on the
/// big cards' soft card ([KuteActionCard.surfaceOf]), a smaller radius
/// (16), 12 padding: "Connect your own AI" (15, w600)
/// with the Claude, ChatGPT and Grok marks in overlapping white discs of
/// [_disc] at its end, and "Let Claude, ChatGPT or Grok manage your
/// wallet" (13, textSecondary) across the band's whole width under them,
/// one line in English (two at most). Not live yet: a tap opens the
/// shared Unavailable sheet (the Dollars row's old Manage with AI did the
/// same) and counts as a search tap (`connect_own_ai`).
class _ConnectOwnAiCard extends ConsumerWidget {
  const _ConnectOwnAiCard();

  static const double _disc = 28;

  /// How far each disc steps right of the one before it.
  static const double _step = 20;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final l10n = context.l10n;
    final count = kConnectOwnAiLogos.length;
    final logos = SizedBox(
      key: const ValueKey('search-home-connect-ai-logos'),
      width: _disc + _step * (count - 1),
      height: _disc,
      child: Stack(
        children: [
          for (var i = 0; i < count; i++)
            Positioned(
              left: _step * i,
              top: 0,
              child: Container(
                width: _disc,
                height: _disc,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  // White in both modes: the marks keep their own ink.
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.border, width: 1),
                ),
                child: SvgPicture.asset(kConnectOwnAiLogos[i],
                    width: 16, height: 16),
              ),
            ),
        ],
      ),
    );
    final band = Container(
      padding: const EdgeInsets.all(12),
      decoration: KuteActionCard.surfaceOf(context)
          .copyWith(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.connectOwnAiTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      KuteActionCard.titleStyle(c).copyWith(fontSize: 15.sp),
                ),
              ),
              const SizedBox(width: 12),
              logos,
            ],
          ),
          const SizedBox(height: 2),
          Text(
            l10n.connectOwnAiSubtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: KuteActionCard.subtitleStyle(c),
          ),
        ],
      ),
    );
    return Semantics(
      key: const ValueKey('search-home-connect-ai'),
      button: true,
      label: '${l10n.connectOwnAiTitle}, ${l10n.connectOwnAiSubtitle}',
      excludeSemantics: true,
      child: KutePressable(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            _trackSearchResultTap(ref, 'connect_own_ai');
            unawaited(showCapabilityUnavailableSheet(
              context,
              message: l10n.capabilityUnavailable,
              surface: 'connect_own_ai',
            ));
          },
          child: band,
        ),
      ),
    );
  }
}

/// A Recent row: the logo (a coin's, an event's, a magnifier for a query)
/// at 36, the name, and its ✕. Tapped: the market, the event (read by its
/// slug), or the query back in the field.
class _RecentRow extends ConsumerWidget {
  const _RecentRow(
      {required this.entry, required this.onQuery, required this.universe});

  final SearchRecentEntry entry;
  final ValueChanged<String> onQuery;
  final List<HlMarket> universe;

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    switch (entry.kind) {
      case SearchRecentKind.query:
        onQuery(entry.id);
      case SearchRecentKind.investing:
        final market = universe.where((m) => m.coin == entry.id).firstOrNull;
        if (market != null) _openInvestingPage(context, ref, market);
      case SearchRecentKind.prediction:
        PolymarketEvent? event;
        try {
          event =
              await ref.read(polymarketEventDetailsProvider(entry.id).future);
        } catch (_) {
          event = null;
        }
        if (event != null && context.mounted) {
          _openPredictionPage(context, ref, event);
        }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final image = entry.image;
    final Widget? logo = switch (entry.kind) {
      SearchRecentKind.query =>
        Icon(Icons.search_rounded, size: 22, color: c.textTertiary),
      SearchRecentKind.investing => hlLogoOrNull(
          () =>
              HlCoinIcon(coin: entry.id, iconUrl: image, size: kSearchRowLogo),
          coin: entry.id,
          iconUrl: image),
      SearchRecentKind.prediction => searchEventLogo(context, image),
    };
    return SearchListRow(
      leading: logo,
      title: entry.label,
      titleLines: 1,
      semanticLabel: entry.label,
      // A 40 target inside the row's 56, not Material's 48 with its own
      // padding, which would stretch the row.
      trailing: IconButton(
        tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
        iconSize: 20,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(width: 40, height: 40),
        style: IconButton.styleFrom(
            tapTargetSize: MaterialTapTargetSize.shrinkWrap),
        icon: Icon(Icons.close_rounded, color: c.textTertiary),
        onPressed: () {
          HapticFeedback.selectionClick();
          // ignore: discarded_futures
          SearchRecentStore.remove(entry);
        },
      ),
      onTap: () => _open(context, ref),
    );
  }
}

/// The share of the context preview's text area the pick or figure may
/// take at the row's end; the title keeps the rest (at least 60%).
const double kContextPreviewPickShare = 0.4;

/// The market's picture, drawn exactly as its page header draws it: an
/// Investing market's logo through HlCoinIcon (the wire coin a
/// builder-dex market trades under, its category and logo URL, the same
/// fallbacks), a prediction's event image.
///
/// Web: null when there is nothing to draw (no shipped logo, a prediction's
/// picture); the name closes up.
Widget? contextPreviewLogo(BuildContext context, KuteBarPreview preview,
    {double size = kSearchRowLogo}) {
  final coin = preview.coin;
  if (coin != null && coin.isNotEmpty) {
    if (!hlLogoShown(coin, preview.wireCoin ?? coin, preview.coinIconUrl,
        preview.coinCategory)) {
      return null;
    }
    return HlCoinIcon(
      coin: coin,
      wireCoin: preview.wireCoin ?? coin,
      category: preview.coinCategory,
      iconUrl: preview.coinIconUrl,
      size: size,
    );
  }
  return searchEventLogo(context, preview.imageUrl, size: size);
}

/// The context screen's preview row, flat: the market's picture (36), its
/// name on up to two lines (an Investing market's ticker under its display
/// name) and the pick or the price. The title and the pick share the row:
/// the pick right-aligned in at most [kContextPreviewPickShare] of the text
/// area, the title in the rest with an ellipsis. A pick that does not fit
/// that share on one line ("Spread: Steelers -3.5" on "Browns vs.
/// Steelers") moves under the title in textSecondary, whole, at the full
/// width, rather than being cut to one word.
class _ContextPreviewRow extends StatelessWidget {
  const _ContextPreviewRow({required this.preview});

  final KuteBarPreview preview;

  /// Whether [line] fits [maxWidth] on one line in the figure style, at
  /// the real text scale.
  static bool _pickFits(BuildContext context, String line, double maxWidth) {
    final painter = TextPainter(
      text: TextSpan(
        text: line,
        style: DefaultTextStyle.of(context)
            .style
            .merge(SearchListRow.figureStyle(context)),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final fits = painter.width <= maxWidth;
    painter.dispose();
    return fits;
  }

  @override
  Widget build(BuildContext context) {
    final line = preview.line;
    final subtitle = preview.subtitle;
    final hasLine = line != null && line.isNotEmpty;
    Widget title({required bool withSubtitle}) => Text(
          preview.title,
          key: const ValueKey('context-preview-title'),
          maxLines: withSubtitle ? 1 : 2,
          overflow: TextOverflow.ellipsis,
          style: SearchListRow.titleStyle(context),
        );
    final subtitleText = subtitle == null
        ? null
        : Text(
            subtitle,
            key: const ValueKey('context-preview-subtitle'),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: SearchListRow.subtitleStyle(context),
          );
    return Container(
      key: const ValueKey('context-preview-card'),
      constraints: const BoxConstraints(minHeight: kSearchRowHeight),
      child: Row(
        children: [
          if (contextPreviewLogo(context, preview) case final logo?) ...[
            logo,
            SizedBox(width: 12.w),
          ],
          Expanded(
            child: LayoutBuilder(builder: (context, constraints) {
              final pickMax = constraints.maxWidth * kContextPreviewPickShare;
              final beside = hasLine && _pickFits(context, line, pickMax);
              if (beside) {
                return Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          title(withSubtitle: subtitleText != null),
                          if (subtitleText != null) subtitleText,
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    ConstrainedBox(
                      key: const ValueKey('context-preview-figure'),
                      constraints: BoxConstraints(maxWidth: pickMax),
                      child: Text(
                        line,
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: SearchListRow.figureStyle(context),
                      ),
                    ),
                  ],
                );
              }
              // The title over the pick, each at the full width.
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title(withSubtitle: subtitleText != null),
                  if (subtitleText != null) subtitleText,
                  if (hasLine)
                    Text(
                      line,
                      key: const ValueKey('context-preview-figure'),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: SearchListRow.subtitleStyle(context),
                    ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

/// THE CONTEXT SCREEN'S SEND ACTIONS AS CARDS (founder, 1 November 2026):
/// the shared big-square cards (kute_action_cards.dart): two actions side
/// by side as two equal cards, 12 apart; one action, one full-width card;
/// three (an open position's brag row) three across where they fit, else
/// two over one.
class _ContextActionCards extends StatelessWidget {
  const _ContextActionCards({required this.actions, required this.preview});

  final List<KuteBarAction> actions;
  final KuteBarPreview preview;

  @override
  Widget build(BuildContext context) => KuteActionCardGrid(
        key: const ValueKey('context-actions-card'),
        cards: [
          for (final a in actions) _contextActionCard(context, a, preview),
        ],
      );
}

/// The height of a send card's visual box: Sal's `share` face at 56.
const double kContextCardVisualSlot = 56;

/// One send card: a large visual at the top (the market's logo at 40 with
/// a small share badge for the market's link; Sal's `share` face at 56 for
/// a card that sends a pick), the title (16, w600), two lines under it
/// (13, textSecondary) and, at the foot, what is sent (13, w600,
/// textPrimary): the market's name for the link, the pick ("Gen.G · 47%")
/// for the pick. The press spring; a tap closes the sheet, then runs the
/// action. Always the market's own artwork or Sal: never a generic arrow
/// in a tinted circle.
///
/// CLOSE FIRST, THEN ACT (founder, 4 November 2026: "Card on search share
/// not working. I click and nothing happens"). The card used to run the
/// action and then `maybePop` the sheet. `maybePop` is asynchronous: the
/// market rows open their sheet one microtask later (kute_share_actions
/// .dart), that sheet landed on top before the pop resolved, and the pop
/// gave up ("something happened to our history"): the Sal sheet stayed
/// open under the new sheet, and closing that one landed back on it. The
/// sheet is now popped synchronously and the action runs after.
KuteActionCard _contextActionCard(
    BuildContext context, KuteBarAction a, KuteBarPreview p) {
  final c = context.colors;
  final isLight = Theme.of(context).brightness == Brightness.light;
  final clip = a is KuteMarketBarAction ? a.salClip : null;
  final icon = a is KuteMarketBarAction
      ? (a.icon ?? Icons.arrow_forward_rounded)
      : Icons.arrow_forward_rounded;
  final Widget visual;
  if (clip != null) {
    visual = SalSprite(
      clip: clip,
      size: 56,
      fallback: SalSprite(
          clip: 'happy',
          size: 56,
          fallback: KuteDogGlance(size: 48, color: c.accent)),
    );
  } else {
    // The market's logo with a small share badge on its corner.
    visual = SizedBox(
      width: 52,
      height: 56,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
              left: 0,
              top: 8,
              child: contextPreviewLogo(context, p, size: 40) ??
                  const SizedBox.shrink()),
          Positioned(
            left: 26,
            top: 34,
            child: Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: c.textPrimary,
                shape: BoxShape.circle,
                border: Border.all(
                    color: isLight ? Colors.white : c.surface, width: 2),
              ),
              child: Icon(icon,
                  size: 12, color: isLight ? Colors.white : c.background),
            ),
          ),
        ],
      ),
    );
  }
  // What is sent: the pick on a card that sends it, else the market.
  final sent = clip != null ? p.line : p.title;
  return KuteActionCard(
    key: ValueKey('context-action-card-${a.label}'),
    visual: visual,
    visualSlot: kContextCardVisualSlot,
    title: a.label,
    subtitle: a.sublabel,
    footer: sent,
    footerKey: ValueKey('context-action-sent-${a.label}'),
    onTap: () {
      final navigator = Navigator.of(context);
      if (navigator.canPop()) navigator.pop();
      a.onTap(context);
    },
  );
}
