/// Public, illustrative arithmetic. Never a source of inputs for a trading
/// screen. There is deliberately no side, account, quote or order argument.
class ExposureExample {
  const ExposureExample({
    required this.asset,
    required this.marginCents,
    required this.leverage,
  });

  static const path = '/learn/exposure';
  static const assets = {'NATGAS', 'BTC', 'ETH', 'CL', 'GENERIC'};
  final String asset;
  final int marginCents;
  final int leverage;
  int get exposureCents => marginCents * leverage;

  String get location =>
      '$path?asset=$asset&marginCents=$marginCents&leverage=$leverage';

  static ExposureExample? parse(Uri uri) {
    if (uri.hasScheme ||
        uri.hasAuthority ||
        uri.hasFragment ||
        uri.path != path ||
        uri.query.length > 100) {
      return null;
    }
    final fields = uri.queryParametersAll;
    if (fields.length != 3 || fields.values.any((v) => v.length != 1)) {
      return null;
    }
    final asset = fields['asset']?.single;
    int? number(String name, int maximum) {
      final raw = fields[name]?.single;
      if (raw == null || !RegExp(r'^[1-9][0-9]{0,8}$').hasMatch(raw)) {
        return null;
      }
      final n = int.parse(raw);
      return n <= maximum ? n : null;
    }

    final margin = number('marginCents', 100000000);
    final leverage = number('leverage', 100);
    if (asset == null ||
        !assets.contains(asset) ||
        margin == null ||
        leverage == null) {
      return null;
    }
    return ExposureExample(
      asset: asset,
      marginCents: margin,
      leverage: leverage,
    );
  }
}
