import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final String count;
  final Color color;
  final bool isSelected;

  const StatusChip({
    super.key,
    required this.label,
    required this.count,
    required this.color,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(isSelected ? 1.0 : 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            count,
            style: TextStyle(
              color: isSelected ? Colors.white : color,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}