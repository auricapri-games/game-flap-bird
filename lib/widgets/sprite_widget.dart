import 'package:flutter/widgets.dart';

class SpriteWidget extends StatelessWidget {
  const SpriteWidget({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => Image.asset(
        assetPath,
        width: width,
        height: height,
        fit: fit,
      );
}
