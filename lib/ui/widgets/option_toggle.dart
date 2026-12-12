import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

/// A row of options where one can be picked, like مفروش / غير مفروش.
class OptionToggle extends StatelessWidget {
  const OptionToggle({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  final List<String> options;
  final String? selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: mediumPadding,
      children: [
        for (final option in options)
          Expanded(child: _option(option, option == selected)),
      ],
    );
  }

  Widget _option(String option, bool isSelected) {
    return InkWell(
      onTap: () => onChanged(option),
      borderRadius: BorderRadius.circular(mediumRadius),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        alignment: Alignment.center,
        padding: const EdgeInsets.all(mediumPadding),
        decoration: BoxDecoration(
          color: isSelected ? pillColor : containerColor,
          borderRadius: BorderRadius.circular(mediumRadius),
          border: Border.all(color: isSelected ? primaryColor : borderColor),
        ),
        child: Text(
          option,
          style: TextStyle(
            fontSize: baseFontSize,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? primaryColor : secondaryTextColor,
          ),
        ),
      ),
    );
  }
}
