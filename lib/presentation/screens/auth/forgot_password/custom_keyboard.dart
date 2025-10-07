import 'package:flutter/material.dart';

typedef OnKeyTap = void Function(String key);

class CustomKeyboard extends StatelessWidget {
  final OnKeyTap onKeyTap;
  final VoidCallback onBackspace;
  final double buttonSize;
  final TextStyle textStyle;
  final Color? keyColor;
  final Color? backspaceColor;

  const CustomKeyboard({
    Key? key,
    required this.onKeyTap,
    required this.onBackspace,
    this.buttonSize = 80,
    this.textStyle = const TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
    this.keyColor,
    this.backspaceColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final keys = ['1','2','3','4','5','6','7','8','9','*','0','⌫'];

    return SizedBox(
      width: double.infinity,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: keys.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.5,
        ),
        itemBuilder: (context, index) {
          final key = keys[index];
          final isBack = key == '⌫';
          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: isBack ? onBackspace : () => onKeyTap(key),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isBack
                      ? (backspaceColor ?? Colors.transparent)
                      : (keyColor ?? Colors.transparent),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: isBack
                    ? Icon(Icons.backspace_outlined, size: 24)
                    : Text(key, style: textStyle),
              ),
            ),
          );
        },
      ),
    );
  }
}