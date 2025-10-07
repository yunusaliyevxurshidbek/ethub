import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:animated_custom_dropdown/custom_dropdown.dart';

class CustomDropDownBorder extends StatefulWidget {
  final String hintText;
  final List<String> options;
  final void Function(String?) onChanged;

  const CustomDropDownBorder({
    super.key,
    required this.hintText,
    required this.options,
    required this.onChanged,
  });

  @override
  State<CustomDropDownBorder> createState() => _CustomDropDownBorderState();
}

class _CustomDropDownBorderState extends State<CustomDropDownBorder> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return CustomDropdown<String>(
      hintText: widget.hintText,
      items: widget.options,
      initialItem: selectedValue,
      onChanged: (value) {
        if (value != null) {
          setState(() {
            selectedValue = value;
          });
          widget.onChanged(value);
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
        closedBorder: Border.all(
          color: selectedValue != null
              ? context.colors.primary
              : Colors.transparent,
          width: 1,
        ),
      ),
    );
  }
}


