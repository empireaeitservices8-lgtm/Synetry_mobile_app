import 'package:flutter/material.dart';
import '../models/home_model.dart';

class QuickAccessSection extends StatelessWidget {
  final List<QuickAccessItemModel> items;
  final ValueChanged<String>? onItemTap;

  const QuickAccessSection({
    super.key,
    required this.items,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: items.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: index < items.length - 1 ? 10.0 : 0.0,
            ),
            child: _QuickAccessCard(
              item: item,
              onTap: () => onItemTap?.call(item.title),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  final QuickAccessItemModel item;
  final VoidCallback? onTap;

  const _QuickAccessCard({
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon Container with Tinted Background
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: item.backgroundColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Icon(
                      item.icon,
                      size: 22,
                      color: item.iconColor,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Card Title
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
