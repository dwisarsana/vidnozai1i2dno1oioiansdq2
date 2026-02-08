import 'package:flutter/material.dart';
import 'style_tile.dart';

class StyleGrid extends StatelessWidget {
  final List<String> styles; // List of style names/labels
  final String? selectedStyle;
  final ValueChanged<String> onSelect;

  const StyleGrid({
    Key? key,
    required this.styles,
    this.selectedStyle,
    required this.onSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      itemCount: styles.length,
      itemBuilder: (context, index) {
        final style = styles[index];
        return StyleTile(
          label: style,
          imageUrl: '', // Placeholder
          isSelected: style == selectedStyle,
          onTap: () => onSelect(style),
        );
      },
    );
  }
}
