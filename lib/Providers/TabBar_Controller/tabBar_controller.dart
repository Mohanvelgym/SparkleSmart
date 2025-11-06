// my_plan_tab_controller_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyPlanTabController extends StateNotifier<int> {
  MyPlanTabController() : super(0);

  void setTab(int index) => state = index;
  int get currentIndex => state;
}

final myPlanTabIndexProvider = StateNotifierProvider<MyPlanTabController, int>(
  (ref) => MyPlanTabController(),
);
