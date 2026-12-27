import 'package:flutter/material.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      child: Row(
        children: [
          const Text(
            'Facebook',
            style: TextStyle(
              color: Color(0xFF1877F2),
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          _icon(Icons.add),

          const SizedBox(width: 10),

          _icon(Icons.search),

          const SizedBox(width: 10),

          _icon(Icons.message),
        ],
      ),
    );
  }

  Widget _icon(IconData icon) {
    return Container(
      width: 35,
      height: 35,
      decoration: const BoxDecoration(
        color: Color(0xFFF0F2F5),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: Colors.black,
        size: 21,
      ),
    );
  }
}
