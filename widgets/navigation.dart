import 'package:flutter/material.dart';

class FacebookNavigation extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const FacebookNavigation({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<IconData> icons = const [
    Icons.home,
    Icons.ondemand_video,
    Icons.storefront_outlined,
    Icons.people_outline,
    Icons.notifications_none,
    Icons.account_circle_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(icons.length, (index) {
        return Expanded(
          child: InkWell(
            onTap: () => onTap(index),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selectedIndex == index
                        ? const Color(0xFF1877F2)
                        : Colors.transparent,
                    width: 3,
                  ),
                ),
              ),
              child: Icon(
                icons[index],
                color: selectedIndex == index
                    ? const Color(0xFF1877F2)
                    : Colors.grey.shade700,
                size: 25,
              ),
            ),
          ),
        );
      }),
    );
  }
}
