import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AnimatedCustomDropdownValue extends StatelessWidget {
  final String hintText;
  final List<String> options;
  final String? value;
  final void Function(String?) onChanged;

  const AnimatedCustomDropdownValue({
    super.key,
    required this.hintText,
    required this.options,
    required this.onChanged,
    this.value, // optional
  });

  @override
  Widget build(BuildContext context) {
    return CustomDropdown<String>(
      hintText: hintText,
      items: options,
      initialItem: value,
      onChanged: (newValue) {
        if (newValue != null) {
          onChanged(newValue);
        }
      },
      decoration: CustomDropdownDecoration(
        closedFillColor: context.colors.greyShade,
        expandedFillColor: context.colors.greyShade,
        closedSuffixIcon: Icon(
          Icons.keyboard_arrow_down,
          color: context.colors.scrim,
        ),
        expandedSuffixIcon: Icon(
          Icons.keyboard_arrow_up,
          color: context.colors.scrim,
        ),
        closedShadow: [
          BoxShadow(
            offset: Offset(0, 4),
            color: context.colors.grey100!,
            blurRadius: 8,
          ),
        ],
        listItemDecoration: ListItemDecoration(
          selectedColor: context.colors.grey200,
          highlightColor: context.colors.grey300,
        ),
      ),
    );
  }
}
