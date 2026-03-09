import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_managment_app/utils/asset_path.dart';

class ScreenBackground extends StatelessWidget {
  final Widget child;
  const ScreenBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(AssetPath.backgroundSVG,
        height: double.maxFinite,
          width: double.maxFinite,
          fit: BoxFit.cover,
        ),
        Center(child: child),
      ],
    );
  }
}
