// lib/services/share_target.dart
//
// A SHARED MARKET LINK (founder, 27 November 2026: "when a user shares
// something, take him directly to app.kutewallet.com ... and open that
// directly"). Market, position, result and receipt shares carry a link to
// the web app's hash route for the market they are about:
//
//     https://app.kutemoney.com/#/s/p/<polymarket event slug>?o=<outcome>&r=<CODE>
//     https://app.kutemoney.com/#/s/i/<hyperliquid coin>?r=<CODE>
//
// `o` (one outcome of the event, by its name) and `r` (the sharer's
// referral code) are optional. NOTHING ELSE is ever put in the link: no
// key, address or wallet id, with one exception:
//
// THE ADDRESS (founder, 2 December 2026): the web app is also served at
// app.kutemoney.com, its home since 2 December 2026. The host every link
// is BUILT with is WebAddress.publicHost (services/web_address.dart, one
// switch, now app.kutemoney.com); links on EITHER host are READ the same
// way, and every app.kutewallet.com link ever sent keeps opening.
//
// THE SHARE TOKEN (founder, 1 December 2026, "pair references"): a link
// shared from the app also carries `s=<10 base32 chars>`, a random token
// minted at the share tap ([newShareToken]). It is not a secret and not
// derived from the wallet or the person: it only makes each share its own
// thing, so the sharer's share event and the opener's events carry the
// same one-way `share_ref` (TrackingService.orderRef of the token) and
// PostHog can join the two people. A link without it (every link shared
// before this build) opens exactly as before and sends no `share_ref`; a
// token of the wrong shape is dropped alone, like a bad referral code. The host is a static site with
// no rewrites, so only the hash route works; the app's own router sees
// the part after `#` as its location.
//
// What a `/s/...` location does (app_router.dart, app_widget.dart):
//   * the referral code becomes the pending referrer
//     (AffiliateService.setPendingReferrerFromShare: shape checked, never
//     the wallet's own code, never over a referrer already bound or one
//     already pending), which the existing authWallet sends once a wallet
//     exists;
//   * the target (venue, slug, outcome) is parked (ShareLinksStore) and
//     opened on top of the tab shell once the session is unlocked with a
//     wallet: right away for an unlocked visitor, after the PIN for a
//     locked one, after onboarding for a new one;
//   * `share_link_opened` once per link opened.
//
// [ShareTarget.parseLocation] is the one parser; anything it refuses is
// dropped whole (an invalid slug drops the referral code with it).

import 'dart:math' show Random;

import 'package:flutter/foundation.dart' show immutable, visibleForTesting;

import 'package:kute/services/web_address.dart';

/// The two venues a share link names, by their one-letter path segment.
enum ShareTargetVenue {
  predictions('p'),
  investing('i');

  const ShareTargetVenue(this.segment);

  /// The path segment: `p` (Polymarket event) or `i` (Hyperliquid coin).
  final String segment;

  /// The analytics value (`venue` on share events).
  String get analyticsVenue =>
      this == ShareTargetVenue.predictions ? 'polymarket' : 'hyperliquid';

  static ShareTargetVenue? fromSegment(String s) => switch (s) {
        'p' => ShareTargetVenue.predictions,
        'i' => ShareTargetVenue.investing,
        _ => null,
      };
}

/// The base of every share link the app writes (the web app, hash
/// routes): `https://<WebAddress.publicHost>/#`. Reading a link accepts
/// either host ([WebAddress.hashRouteOf]).
String get kShareWebBase => WebAddress.hashBase;

/// The path prefix of a share location.
const String kShareLocationPrefix = '/s/';

/// The query keys a share link may carry; nothing else is read or built.
const String kShareOutcomeQuery = 'o';
const String kShareReferralQuery = 'r';
const String kShareTokenQuery = 's';

final RegExp _polySlug = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');
final RegExp _hlCoin = RegExp(r'^[A-Za-z0-9]+(?::[A-Za-z0-9]+)?$');
final RegExp _referral = RegExp(r'^[A-Z0-9]{3,16}$');
final RegExp _shareToken = RegExp(r'^[a-z2-7]{10}$');
const String _base32 = 'abcdefghijklmnopqrstuvwxyz234567';

/// A fresh share token: 10 random base32 characters (50 bits) from the
/// secure generator. Never derived from the wallet, a key or the person.
String newShareToken([Random? random]) {
  final rng = random ?? Random.secure();
  return String.fromCharCodes(List.generate(
      10, (_) => _base32.codeUnitAt(rng.nextInt(_base32.length))));
}

/// [raw] when it has a share token's shape, else null.
String? normalizeShareToken(String? raw) {
  final t = raw?.trim().toLowerCase() ?? '';
  return _shareToken.hasMatch(t) ? t : null;
}
// Printable text only: no control characters, no angle brackets.
final RegExp _outcomeBad = RegExp(r'[\u0000-\u001f\u007f<>]');

/// One shared market: [venue], its [slug] (event slug or coin) and, on
/// Predictions, one [outcome] of the event by its name. [token] is the
/// link's share token (see the file header), null on a link without one;
/// it is not part of the market, so equality ignores it.
@immutable
class ShareTarget {
  const ShareTarget(
      {required this.venue, required this.slug, this.outcome, this.token});

  final ShareTargetVenue venue;
  final String slug;
  final String? outcome;
  final String? token;

  /// This market with share token [token] (null: without one).
  ShareTarget withToken(String? token) => ShareTarget(
      venue: venue,
      slug: slug,
      outcome: outcome,
      token: normalizeShareToken(token));

  bool get investing => venue == ShareTargetVenue.investing;

  /// The in-app location: `/s/p/<slug>[?o=…]` (never a referral code: the
  /// parked target is the market alone).
  String get location {
    final path = '$kShareLocationPrefix${venue.segment}/'
        '${Uri.encodeComponent(slug)}';
    final o = outcome;
    if (o == null) return path;
    return Uri(path: path, queryParameters: {kShareOutcomeQuery: o})
        .toString();
  }

  /// The shareable link for this market, with [referralCode] when it has a
  /// valid shape (an invalid one is left off, never sent).
  String link({String? referralCode}) {
    final code = normalizeReferral(referralCode);
    final t = normalizeShareToken(token);
    final query = <String, String>{
      if (outcome != null) kShareOutcomeQuery: outcome!,
      if (code != null) kShareReferralQuery: code,
      if (t != null) kShareTokenQuery: t,
    };
    final path = '$kShareLocationPrefix${venue.segment}/'
        '${Uri.encodeComponent(slug)}';
    return '$kShareWebBase'
        '${Uri(path: path, queryParameters: query.isEmpty ? null : query)}';
  }

  /// Serialized for the park (ShareLinksStore): `venue|slug|outcome`, and
  /// `|token` when the link carried one (a park written by an older build
  /// has three parts and still decodes).
  String encode() => [
        venue.segment,
        slug,
        outcome ?? '',
        if (token != null) token!,
      ].map(Uri.encodeComponent).join('|');

  static ShareTarget? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final parts = raw.split('|').map(Uri.decodeComponent).toList();
      if (parts.length != 3 && parts.length != 4) return null;
      final venue = ShareTargetVenue.fromSegment(parts[0]);
      if (venue == null) return null;
      return _validated(venue, parts[1], parts[2].isEmpty ? null : parts[2])
          ?.withToken(parts.length == 4 ? parts[3] : null);
    } catch (_) {
      return null;
    }
  }

  /// A Predictions or Investing target, validated; null when refused.
  static ShareTarget? of(
      {required bool investing, required String? slug, String? outcome}) {
    final s = slug?.trim() ?? '';
    if (s.isEmpty) return null;
    return _validated(
        investing ? ShareTargetVenue.investing : ShareTargetVenue.predictions,
        s,
        investing ? null : outcome);
  }

  static ShareTarget? _validated(
      ShareTargetVenue venue, String slug, String? outcome) {
    if (slug.isEmpty || slug.length > 200) return null;
    final ok = venue == ShareTargetVenue.predictions
        ? _polySlug.hasMatch(slug)
        : (slug.length <= 40 && _hlCoin.hasMatch(slug));
    if (!ok) return null;
    String? o = outcome?.trim();
    if (o != null && o.isEmpty) o = null;
    if (o != null) {
      if (venue == ShareTargetVenue.investing) return null;
      if (o.length > 120 || _outcomeBad.hasMatch(o)) return null;
    }
    return ShareTarget(venue: venue, slug: slug, outcome: o);
  }

  /// Whether [location] (a router location, the part after `#`) is a share
  /// location at all, valid or not.
  static bool isShareLocation(Uri location) =>
      location.path.startsWith(kShareLocationPrefix);

  /// The target and the referral code a share location carries. Null when
  /// it is not a share location or anything in it is refused (unknown
  /// venue, a slug or outcome of the wrong shape, extra path segments).
  /// A referral code of the wrong shape is dropped alone.
  static ({ShareTarget target, String? referral})? parseLocation(
      Uri location) {
    if (!isShareLocation(location)) return null;
    final segments =
        location.pathSegments.where((s) => s.isNotEmpty).toList();
    if (segments.length != 3 || segments[0] != 's') return null;
    final venue = ShareTargetVenue.fromSegment(segments[1]);
    if (venue == null) return null;
    final Map<String, String> q;
    try {
      q = location.queryParameters;
    } catch (_) {
      return null;
    }
    final target = _validated(venue, segments[2], q[kShareOutcomeQuery])
        ?.withToken(q[kShareTokenQuery]);
    if (target == null) return null;
    return (
      target: target,
      referral: normalizeReferral(q[kShareReferralQuery]),
    );
  }

  /// [raw] upper-cased when it has a referral code's shape (3 to 16
  /// letters and digits, the backend's own limit), else null.
  static String? normalizeReferral(String? raw) {
    final c = raw?.trim().toUpperCase() ?? '';
    return _referral.hasMatch(c) ? c : null;
  }

  @override
  bool operator ==(Object other) =>
      other is ShareTarget &&
      other.venue == venue &&
      other.slug == slug &&
      other.outcome == outcome;

  @override
  int get hashCode => Object.hash(venue, slug, outcome);

  @override
  String toString() => 'ShareTarget(${venue.segment})';
}

/// The web app's start with the sharer's referral code, `/#/?r=CODE` (the
/// invite / Earn link, and a share about no one market): the code is
/// recorded at boot like a market link's. Without a valid code, the start.
String webInviteLink(String? referralCode) {
  final code = ShareTarget.normalizeReferral(referralCode);
  return code == null
      ? '$kShareWebBase/'
      : '$kShareWebBase/?$kShareReferralQuery=$code';
}

/// [link] (a share link this app built) with [referralCode] on it: a
/// market link keeps its market, anything else becomes the invite link.
/// Nothing but the market, the outcome, the code and the share [token]
/// (a market link only; see the file header) is ever carried.
String webShareLinkWithReferral(String link,
    {String? referralCode, String? token}) {
  final route = WebAddress.hashRouteOf(link);
  if (route != null) {
    try {
      final parsed = ShareTarget.parseLocation(Uri.parse(route));
      if (parsed != null) {
        return parsed.target
            .withToken(token ?? parsed.target.token)
            .link(referralCode: referralCode);
      }
    } catch (_) {/* not one of ours: the invite */}
  }
  // The older market address (`/m/predictions/{slug}[?outcome=]`,
  // `/m/investing/{coin}`), never shown again: its market on the web app.
  try {
    final uri = Uri.parse(link);
    final seg = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    if (seg.length == 3 &&
        seg[0] == 'm' &&
        (seg[1] == 'predictions' || seg[1] == 'investing')) {
      final target = ShareTarget.of(
          investing: seg[1] == 'investing',
          slug: seg[2],
          outcome: uri.queryParameters['outcome']);
      if (target != null) {
        return target.withToken(token).link(referralCode: referralCode);
      }
    }
  } catch (_) {/* the invite */}
  return webInviteLink(referralCode);
}

/// Test seam for the dedupe of repeated redirect evaluations.
@visibleForTesting
void debugResetShareTargetDedupe() => ShareTargetIngest.debugReset();

/// Dedupe of the redirect's repeated evaluations of the same location
/// (go_router may run the top-level redirect more than once per URI).
abstract final class ShareTargetIngest {
  static int? _lastHash;
  static DateTime? _lastAt;

  /// True the first time [location] is seen within a few seconds.
  static bool firstSighting(Uri location, {DateTime? now}) {
    final t = now ?? DateTime.now();
    final h = location.toString().hashCode;
    final last = _lastAt;
    if (h == _lastHash &&
        last != null &&
        t.difference(last) < const Duration(seconds: 3)) {
      return false;
    }
    _lastHash = h;
    _lastAt = t;
    return true;
  }

  static void debugReset() {
    _lastHash = null;
    _lastAt = null;
  }
}

/// The share token a link this app built carries (a market link with
/// `s=`), or null: the invite link, an older link, anything else.
String? shareTokenOfLink(String link) {
  final route = WebAddress.hashRouteOf(link);
  if (route == null) return null;
  try {
    return ShareTarget.parseLocation(Uri.parse(route))
        ?.target
        .token;
  } catch (_) {
    return null;
  }
}
