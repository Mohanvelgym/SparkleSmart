import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sparkle_smart/common/Toast/common_toast.dart';
import 'package:sparkle_smart/features/Dashboard/Custom_Widgets/darwer_widget.dart'
    show CustomDrawerState;
import 'package:sparkle_smart/routes/app_router.dart';
import 'package:sparkle_smart/utils/theme.dart';
import '../../Providers/Bottom_Navigation_provider/bottom_navigation_provider.dart';
import 'Custom_Widgets/Bottom_NavigationBar.dart';
import 'indexes/Home/home_screen.dart';
import 'indexes/MyPlan/myPlan_Main.dart';
import 'indexes/Scheme/schemeMain_screen.dart';
import 'indexes/ChitScheme/chitScreen.dart';

@RoutePage()
class DashBoardScreen extends ConsumerStatefulWidget {
  const DashBoardScreen({super.key});

  @override
  ConsumerState<DashBoardScreen> createState() => __DashBoardScreenStateState();
}

class __DashBoardScreenStateState extends ConsumerState<DashBoardScreen>
    with WidgetsBindingObserver {
  DateTime? _lastPressedAt;
  final List<Widget> _screens = [];
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _screens.addAll([
      HomeScreen(),
      SchemeScreen(),
      MyPlanScreen(),
      ChitScreen(),
    ]);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(bottomNavProvider);
    final loadingIndex = ref.watch(selectedLoadingIndexProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarIconBrightness: Brightness.light),
      child: Stack(
        children: [
          Scaffold(
            key: _scaffoldKey,
            appBar: AppBar(
                backgroundColor: Colors.blueAccent,
                elevation: 0,
                scrolledUnderElevation: 0,
                leading: Builder(
                  builder: (context) => IconButton(
                    icon: Icon(
                      Icons.menu_outlined,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      _scaffoldKey.currentState!.openDrawer();
                    },
                  ),
                ),
                toolbarHeight: 80,
                centerTitle: true,
                title: Padding(
                  padding: EdgeInsets.only(left: 15.0),
                  child: SvgPicture.asset('assets/images/logo.svg'),
                ),
                actions: []),
            drawer: SafeArea(top: false, child: CustomDrawerState()),
            body: SafeArea(
                child: Column(
              children: [
                Expanded(
                    child: PopScope(
                        canPop: false,
                        onPopInvokedWithResult: (didPop, result) {
                          if (didPop) return;
                          // Check if drawer is open and close it
                          if (_scaffoldKey.currentState?.isDrawerOpen ??
                              false) {
                            Navigator.of(context).pop();
                            return;
                          }

                          if (selectedIndex == 0) {
                            if (_lastPressedAt == null ||
                                DateTime.now().difference(_lastPressedAt!) >
                                    Duration(seconds: 2)) {
                              _lastPressedAt = DateTime.now();
                              ToastHelper.showToast(
                                  context: context,
                                  message: 'Press again to exit');
                            } else {
                              Future.microtask(() {
                                context.replaceRoute(const LoginRoute());
                              });
                            }
                          } else {
                            ref.read(bottomNavProvider.notifier).state = 0;
                          }
                        },
                        child: NotificationListener<ScrollNotification>(
                            onNotification: (ScrollNotification scrollInfo) {
                              if (scrollInfo.metrics.axis == Axis.vertical) {
                                // print("Scrollllllllllll");
                              }
                              return false;
                            },
                            child: _screens[selectedIndex])))
              ],
            )),
            bottomNavigationBar: Container(
              padding: EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: Colors.grey.shade300, width: 1),
                ),
              ),
              child: BottomNavigationbar(
                currentIndex: selectedIndex,
                onTap: (index) {
                  ref.read(bottomNavProvider.notifier).state = index;
                },
              ),
            ),
          ),
          if (loadingIndex != null)
            Container(
              color: Colors.black87.withOpacity(0.8),
              child: Center(child: SvgPicture.asset('assets/images/logo.svg')),
            ),
        ],
      ),
    );
  }
}
