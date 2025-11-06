import 'package:flutter/material.dart';

class RequiredFieldLabel extends StatelessWidget {
  final String label;
  final TextStyle? style;

  const RequiredFieldLabel({
    super.key,
    required this.label,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            label,
            style: style,
          ),
          Text(
            " *",
            style: style?.copyWith(color: Colors.red) ??
                const TextStyle(color: Colors.red),
          ),
        ],
      ),
    );
  }
}
