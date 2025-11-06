import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class GiftShimmerGrid extends StatelessWidget {
  final int itemCount;
  final bool isTablet;

  const GiftShimmerGrid({
    Key? key,
    required this.itemCount,
    required this.isTablet,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Shimmer.fromColors(
      period: const Duration(milliseconds: 1000),
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: GridView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.all(size.width * 0.03),
        itemCount: itemCount,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isTablet ? 3 : 2,
          crossAxisSpacing: size.width * 0.03,
          mainAxisSpacing: size.width * 0.03,
          childAspectRatio: isTablet ? 0.75 : 0.65,
        ),
        itemBuilder: (context, index) {
          return LayoutBuilder(
            builder: (context, constraints) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(width: 0.3, color: Colors.grey),
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: constraints.maxHeight * 0.4,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.02),
                    Container(
                      height: 14,
                      width: constraints.maxWidth * 0.6,
                      color: Colors.white,
                    ),
                    SizedBox(height: constraints.maxHeight * 0.01),
                    Container(
                      height: 14,
                      width: constraints.maxWidth * 0.4,
                      color: Colors.white,
                    ),
                    SizedBox(height: constraints.maxHeight * 0.01),
                    Container(
                      height: 14,
                      width: constraints.maxWidth * 0.8,
                      color: Colors.white,
                    ),
                    SizedBox(height: constraints.maxHeight * 0.01),
                    Container(
                      height: 14,
                      width: constraints.maxWidth * 0.5,
                      color: Colors.white,
                    ),
                    const Spacer(),
                    Container(
                      height: constraints.maxHeight * 0.15,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
