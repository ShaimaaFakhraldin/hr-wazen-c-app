import 'package:flutter/material.dart';
class CompanyTile extends StatelessWidget {
  final String name;
  final bool isSelected;

  const CompanyTile({required this.name, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isSelected ? const Color(0xFF00D7B4) : Colors.grey[200]!,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Checkmark Icon Container
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF00D7B4) : Colors.grey[200],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              isSelected ? Icons.verified : null,
              color: Colors.white,
              size: 20,
            ),
          ),
          // Company Label
          Text(
            name,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? Colors.black : Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }
}