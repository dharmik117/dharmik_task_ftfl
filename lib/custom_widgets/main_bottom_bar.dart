import 'package:flutter/material.dart';
import 'package:dharmik_task_ftfl/views/home_view.dart';
import 'package:dharmik_task_ftfl/views/chat_view.dart';

class MainBottomBar extends StatelessWidget {
  final int currentIndex;

  const MainBottomBar({super.key, this.currentIndex = 0});

  void _navigate(BuildContext context, int index) {
    if (index == currentIndex) return;
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const HomeView(),
          transitionDuration: Duration.zero,
        ),
      );
    } else if (index == 3) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const ChatView(),
          transitionDuration: Duration.zero,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              Icons.home_filled,
              'Home',
              currentIndex == 0,
              onTap: () => _navigate(context, 0),
            ),
            _buildNavItem(
              Icons.local_fire_department_outlined,
              'Date Now',
              currentIndex == 1,
            ),
            _buildNavItem(Icons.favorite_border, 'Admirers', currentIndex == 2),
            _buildNavItem(
              Icons.chat_bubble_outline,
              'Chat',
              currentIndex == 3,
              onTap: () => _navigate(context, 3),
            ),
            _buildNavItem(Icons.event_outlined, 'Events', currentIndex == 4),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String label,
    bool isSelected, {
    VoidCallback? onTap,
  }) {
    final color = isSelected ? Colors.pinkAccent : Colors.grey.shade600;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
