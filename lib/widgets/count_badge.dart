import 'package:flutter/material.dart';
import 'package:vanter/app_colors.dart';

class CountBadge extends StatelessWidget {
  final bool isSelected;
  final int count;
  const new({super.key, required this.isSelected, required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 20, minWidth: 20),
      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.secondary : Colors.grey.shade400,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        "$count ",
        style: TextStyle(
          fontSize: 11,
          color: isSelected ? Colors.white : Colors.grey.shade600,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
