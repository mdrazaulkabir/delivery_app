import 'package:flutter/material.dart';
class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const CategoryItem(
      {super.key, required this.icon, required this.label, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
       margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.orange.shade100 : Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: isActive ? Colors.orange : Colors.greenAccent),
          const SizedBox(width: 6),
          Text(label,
              style: TextStyle(
                  color: isActive ? Colors.orange : Colors.black,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}