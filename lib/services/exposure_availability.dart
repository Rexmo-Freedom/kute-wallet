import 'package:kute/l10n/generated/app_localizations.dart';
import 'package:kute/models/hyperliquid_market.dart';
import 'package:kute/providers/hyperliquid_markets_provider.dart'
    show hlOpenCapabilities;
import 'package:kute/services/runtime_capabilities_service.dart';

/// Can this market and multiplier be shown as available under Kute's
/// current policy? The slip separately checks the venue and account.
class ExposureAvailability {
  const ExposureAvailability._({
    this.checking = false,
    CapabilityDecision? refusal,
    LeverageCapExceededException? limit,
  })  : _refusal = refusal,
        _limit = limit;

  final CapabilityDecision? _refusal;
  final LeverageCapExceededException? _limit;
  final bool checking;
  bool get allowed => !checking && _refusal == null && _limit == null;

  String? message(AppLocalizations l) {
    if (checking) return l.capabilityPolicyUnavailable;
    return _refusal?.messageIn(l) ?? _limit?.messageIn(l);
  }

  /// Never lower a requested multiplier. A plain 1× example does not need
  /// Advanced. An old or public-only allow cannot verify wallet eligibility.
  factory ExposureAvailability.resolve({
    required RuntimeCapabilitiesService policy,
    required HlMarket market,
    required int leverage,
  }) {
    var unverified = false;
    for (final id in [
      ...hlOpenCapabilities(market),
      if (leverage > 1 && !market.isSpot) kHlLeverageCapability,
    ]) {
      final decision = policy.decision(id);
      if (decision.comingSoon ||
          (!decision.allowed && decision.reason != 'policy_unavailable')) {
        if (id == kHlLeverageCapability &&
            !decision.comingSoon &&
            decision.reason == 'disabled' &&
            decision.serverMessage.trim().isEmpty) {
          return const ExposureAvailability._(
              limit: LeverageCapExceededException(1));
        }
        return ExposureAvailability._(refusal: decision);
      }
      if (!decision.allowed || decision.reason != kHlTrustedAllowReason) {
        unverified = true;
      }
    }
    if (unverified || policy.snapshot == null) {
      return const ExposureAvailability._(checking: true);
    }

    final limits = policy.hlLeverageLimitsFor(market);
    if (!limits.allows(leverage, isCross: false)) {
      return ExposureAvailability._(
        limit: LeverageCapExceededException(limits.maxLeverage,
            marketMaximum: !market.isSpot && policy.hlLeverageUnlocked),
      );
    }
    return const ExposureAvailability._();
  }
}
