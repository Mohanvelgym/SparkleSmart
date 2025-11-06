import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sparkle_smart/features/Dashboard/indexes/Scheme/custom_widget/giftcard.dart';
import 'package:sparkle_smart/features/Dashboard/indexes/Scheme/custom_widget/shimmer.dart';
import 'package:sparkle_smart/utils/theme.dart';

final selectedLoadingIndexProvider = StateProvider<int?>((ref) => null);

class SchemeScreen extends ConsumerStatefulWidget {
  const SchemeScreen({super.key});

  @override
  ConsumerState<SchemeScreen> createState() => _SchemeScreenState();
}

class _SchemeScreenState extends ConsumerState<SchemeScreen> {
  List<bool> isFavoriteList = [];
  bool isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isFavoriteList = List.generate(giftslist.length, (_) => false);
    Future.delayed(
      Duration(
        seconds: 2,
      ),
      () {
        if (mounted) {
          setState(() {
            isLoading = false;
            giftslist = giftslist;
          });
        }
      },
    );
  }

  List<Map<String, dynamic>> giftslist = [
    {
      'imagePath': 'assets/gifts/g1000.png',
      'name': '\u{20B9} 1000',
      'period': '9 Months',
      'benefits': '₹200 Cashback',
      'reward': 'Free Mug',
      'crackerItems': ['Flower Pots', 'Sparklers', 'Chakras'],
    },
    {
      'imagePath': 'assets/gifts/g2000.png',
      'name': '\u{20B9} 2000',
      'period': '9 Months',
      'benefits': '₹400 Cashback',
      'reward': 'Gift Card',
      'crackerItems': [
        'Flower Pots',
        'Sparklers',
        'Chakras',
        'Ground Bombs',
        'Twinkling Stars',
      ],
    },
    {
      'imagePath': 'assets/gifts/g2500.png',
      'name': '\u{20B9} 2500',
      'period': '9 Months',
      'benefits': '₹500 Cashback',
      'reward': 'Sweet box',
      'crackerItems': [
        'Flower Pots',
        'Sparklers',
        'Chakras',
        'Ground Bombs',
        'Twinkling Stars',
        'Color Rockets',
      ],
    },
    {
      'imagePath': 'assets/gifts/g3000.png',
      'name': '\u{20B9} 3000',
      'period': '9 Months',
      'benefits': 'Starbucks, Folks Spine, Double Shots',
      'reward': 'Free gifts',
      'crackerItems': [
        'Flower Pots',
        'Sparklers',
        'Chakras',
        'Ground Bombs',
        'Twinkling Stars',
        'Color Rockets',
        'Sky Shots',
        'Garlands',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    // giftslist.clear();
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Available Gift Schemes',
          style: AppTheme.headingStyle,
        ),
        automaticallyImplyLeading: false,
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.white,
        child: giftslist.isEmpty
            ? Center(
                child: Text(
                  'No Available gifts boxes',
                  style: AppTheme.bodycontentStyle.copyWith(color: Colors.grey),
                ),
              )
            : isLoading
                ? GiftShimmerGrid(
                    isTablet: false,
                    itemCount: 4,
                  )
                : GridView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.all(size.width * 0.03),
                    itemCount: giftslist.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isTablet ? 3 : 2,
                      crossAxisSpacing: size.width * 0.03,
                      mainAxisSpacing: size.width * 0.03,
                      childAspectRatio: isTablet ? 0.75 : 0.65,
                    ),
                    itemBuilder: (context, index) {
                      return GiftCardItem(
                        gift: giftslist[index],
                        size: size,
                        index: index,
                        isFavoriteList: isFavoriteList,
                      );
                    },
                  ),
      ),
    );
  }
}
