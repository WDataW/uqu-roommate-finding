
import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class GenderSelector extends StatelessWidget {
  const GenderSelector({
    super.key,
    required this.selectedGender,
    required this.onChanged,
  });

  final String selectedGender;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFECEEF2),
        borderRadius: BorderRadius.circular(mediumRadius),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          _buildOption('ذكور'),
          _buildOption('إناث'),
        ],
      ),
    );
  }

  Widget _buildOption(String gender) {
    final isSelected = selectedGender == gender;

    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(gender),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(smallRadius),
          ),
          child: Text(
            gender,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isSelected ? primaryColor : textColor,
            ),
          ),
        ),
      ),
    );
  }
}
