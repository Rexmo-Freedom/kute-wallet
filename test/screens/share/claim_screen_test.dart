// The Claim screen's states against the fake backend: ready (the hero
// card in its recipient version, the market line), claimed ("On its way", Open the market), already claimed,
// not found, and a wallet that is not ready yet. Its one button is the
// floating Sal bar (kute_bar_test_support.dart).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/models/share_link_model.dart';
import 'package:kute/screens/share/claim_screen.dart';
import 'package:kute/services/share_links_store.dart';

import '../../helpers/kute_bar_test_support.dart';
import 'share_test_harness.dart';

ShareLink _link({
  String id = 'lnk_1',
  ShareLinkKind kind = ShareLinkKind.dollars,
  int amountMinor = 1250,
  String? sender = 'Ana',
  String? market,
  String? venue,
  String? outcome,
  int? outcomeIndex,
  String? side,
  ShareLinkStatus status = ShareLinkStatus.open,
}) =>
    ShareLink(
      id: id,
      kind: kind,
      amountMinor: amountMinor,
      senderLabel: sender,
      marketSlug: market,
      venue: venue,
      outcome: outcome,
      outcomeIndex: outcomeIndex,
      side: side,
      status: status,
      rawStatus: status.name,
      expiresAt: DateTime.now().add(const Duration(days: 7)),
    );

void main() {
  late ShareTestEnv env;

  setUp(() {
    env = setUpShareTest();
    ClaimScreen.debugDestination = (_) async => 'spark1recipient';
  });

  tearDown(() {
    tearDownShareTest();
    ClaimScreen.debugDestination = null;
  });

  testWidgets('ready: who sent what, the market line, one Claim button',
      (tester) async {
    env.fake.seed(_link(market: 'will-it-rain-in-lisbon'));
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));

    // The hero: the sender's card for the recipient, greeted by the name
    // the sender typed.
    expect(find.byKey(const ValueKey('claim-hero-card')), findsOneWidget);
    expect(find.byKey(const ValueKey('share-card-send_dollars')),
        findsOneWidget);
    expect(find.text('ANA, A FRIEND SENT YOU'), findsOneWidget);
    expect(find.text('\$12.50'), findsOneWidget);
    expect(find.text("It's yours. Tap claim."), findsOneWidget);
    // Restrained: no chip, no code on the recipient's card; Sal at the
    // top right with his briefcase.
    expect(find.byKey(const ValueKey('share-card-chip')), findsNothing);
    expect(find.byKey(const ValueKey('share-card-code')), findsNothing);
    expect(find.byKey(const ValueKey('share-card-sal')), findsOneWidget);
    expect(find.text('for a prediction on will it rain in lisbon'), findsOneWidget);
    expect(kuteBarPrimaryWithText('Claim'), findsOneWidget);
    expect(env.fake.callNames, ['read']);
  });

  testWidgets('no name reads as A friend; bitcoin is the orange card',
      (tester) async {
    env.fake.seed(
        _link(kind: ShareLinkKind.bitcoin, amountMinor: 5000, sender: null));
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));

    expect(find.byKey(const ValueKey('share-card-send_bitcoin')),
        findsOneWidget);
    expect(find.text('A FRIEND SENT YOU'), findsOneWidget);
    // The bitcoin amount: big, or under its value.
    expect(find.textContaining(RegExp(r'₿\s?\d')), findsOneWidget);
  });

  testWidgets('claim posts the wallet destination and says it is on its way',
      (tester) async {
    env.fake.seed(_link(market: 'will-it-rain'));
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));

    await tester.tap(kuteBarPrimaryWithText('Claim'));
    await settle(tester);

    expect(env.fake.claimDestinations['lnk_1'], 'spark1recipient');
    expect(find.text('On its way'), findsOneWidget);
    expect(find.text('It arrives when Ana opens Kute.'), findsOneWidget);
    expect(kuteBarPrimaryWithText('Open the market'), findsOneWidget);
    expect(kuteBarPrimaryWithText('Claim'), findsNothing);
    expect(env.paramsOf('share_link_claimed').single, {
      'kind': 'dollars',
      'asset': 'USDB',
      'amount': 12.5,
      // The pair reference of the link id (the sender's events match).
      'share_ref': TrackingService.orderRef('lnk_1'),
    });
    // Nothing identifying went out.
    for (final e in env.events) {
      expect(e.$2?.values.map((v) => '$v'),
          isNot(anyElement(contains('spark1recipient'))));
      expect(
          e.$2?.values.map((v) => '$v'), isNot(anyElement(contains('lnk_1'))));
    }
  });

  testWidgets(
      'a prediction pick: the headline, the preview card, then Waiting '
      'until the link reads paid, then Place the prediction',
      (tester) async {
    env.fake.seed(_link(
        market: 'gemini-carbon',
        venue: 'polymarket',
        outcome: 'Yes',
        outcomeIndex: 0,
        side: 'buy'));
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));

    // The hero: the pick's card, a gift (founder, 7 November 2026). The
    // amount big, the side under it, the slug's words until the event is
    // read.
    expect(find.byKey(const ValueKey('share-card-send_prediction')),
        findsOneWidget);
    expect(find.text('ANA, A FRIEND SENT YOU'), findsOneWidget);
    expect(find.text('gemini carbon'), findsOneWidget);
    expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('share-card-number')))
            .data,
        '\$12.50');
    expect(find.text('Yes'), findsOneWidget);
    expect(find.text('for a prediction on gemini carbon'), findsNothing);

    await tester.tap(kuteBarPrimaryWithText('Claim'));
    await settle(tester);
    expect(find.text('On its way'), findsOneWidget);
    // After the claim, the pick's preview card.
    expect(find.byKey(const ValueKey('claim-pick-card')), findsOneWidget);
    expect(find.text('Yes · \$12.50'), findsOneWidget);
    expect(find.text('Waiting for Ana to send it'), findsWidgets);
    // The bar is the pick's button, Waiting until the money lands.
    final place = kuteBarPrimary;
    expect(place, findsOneWidget);
    expect(find.text('Place the prediction'), findsNothing);
    expect(kuteBarPrimaryWithText('Open the market'), findsNothing);

    // The sender's app pays: the next read says paid.
    env.fake.seed(_link(
        market: 'gemini-carbon',
        venue: 'polymarket',
        outcome: 'Yes',
        outcomeIndex: 0,
        side: 'buy',
        status: ShareLinkStatus.paid));
    await tester.pump(ClaimScreen.paidPollInterval);
    await settle(tester);
    expect(find.text('\$12.50 is in your Dollars'), findsOneWidget);
    expect(find.text('Place the prediction'), findsOneWidget);
    expect(find.text('Waiting for Ana to send it'), findsNothing);
    expect(env.fake.callNames, containsAllInOrder(['read', 'claim', 'read']));
    // Nothing was placed: no slip opened without a tap.
    expect(find.byKey(const ValueKey('claim-done')), findsOneWidget);
  });

  testWidgets('an investment pick reads as an investment', (tester) async {
    env.fake.seed(_link(
        market: 'BTC', venue: 'hyperliquid', outcome: 'Long', side: 'long'));
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));
    expect(find.byKey(const ValueKey('share-card-send_investment')),
        findsOneWidget);
    expect(find.text('ANA, A FRIEND SENT YOU'), findsOneWidget);
    expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('share-card-number')))
            .data,
        '\$12.50');
    expect(find.text('Long Bitcoin'), findsOneWidget);
    expect(find.text('Bitcoin'), findsOneWidget);
    expect(find.text('BTC'), findsOneWidget);
  });

  testWidgets('without a market the claimed state offers Done', (tester) async {
    env.fake.seed(_link());
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));
    await tester.tap(kuteBarPrimaryWithText('Claim'));
    await settle(tester);
    expect(kuteBarPrimaryWithText('Done'), findsOneWidget);
    expect(kuteBarPrimaryWithText('Open the market'), findsNothing);
  });

  testWidgets('already claimed: the message, no Claim button', (tester) async {
    env.fake.seed(_link(status: ShareLinkStatus.claimed));
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));
    expect(find.text('This link was already claimed.'), findsOneWidget);
    expect(kuteBarPrimaryWithText('Claim'), findsNothing);
    expect(kuteBarPrimaryWithText('Done'), findsOneWidget);
  });

  testWidgets('unknown link: not available', (tester) async {
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'nope'));
    expect(find.text('This link is not available.'), findsOneWidget);
  });

  testWidgets('a claim the backend refuses as taken reads as already claimed',
      (tester) async {
    env.fake.seed(_link());
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));
    // Someone else claimed it between the read and the tap.
    env.fake.seed(_link(status: ShareLinkStatus.claimed));
    await tester.tap(kuteBarPrimaryWithText('Claim'));
    await settle(tester);
    expect(find.text('This link was already claimed.'), findsOneWidget);
    expect(env.paramsOf('share_link_claimed'), isEmpty);
  });

  testWidgets('wallet not ready: stays claimable with a note', (tester) async {
    ClaimScreen.debugDestination = (_) async => throw StateError('no wallet');
    env.fake.seed(_link());
    await pumpShareWidget(tester, env, const ClaimScreen(id: 'lnk_1'));
    await tester.tap(kuteBarPrimaryWithText('Claim'));
    await settle(tester);
    expect(find.byKey(const ValueKey('claim-error')), findsOneWidget);
    expect(kuteBarPrimaryWithText('Claim'), findsOneWidget);
    expect(env.fake.callNames, ['read']);
    expect(ShareLinksStore.parkedClaimId, isNull);
  });
}
