import 'package:flutter/material.dart';

class PriceRow extends StatelessWidget {
  final String title;
  final String amount;
  final bool isBold;

  const PriceRow({
    super.key,
    required this.title,
    required this.amount,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: (isBold ? textTheme.titleMedium : textTheme.bodyMedium)
                ?.copyWith(
                  fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
                ),
          ),
          Text(
            amount,
            style: (isBold ? textTheme.titleMedium : textTheme.bodyMedium)
                ?.copyWith(
                  fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
