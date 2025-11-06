// gift_card_item.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sparkle_smart/features/Dashboard/indexes/Scheme/schemeMain_screen.dart';
import 'package:sparkle_smart/routes/app_router.dart';

import '../../../../../utils/theme.dart';

class GiftCardItem extends ConsumerStatefulWidget {
  final Map<String, dynamic> gift;
  final Size size;
  final int index;
  final List<bool> isFavoriteList;

  const GiftCardItem({
    super.key,
    required this.gift,
    required this.size,
    required this.index,
    required this.isFavoriteList,
  });

  @override
  ConsumerState<GiftCardItem> createState() => _GiftCardItemState();
}

class _GiftCardItemState extends ConsumerState<GiftCardItem> {
  @override
  Widget build(BuildContext context) {
    final loadingIndex = ref.watch(selectedLoadingIndexProvider);
    final selectedLoader = ref.read(selectedLoadingIndexProvider.notifier);
    final isLoading = loadingIndex == widget.index;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(width: 0.3, color: Colors.grey),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                          bottom: Radius.zero,
                        ),
                        child: Image.asset(
                          widget.gift['imagePath']!,
                          width: double.infinity,
                          height: constraints.maxHeight * 0.4,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              widget.isFavoriteList[widget.index] =
                                  !widget.isFavoriteList[widget.index];
                            });
                          },
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder: (child, animation) =>
                                ScaleTransition(scale: animation, child: child),
                            child: CircleAvatar(
                              key: ValueKey<bool>(
                                  widget.isFavoriteList[widget.index]),
                              backgroundColor: Colors.black.withOpacity(0.3),
                              child: Icon(
                                shadows: const [
                                  Shadow(blurRadius: 2, offset: Offset(1, 1))
                                ],
                                widget.isFavoriteList[widget.index]
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: widget.isFavoriteList[widget.index]
                                    ? Colors.red
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: constraints.maxHeight * 0.02),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: widget.size.width * 0.02),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                widget.gift['name']!,
                                style: AppTheme.headingStyle,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              widget.gift['period']!,
                              style: AppTheme.bodycontentStyle,
                            ),
                          ],
                        ),
                        SizedBox(height: constraints.maxHeight * 0.01),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.donut_large_rounded,
                                size: 18, color: Colors.grey),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                widget.gift['benefits']!,
                                style: AppTheme.bodycontentStyle
                                    .copyWith(color: Colors.grey),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: constraints.maxHeight * 0.01),
                        Row(
                          children: [
                            const Icon(Icons.redeem,
                                size: 18, color: Colors.grey),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                widget.gift['reward']!,
                                style: AppTheme.bodycontentStyle
                                    .copyWith(color: Colors.grey),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.size.width * 0.02,
                      vertical: constraints.maxHeight * 0.02,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: constraints.maxHeight * 0.15,
                      child: ElevatedButton.icon(
                        onPressed: isLoading
                            ? () {}
                            : () async {
                                selectedLoader.state = widget.index;
                                await Future.delayed(
                                    const Duration(seconds: 2));
                                selectedLoader.state = null;
                                if (mounted) {
                                  context.pushRoute(
                                      GiftBoxesSchemeRoute(gift: widget.gift));
                                }
                              },
                        icon: const Icon(Icons.card_giftcard,
                            size: 16, color: Colors.white),
                        label: isLoading
                            ? const Center(
                                child: SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                ),
                              )
                            : Text('Join Now', style: AppTheme.buttonTextStyle),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
