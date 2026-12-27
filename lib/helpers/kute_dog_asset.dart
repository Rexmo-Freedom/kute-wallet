import 'package:flutter/widgets.dart';

/// The same transparent Blender face in both themes. Kept as the wallet
/// mark identifier for callers that also handle third-party SVG logos.
const String kuteDogLightAsset = 'lib/assets/sal/kute_dog_face.png';

/// The opening frame of the Blender clip, available without its WebP
/// sheet or manifest. The body uses the native launch artwork.
class SalStill extends StatelessWidget {
  const SalStill.face({super.key, required this.size})
      : asset = kuteDogLightAsset;
  const SalStill.body({super.key, required this.size})
      : asset = 'lib/assets/sal/kute_dog_body.png';
  const SalStill.search({super.key, required this.size})
      : asset = 'lib/assets/sal/kute_dog_search.png';

  final double size;
  final String asset;

  @override
  Widget build(BuildContext context) => Image.asset(
        asset,
        width: size,
        height: size,
        fit: BoxFit.contain,
        excludeFromSemantics: true,
        errorBuilder: (_, __, ___) => SizedBox.square(dimension: size),
      );
}
