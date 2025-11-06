import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sparkle_smart/utils/theme.dart';
import 'package:sparkle_smart/widgets/location_sheet.dart';

@RoutePage()
class GiftBoxesSchemeScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> gift;

  const GiftBoxesSchemeScreen({super.key, required this.gift});

  @override
  ConsumerState<GiftBoxesSchemeScreen> createState() =>
      _GiftDetailScreenState();
}

class _GiftDetailScreenState extends ConsumerState<GiftBoxesSchemeScreen> {
  @override
  void initState() {
    super.initState();

    // Forcefully set status bar style globally for this screen
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final gift = widget.gift;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.white,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      pinned: true,
                      backgroundColor: Colors.white,
                      scrolledUnderElevation: 0,
                      leading: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => context.pop(),
                      ),
                      actions: [
                        IconButton(
                          icon: const Icon(Icons.favorite_border,
                              color: Colors.black),
                          onPressed: () {},
                        ),
                      ],
                      title: Text('${gift['name']} scheme box',
                          style: AppTheme.headingStyle),
                    ),
                    SliverToBoxAdapter(
                      child: Stack(
                        children: [
                          ClipRRect(
                            // borderRadius: const BorderRadius.only(
                            //   bottomLeft: Radius.circular(24),
                            //   bottomRight: Radius.circular(24),
                            // ),
                            borderRadius: BorderRadius.circular(12),

                            child: Image.asset(
                              gift['imagePath']!,
                              height: 300,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          const SizedBox(height: 16),
                          Text(
                            gift['name']!,
                            style: AppTheme.headingStyle,
                          ),
                          Text(
                            'Gift Cracker Box',
                            style: AppTheme.headingStyle,
                          ),
                        ],
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Container(
                        margin: const EdgeInsets.all(16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 2),
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _infoSection(
                              icon: Icons.schedule,
                              title: "Duration",
                              value: gift['period']!,
                            ),
                            _infoSection(
                              icon: Icons.donut_large_outlined,
                              title: "Benefits",
                              value: gift['benefits']!,
                              iconColor: Colors.green,
                            ),
                            if (gift['crackerItems'] != null) ...[
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Included Crackers",
                                        style: AppTheme.headingStyle),
                                    const SizedBox(height: 8),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children:
                                          (gift['crackerItems'] as List<String>)
                                              .map((item) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 6.0),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                  Icons.local_fire_department,
                                                  color: Colors.orangeAccent,
                                                  size: 20),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  item,
                                                  style:
                                                      AppTheme.bodycontentStyle,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            _infoSection(
                              icon: Icons.card_giftcard,
                              title: "Rewards",
                              value: gift['reward']!,
                              iconColor: Colors.deepPurple,
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 20)),
                  ],
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 25.0, vertical: 10),
                  child: SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        LocationSheet.show(context, gift['userAddress']);
                      },
                      icon: const Icon(Icons.check_circle_outline,
                          size: 20, color: Colors.white),
                      label: Text("Join Now", style: AppTheme.buttonTextStyle),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoSection({
    required IconData icon,
    required String title,
    required String value,
    Color iconColor = Colors.grey,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTheme.headingStyle),
                const SizedBox(height: 4),
                Text(value, style: AppTheme.bodycontentStyle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
