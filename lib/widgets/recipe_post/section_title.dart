import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String titleText;
  const SectionTitle({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        titleText,
        maxLines: 1,
        style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor),
      ),
    );
  }
}
