import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/theme.dart';

class BottomNavigationbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigationbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const Color selectedColor = Colors.blueAccent;
  static const Color unselectedColor = Colors.grey;

  static const List<Map<String, String>> _navItems = [
    {'icon': 'assets/icons/home_icon.svg', 'label': 'Home'},
    {'icon': 'assets/icons/scheme_icon.svg', 'label': 'Scheme'},
    {'icon': 'assets/icons/myplan_icon.svg', 'label': 'My Plan'},
    {'icon': 'assets/icons/chitscheme_icon.svg', 'label': 'Chit Scheme'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _navItems.asMap().entries.map((entry) {
            int index = entry.key;
            String iconPath = entry.value['icon']!;
            String label = entry.value['label']!;
            bool isSelected = currentIndex == index;
      
            return GestureDetector(
              onTap: () => onTap(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? selectedColor.withOpacity(0.3)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: isSelected
                    ? Row(
                        children: [
                          SvgPicture.asset(
                            iconPath,
                            height: 24,
                            width: 24,
                            colorFilter: const ColorFilter.mode(
                                selectedColor, BlendMode.srcIn),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            label,
                            style:
                                AppTheme.bodyTitle.copyWith(color: selectedColor),
                          ),
                        ],
                      )
                    : SvgPicture.asset(
                        iconPath,
                        height: 24,
                        width: 24,
                        colorFilter: const ColorFilter.mode(
                            unselectedColor, BlendMode.srcIn),
                      ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
