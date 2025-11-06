import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sparkle_smart/utils/theme.dart';

import '../../../../Providers/TabBar_Controller/tabBar_controller.dart';
import '../../../../widgets/location_sheet.dart';
import 'package:shimmer/shimmer.dart';

import 'Custom_Widgets/dasshedLine.dart';

class MyPlanScreen extends ConsumerStatefulWidget {
  const MyPlanScreen({super.key});

  @override
  ConsumerState<MyPlanScreen> createState() => _MyPlanScreenState();
}

class _MyPlanScreenState extends ConsumerState<MyPlanScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> mySchemes = [
    {
      'amount': '₹1000',
      'duration': '9 Months',
      'status': 'Paid Successfully',
      'reward': 'Free Mug',
      'image': 'assets/gifts/g1000.png',
      'joiningDate': DateTime(2024, 11, 13),
      'endDate': DateTime(2025, 5, 13),
      'percentage': 100,
    },
    {
      'amount': '₹2000',
      'duration': '9 Months',
      'status': 'Ongoing',
      'reward': 'Gift Card',
      'image': 'assets/gifts/g2000.png',
      'joiningDate': DateTime(2025, 2, 13),
      'endDate': DateTime(2025, 11, 13),
      'percentage': (3 / 9 * 100).round(),
    },
  ];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    final selectedIndex = ref.read(myPlanTabIndexProvider);
    _tabController =
        TabController(length: 2, vsync: this, initialIndex: selectedIndex);

    // Fix: Post-frame callback to avoid triggering rebuilds before widget is mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _tabController.addListener(() {
        if (!_tabController.indexIsChanging && mounted) {
          ref
              .read(myPlanTabIndexProvider.notifier)
              .setTab(_tabController.index);
        }
      });
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  // @override
  // void deactivate() {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     if (mounted) {
  //       ref.read(myPlanTabIndexProvider.notifier).setTab(0);
  //     }
  //   });
  //   super.deactivate();
  // }

  @override
  void dispose() {
    _tabController.dispose();
    print('My Plans disposed()');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // mySchemes.clear();
    final selectedIndex = ref.watch(myPlanTabIndexProvider);
    final tapping = ref.read(myPlanTabIndexProvider.notifier);

    // Keep the TabController in sync if index changes from outside
    if (_tabController.index != selectedIndex) {
      _tabController.animateTo(selectedIndex);
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'My Schemes & Orders',
          style: AppTheme.headingStyle,
        ),
        bottom: TabBar(
          onTap: (value) {
            tapping.setTab(value);
          },
          controller: _tabController,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blueAccent,
          tabs: const [
            Tab(text: 'My Plans'),
            Tab(text: 'Orders'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // --- Tab 1: My Plans ---
          isLoading
              ? Container(
                  color: Colors.white,
                  width: double.infinity,
                  height: double.infinity,
                  child: ListView.builder(
                    itemCount: 2,
                    padding: const EdgeInsets.all(12),
                    itemBuilder: (_, __) => Shimmer.fromColors(
                      period: Duration(milliseconds: 1000),
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        height: 160,
                      ),
                    ),
                  ),
                )
              : mySchemes.isEmpty
                  ? Center(
                      child: Text(
                        'No plans yet joined',
                        style: AppTheme.bodyTitle.copyWith(color: Colors.grey),
                      ),
                    )
                  : Container(
                      color: Colors.white,
                      width: double.infinity,
                      height: double.infinity,
                      child: ListView.builder(
                        itemCount: mySchemes.length,
                        itemBuilder: (context, index) {
                          final scheme = mySchemes[index];
                          final isPaid =
                              scheme['status'] == 'Paid Successfully';
                          return Container(
                            margin: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 4,
                                  offset: Offset(1, 1),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('ID1124587546952',
                                        style: AppTheme.bodyTitle),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      decoration: BoxDecoration(
                                        color: isPaid
                                            ? Colors.green[100]
                                            : Colors.orange[100],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        scheme['status']!,
                                        style: TextStyle(
                                          color: isPaid
                                              ? Colors.green[800]
                                              : Colors.orange[800],
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const Divider(),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          // border: Border.all(width: 0.5),
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.asset(
                                          scheme['image']!,
                                          height: 100,
                                          width: 100,
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                scheme['amount']!,
                                                style: AppTheme.headingStyle,
                                              ),
                                              Row(
                                                children: [
                                                  const Icon(Icons.schedule,
                                                      color: Colors.grey,
                                                      size: 16),
                                                  const SizedBox(width: 3),
                                                  Text(
                                                    scheme['joiningDate']!
                                                        .toString()
                                                        .split(' ')[0],
                                                    style: AppTheme
                                                        .bodycontentStyle
                                                        .copyWith(
                                                            color: Colors.grey),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              const Icon(Icons.schedule,
                                                  size: 18),
                                              Text(' ${scheme['duration']}',
                                                  style: AppTheme
                                                      .bodycontentStyle),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              const Icon(Icons.redeem,
                                                  size: 18),
                                              Text(' ${scheme['reward']}',
                                                  style: AppTheme
                                                      .bodycontentStyle),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              const Icon(
                                                  Icons.published_with_changes,
                                                  size: 18),
                                              Text(
                                                '(${scheme['joiningDate']!.toString().split(' ')[0]} _ ',
                                                style: AppTheme.bodycontentStyle
                                                    .copyWith(
                                                        color: Colors.grey),
                                              ),
                                              Text(
                                                '${scheme['endDate']!.toString().split(' ')[0]})',
                                                style: AppTheme.bodycontentStyle
                                                    .copyWith(
                                                        color: Colors.grey),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          DashedProgressLine(
                                            percentage: scheme['percentage'],
                                            totalDashes: int.parse(
                                                (scheme['duration'] as String)
                                                    .split(' ')
                                                    .first),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(height: 15),
                                if (isPaid)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                            color: Colors.blueAccent,
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                        child: Text(
                                          'Join Again',
                                          style: AppTheme.buttonTextStyle,
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

          // --- Tab 2: Orders ---
          Container(
            color: Colors.white,
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: Text(
                'No Orders Yet!',
                style: AppTheme.bodyTitle.copyWith(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
