import 'package:flutter/material.dart';

class SizeBox extends StatelessWidget {
  const SizeBox({super.key, required this.size, required this.isSelected});

  final String size;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? Colors.black : Colors.grey.shade300,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: Center(
        child: Text(
          size,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.grey.shade500,
          ),
        ),
      ),
    );
  }
}
