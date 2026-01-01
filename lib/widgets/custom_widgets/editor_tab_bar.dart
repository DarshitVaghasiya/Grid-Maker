import 'package:flutter/material.dart';

enum EditorTab {
  none,
  grid,
  color,
  text,
  border,
  ratio,
}

class EditorTabBar extends StatelessWidget {
  final EditorTab selectedTab;
  final ValueChanged<EditorTab> onTabChanged;

  const EditorTabBar({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _TabItem(
            icon: Icons.grid_view_outlined,
            label: "Grid",
            isSelected: selectedTab == EditorTab.grid,
            onTap: () => onTabChanged(EditorTab.grid),
          ),
          _TabItem(
            icon: Icons.color_lens_outlined,
            label: "Color",
            isSelected: selectedTab == EditorTab.color,
            onTap: () => onTabChanged(EditorTab.color),
          ),
          _TabItem(
            icon: Icons.text_fields_sharp,
            label: "Text",
            isSelected: selectedTab == EditorTab.text,
            onTap: () => onTabChanged(EditorTab.text),
          ),
          _TabItem(
            icon: Icons.crop_square_outlined,
            label: "Border",
            isSelected: selectedTab == EditorTab.border,
            onTap: () => onTabChanged(EditorTab.border),
          ),
          _TabItem(
            icon: Icons.aspect_ratio_outlined,
            label: "Ratio",
            isSelected: selectedTab == EditorTab.ratio,
            onTap: () => onTabChanged(EditorTab.ratio),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = Colors.deepPurple.shade300;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? activeColor.withOpacity(0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 26,
              color: isSelected ? activeColor : Colors.grey.shade600,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight:
                isSelected ? FontWeight.w600 : FontWeight.w600,
                color: isSelected
                    ? activeColor
                    : Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
