import 'package:flutter/material.dart';
import 'package:sparkle_smart/utils/theme.dart';
import 'package:sparkle_smart/widgets/location_sheet.dart';

class DashedProgressLine extends StatelessWidget {
  final int percentage; // 0 to 100
  final int totalDashes;
  final double dashHeight;
  final Color filledColor;
  final Color unfilledColor;
  final double spacing;

  const DashedProgressLine({
    super.key,
    required this.percentage,
    required this.totalDashes,
    this.dashHeight = 4,
    this.filledColor = Colors.green,
    this.unfilledColor = Colors.grey,
    this.spacing = 4,
  });

  @override
  Widget build(BuildContext context) {
    final filledDashes = (percentage / 100 * totalDashes).round();

    return LayoutBuilder(
      builder: (context, constraints) {
        // Reserve space for % text + spacing
        final reservedWidth =
            50 + 10; // 50 for % text width estimate + 10 for SizedBox

        // Available width for dashes
        final availableWidth = constraints.maxWidth - reservedWidth;

        // Calculate total spacing between dashes
        final totalSpacing = (totalDashes - 1) * spacing;

        // Calculate dash width based on available space minus spacing
        final dashWidth = (availableWidth - totalSpacing) / totalDashes;

        return Row(
          children: [
            // Use fixed width container so Row doesn't expand infinitely
            Container(
              width: availableWidth,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: List.generate(totalDashes, (index) {
                  final isFilled = index < filledDashes;
                  return Container(
                    width: dashWidth < 4 ? 4 : dashWidth, // minimum dash width
                    height: dashHeight,
                    margin: EdgeInsets.only(
                        right: index == totalDashes - 1 ? 0 : spacing),
                    decoration: BoxDecoration(
                      color: isFilled ? filledColor : unfilledColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '$percentage%',
              style: AppTheme.bodyTitle.copyWith(
                color: getColorForPercentage(percentage),
              ),
            ),
          ],
        );
      },
    );
  }
}