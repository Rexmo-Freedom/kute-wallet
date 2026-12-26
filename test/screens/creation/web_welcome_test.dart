import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/kute_wide_frames.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/creation/passkey_found_offer.dart';
import 'package:kute/screens/creation/set_pin.dart';
import 'package:kute/screens/creation/start.dart';
import 'package:kute/screens/shared/kute_page_route.dart';
import 'package:kute/screens/shared/kute_wordmark.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/services/tracking_service.dart';

import '../../helpers/kute_bar_test_support.dart';
import '../../render/desk_full_support.dart';

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    TrackingService.setDisabled(true);
    KuteLayout.debugWeb = true;
  });
  tearDown(() => KuteLayout.debugWeb = false);

  for (final (size, dark) in const [
    (Size(390, 844), false),
    (Size(1440, 900), true),
    (Size(844, 390), true),
  ]) {
    testWidgets('web welcome at $size goes straight to PIN in the chosen mode',
        (tester) async {
      await deskFullAssets(tester, clips: SalIdleScene.welcome.clips);
      final router = GoRouter(initialLocation: '/start', routes: [
        GoRoute(
          path: '/start',
          name: 'start',
          builder: (_, __) => const KutePageFrame(
            mode: KuteWideMode.column,
            child: Start(passkeyCheck: PasskeyStartCheck(enabled: false)),
          ),
        ),
        GoRoute(
          path: '/set_pin',
          builder: (_, __) => const Scaffold(body: Text('PIN')),
        ),
      ]);
      addTearDown(router.dispose);
      final never = Completer<Settings>();
      await pumpDeskRouter(tester,
          size: size,
          dark: dark,
          router: router,
          overrides: [
            initialSettingsProvider.overrideWith((ref) => never.future),
          ],
          frames: 1);

      expect(tester.takeException(), isNull);
      expect(find.byType(KuteWordmark), findsOneWidget);
      final sal = find.byType(SalIdleDirector);
      expect(tester.widget<SalIdleDirector>(sal).scene, SalIdleScene.welcome);
      expect(kuteBarPrimary, findsNothing);
      final create = find.text('Create wallet');
      final login = find.text('Log in');
      for (final item in [sal, create, login]) {
        expect(tester.getCenter(item).dx, closeTo(size.width / 2, 1));
      }
      expect(tester.getBottomLeft(create).dy,
          lessThan(tester.getTopLeft(login).dy));
      expect(tester.getBottomLeft(login).dy, lessThan(size.height));
      await deskFullShoot(tester, 'web_welcome_${size.width.toInt()}');

      final state =
          ProviderScope.containerOf(tester.element(find.byType(Start)));
      await tester.tap(login);
      await deskFullFrames(tester);
      expect(find.text('PIN'), findsOneWidget);
      expect(state.read(recoveryModeProvider), isTrue);
      router.pop();
      await deskFullFrames(tester);
      await tester.tap(create);
      await deskFullFrames(tester);
      expect(find.text('PIN'), findsOneWidget);
      expect(state.read(recoveryModeProvider), isFalse);
      await deskFullEnd(tester);
    });
  }
}
