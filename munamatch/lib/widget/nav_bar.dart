import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNavBar({super.key, required this.currentIndex});

  void _onItemTapped(BuildContext context, int index) {
    if (index == currentIndex) return; // Avoid reloading the same tab

    switch (index) {
      case 0:
        context.go('/profile_card');
        break;
      case 1:
        context.go('/explore_screen');
        break;
      case 2:
        context.go('/munaSocial');
        break;
      case 3:
        context.go('/chat');
        break;
      case 4:
        context.go('/menu');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.background,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavItem(context, 'lib/assets/icons/ring.svg', "card", 0, theme),
          _buildNavItem(
            context,
            'lib/assets/icons/heart.svg',
            "explore",
            1,
            theme,
          ),
          _buildNavItem(
            context,
            'lib/assets/icons/globe.svg',
            "Muna Social",
            2,
            theme,
          ),
          _buildNavItem(
            context,
            'lib/assets/icons/comment.svg',
            "Chat",
            3,
            theme,
          ),
          _buildNavItem(
            context,
            'lib/assets/icons/profile.svg',
            "Menu",
            4,
            theme,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    String iconPath,
    String label,
    int index,
    ThemeData theme,
  ) {
    final bool isSelected = index == currentIndex;
    final color = isSelected ? theme.colorScheme.primary : Colors.grey;

    return GestureDetector(
      onTap: () => _onItemTapped(context, index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(iconPath, height: 22, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
