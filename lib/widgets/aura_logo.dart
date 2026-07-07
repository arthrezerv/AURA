import 'package:flutter/material.dart';
import '../theme/aura_theme.dart';

class AuraLogo extends StatelessWidget {
  final double size;

  const AuraLogo({
    super.key,
    this.size = 110,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AuraColors.primary,
          width: 3,
        ),
      ),
      child: Center(
        child: Text(
          "A",
          style: TextStyle(
            color: AuraColors.primary,
            fontSize: size * 0.45,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
