import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sparkle_smart/Providers/Bottom_Navigation_provider/bottom_navigation_provider.dart';
import 'package:sparkle_smart/Providers/TabBar_Controller/tabBar_controller.dart';

import '../../../utils/theme.dart';

class CustomDrawerState extends ConsumerStatefulWidget {
  const CustomDrawerState({super.key});

  @override
  ConsumerState<CustomDrawerState> createState() => __CustomDrawerStateState();
}

class __CustomDrawerStateState extends ConsumerState<CustomDrawerState> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.blueAccent,
      width: MediaQuery.of(context).size.width * 0.55,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          DrawerHeader(
              decoration: BoxDecoration(border: Border.all(width: 0)),
              padding: EdgeInsets.zero,
              child: Container(
                width: MediaQuery.of(context).size.width,
                color: Colors.blueAccent,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.orange,
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      'Albert de Earo',
                      style: AppTheme.bodyTitle.copyWith(color: Colors.white),
                    )
                  ],
                ),
              )),
          Expanded(
              child: Container(
            color: Colors.white,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ListTile(
                    titleTextStyle: AppTheme.bodyTitle,
                    leading: Icon(Icons.reviews_outlined),
                    title: Text(
                      'Rewards',
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Future.delayed(const Duration(milliseconds: 300), () {
                        Navigator.pop(context); // closes drawer
                        if (mounted) {
                          ref.read(bottomNavProvider.notifier).state = 2;
                          ref.read(myPlanTabIndexProvider.notifier).setTab(1);
                        }
                      });
                    },
                    titleTextStyle: AppTheme.bodyTitle,
                    leading: Icon(Icons.shopping_cart_checkout_outlined),
                    title: Text(
                      'Orders',
                    ),
                  ),
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}
