import 'package:flutter/material.dart';
import 'package:sparkle_smart/utils/theme.dart';

class CustomElevatedButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;
  final double borderRadius;
  final bool load;

  const CustomElevatedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = const Color.fromRGBO(67, 77, 82, 1), // Default color
    this.borderRadius = 12.0, // Default border radius
    this.load = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color, // Background color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: load
            ? Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              )
            : Text(
                label,
                style: AppTheme.buttonTextStyle,
              ),
      ),
    );
  }
}
