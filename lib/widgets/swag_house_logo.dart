import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SwagHouseLogo extends StatelessWidget {
  final double size;
  final bool showBorder;

  const SwagHouseLogo({super.key, this.size = 36, this.showBorder = true});

  static const String assetPath = 'assets/images/swag_house_logo.jpg';

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(size * 0.22);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: radius,
        border: showBorder
            ? Border.all(
                color: AppColors.pineGreen.withValues(alpha: 0.7),
                width: 1.5,
              )
            : null,
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        assetPath,
        fit: BoxFit.cover,
        errorBuilder:
            (BuildContext context, Object error, StackTrace? stackTrace) {
              return Container(
                color: AppColors.charcoal,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.workspace_premium_rounded,
                      color: AppColors.white,
                      size: size * 0.42,
                    ),
                    Text(
                      'SH',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: size * 0.26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                        height: 0.95,
                      ),
                    ),
                  ],
                ),
              );
            },
      ),
    );
  }
}
