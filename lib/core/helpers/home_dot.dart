import 'package:flutter/material.dart';

class HomeDot extends StatelessWidget {
  const HomeDot({super.key,this.isActive=false});

  final bool isActive;


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 10 : 8,
      height: isActive ? 10 : 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF5D5FEF) : Colors.grey.shade400,
        shape: BoxShape.circle,
      ),
    );
  }
}
