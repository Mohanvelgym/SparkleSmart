import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoader extends StatelessWidget {
  final double itemWidth;
  final double itemHeight;
  final int itemCount;
  final Axis scrollDirection;

  const ShimmerLoader({
    super.key,
    required this.itemWidth,
    required this.itemHeight,
    this.itemCount = 5,
    this.scrollDirection = Axis.horizontal,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: scrollDirection,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Container(
          width: itemWidth,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Column(
              children: [
                Container(
                  height: itemHeight,
                  width: itemWidth,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 10,
                  width: itemWidth * 0.8,
                  color: Colors.white,
                ),
                const SizedBox(height: 4),
                Container(
                  height: 10,
                  width: itemWidth * 0.6,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
