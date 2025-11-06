import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sparkle_smart/Providers/Bottom_Navigation_provider/bottom_navigation_provider.dart';
import 'package:sparkle_smart/data/productlist.dart';
import 'package:sparkle_smart/features/Dashboard/indexes/Home/customwidgets/shimmereffect.dart';
import 'package:sparkle_smart/routes/app_router.dart';
import 'package:sparkle_smart/utils/theme.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  final List<Map<String, dynamic>> giftslist = [
    {
      'imagePath': 'assets/gifts/g1000.png',
      'name': '\u{20B9} 1000',
      'period': '6 Months',
      'benefits': '₹200 Cashback',
      'reward': 'Free Mug',
      'crackerItems': [
        'Flower Pots',
        'Sparklers',
        'Chakras',
      ],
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
      'period': '12 Months',
      'benefits': '₹500 Cashback',
      'reward': 'Gold Coin',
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
      'period': '15 Months',
      'benefits': 'Starbucks, Folks Spine, Double Shots',
      'reward': 'Smart Watch',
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
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;
    final notifier = ref.read(bottomNavProvider.notifier);

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: Colors.white,
        child: Stack(
          children: [
            Container(
              color: Colors.blueAccent,
              height: size.height * 0.1,
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: isTablet ? size.height * 0.25 : size.height * 0.2,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.amber,
                      image: const DecorationImage(
                        image: AssetImage('assets/images/post_dash1.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: GestureDetector(
                          onTap: () =>
                              ref.read(bottomNavProvider.notifier).state = 3,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white54,
                              border: Border.all(width: 0.5),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              'Join Now',
                              style: AppTheme.buttonTextStyle
                                  .copyWith(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        sectionTitle(
                          'Crackers Categories',
                          () {
                            context.pushRoute(ProductGridRoute(
                                title: 'Crackers Categories',
                                items: productslist));
                          },
                          [
                            'Big Discounts on Crackers!',
                            'New Arrivals in Gift Boxes 🎁',
                            'Special Chit Schemes this Diwali!',
                          ],
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        //Different types of Crackers products
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: SizedBox(
                            height: MediaQuery.of(context).size.height *
                                0.17, // 18% of screen height
                            child: FutureBuilder<List<Map<String, dynamic>>>(
                              future: Future.delayed(const Duration(seconds: 2),
                                  () => productslist),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return SizedBox(
                                    height: isTablet ? 200 : 180,
                                    child: ShimmerLoader(
                                      itemWidth: isTablet ? 120 : 100,
                                      itemHeight: isTablet ? 120 : 100,
                                      itemCount: 5,
                                      scrollDirection: Axis.horizontal,
                                    ),
                                  );
                                } else if (snapshot.hasError) {
                                  return Center(
                                      child: Text("Error loading gifts"));
                                } else if (!snapshot.hasData ||
                                    snapshot.data!.isEmpty) {
                                  return Center(
                                      child: Text("No No Cracker found"));
                                }

                                final prod =
                                    snapshot.data as List<Map<String, dynamic>>;

                                return ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: prod.length,
                                  itemBuilder: (context, index) {
                                    final product = prod[index];
                                    return GestureDetector(
                                      onTap: () {
                                        context.pushRoute(ProductDetailRoute(
                                            product: product));
                                      },
                                      child: Container(
                                        width: isTablet ? 120 : 100,
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 6),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.1,
                                              width: isTablet ? 120 : 100,
                                              decoration: BoxDecoration(
                                                border: Border.all(width: 0.2),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                child: Image.asset(
                                                  product['imagePath']!,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Flexible(
                                              child: Text(
                                                product['name']!,
                                                textAlign: TextAlign.center,
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 2,
                                                style: AppTheme.bodycontentStyle
                                                    .copyWith(
                                                        color: Colors.black45),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                        // const SizedBox(height: 15),
                        sectionTitle('Gift Boxes Schemes', () {
                          notifier.state = 1;
                        }, [
                          'Big Discounts 🎁 ',
                          'New Arrivals🎁',
                          'Diwali !',
                        ], exist: true),
                        SizedBox(
                          height: 15,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: SizedBox(
                            height: isTablet ? 200 : 180,
                            child: FutureBuilder<List<Map<String, dynamic>>>(
                              future: Future.delayed(
                                  const Duration(seconds: 2),
                                  () =>
                                      giftslist), // Replace with your actual future
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return SizedBox(
                                    height: isTablet ? 200 : 180,
                                    child: ShimmerLoader(
                                      itemWidth: isTablet ? 180 : 150,
                                      itemHeight: isTablet ? 140 : 120,
                                      itemCount: 5,
                                      scrollDirection: Axis.horizontal,
                                    ),
                                  );
                                } else if (snapshot.hasError) {
                                  return Center(
                                      child: Text("Error loading gifts"));
                                } else if (!snapshot.hasData ||
                                    snapshot.data!.isEmpty) {
                                  return Center(child: Text("No gifts found"));
                                }

                                final giftslist = snapshot.data!;

                                return SizedBox(
                                  height: isTablet ? 200 : 180,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: giftslist.length,
                                    itemBuilder: (context, index) {
                                      final gift = giftslist[index];
                                      return GestureDetector(
                                        onTap: () {
                                          context.pushRoute(
                                              GiftBoxesSchemeRoute(gift: gift));
                                        },
                                        child: Container(
                                          width: isTablet ? 180 : 150,
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 8),
                                          child: Column(
                                            children: [
                                              Container(
                                                height: isTablet ? 140 : 120,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: Image.asset(
                                                    gift['imagePath']!,
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                gift['name']!,
                                                style: AppTheme.bodyTitle
                                                    .copyWith(
                                                        color: Colors.black45),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        // const SizedBox(height: 15),
                        sectionTitle('Chit Schemes', () {
                          //
                          notifier.state = 3;
                        }, [
                          'Big Discounts on Crackers!',
                          'New Arrivals in Gift Boxes 🎁',
                          'Special Chit Schemes this Diwali!',
                        ], exist: true),
                        SizedBox(
                          height: 15,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: isTablet
                                ? size.height * 0.3
                                : size.height * 0.2,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: const DecorationImage(
                                image:
                                    AssetImage('assets/images/post_dash2.jpg'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title, VoidCallback fun, List<String> headlines,
      {bool exist = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 360;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTheme.bodyTitle,
                ),
                const SizedBox(width: 8),
                if (exist)
                  Expanded(
                    child: CarouselSlider(
                      items: headlines
                          .map(
                            (headline) => Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                headline,
                                style: AppTheme.bodycontentStyle.copyWith(
                                  color: Colors.blueAccent,
                                  fontSize: isNarrow ? 12 : 14,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                softWrap: false,
                              ),
                            ),
                          )
                          .toList(),
                      options: CarouselOptions(
                        height: 24,
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 3),
                        viewportFraction: 1.0,
                        scrollDirection: Axis.vertical,
                        disableCenter: true,
                        enlargeCenterPage: false,
                        pauseAutoPlayOnTouch: true,
                        scrollPhysics: const NeverScrollableScrollPhysics(),
                      ),
                    ),
                  ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: fun,
                  child: Text(
                    'View All  >',
                    style: AppTheme.bodyTitle.copyWith(color: Colors.grey),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
