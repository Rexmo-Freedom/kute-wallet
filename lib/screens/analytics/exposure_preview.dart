import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart';
import 'package:kute/screens/hyperliquid/components/order_slip_sheet.dart';
import 'package:kute/screens/hyperliquid/market_detail_sheet.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/screens/shared/kute_motion.dart';
import 'package:kute/services/exposure_example.dart';
import 'package:kute/theme/app_theme.dart';

// An example names an instrument, never an exchange id or a position. Only
// use the exact perpetual. A spot pair or another DEX can have the same name.
const _perpetuals = {
  'NATGAS': 'xyz:NATGAS',
  'CL': 'xyz:CL',
  'BTC': 'BTC',
  'ETH': 'ETH',
};

final _exampleMarket =
    FutureProvider.autoDispose.family<HlMarket?, String>((ref, wire) async {
  final markets = await ref
      .watch(hyperliquidPerpMarketsProvider.future)
      .timeout(const Duration(seconds: 15));
  final matches = markets.where((m) => !m.isSpot && m.wireCoin == wire);
  return matches.length == 1 ? matches.single : null;
}, dependencies: [hyperliquidPerpMarketsProvider]);

/// The market is a backdrop only. The carried values belong exclusively to
/// the example modal, never to the market's live order flow.
class ExposurePreview extends ConsumerStatefulWidget {
  const ExposurePreview({
    required this.example,
    required this.onClose,
    super.key,
  });

  final ExposureExample example;
  final VoidCallback onClose;

  @override
  ConsumerState<ExposurePreview> createState() => _ExposurePreviewState();
}

class _ExposurePreviewState extends ConsumerState<ExposurePreview> {
  HlMarket? _opened;
  bool _closed = false;

  Future<void> _open(HlMarket market) async {
    if (!mounted ||
        _opened != null ||
        ModalRoute.of(context)?.isCurrent != true ||
        !ref.read(sessionUnlockedProvider)) {
      return;
    }
    setState(() => _opened = market);
    await HlOrderSlipSheet.showExample(context,
        market: market, example: widget.example);
    if (!mounted) return;
    // A replacement deep link or a lock must not be navigated away from.
    setState(() => _closed = true);
  }

  @override
  Widget build(BuildContext context) {
    final unlocked = ref.watch(sessionUnlockedProvider);
    final visible = ModalRoute.isCurrentOf(context) == true;
    if (!unlocked) return ColoredBox(color: context.colors.background);
    final wire = _perpetuals[widget.example.asset];
    final opened = _opened;
    if (_closed && visible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            ModalRoute.of(context)?.isCurrent == true &&
            ref.read(sessionUnlockedProvider)) {
          widget.onClose();
        }
      });
    }
    final result = opened != null || wire == null
        ? AsyncValue<HlMarket?>.data(opened)
        : ref.watch(_exampleMarket(wire));
    final market = result.valueOrNull;
    if (market != null) {
      if (opened == null && visible) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _open(market));
      }
      return ExcludeFocus(
        child: IgnorePointer(
          child: KuteStillWhenCovered(
            child:
                HlMarketDetailSheet(market: market, source: 'exposure_example'),
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Stack(children: [
          Center(
            child: result.isLoading
                ? const CircularProgressIndicator.adaptive()
                : Column(mainAxisSize: MainAxisSize.min, children: [
                    Text(context.l10n.salMarketUnavailable,
                        style: TextStyle(color: context.colors.textPrimary)),
                    if (wire != null)
                      TextButton(
                        onPressed: () {
                          ref.invalidate(hyperliquidPerpMarketsProvider);
                          ref.invalidate(_exampleMarket(wire));
                        },
                        child: Text(context.l10n.retry),
                      ),
                  ]),
          ),
          PositionedDirectional(
            top: 16,
            end: 16,
            child: KuteCloseButton(onPressed: widget.onClose),
          ),
        ]),
      ),
    );
  }
}
