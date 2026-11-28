import 'package:flutter/material.dart';
import '../models/session_model.dart';

class SlotGridView extends StatelessWidget {
  final List<SlotModel> slots;
  final int? selectedSlotId;
  final ValueChanged<int> onSlotTapped;

  const SlotGridView({
    super.key,
    required this.slots,
    required this.selectedSlotId,
    required this.onSlotTapped,
  });

  static const Color _primaryPurple = Color(0xFF6B46C1);
  static const Color _availableColor = Color(0xFFDCE2EC);
  static const Color _blockedColor = Color(0xFFCBD5E1);
  static const Color _greenLegend = Color(0xFF10B981);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Heading
        const Text(
          'Select a Slot',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
            letterSpacing: -0.2,
          ),
        ),

        const SizedBox(height: 12),

        // Legend Row: Green - Available, Purple - Booked, Grey - Blocked
        Row(
          children: [
            _buildLegendItem(color: _greenLegend, label: 'Available'),
            const SizedBox(width: 16),
            _buildLegendItem(color: _primaryPurple, label: 'Booked'),
            const SizedBox(width: 16),
            _buildLegendItem(color: _blockedColor, label: 'Blocked'),
          ],
        ),

        const SizedBox(height: 16),

        // 6 Columns x 4 Rows Slots Card Container
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFFF1F5F9),
              width: 1,
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              const columns = 6;
              const spacing = 10.0;
              final slotWidth =
                  (constraints.maxWidth - (columns - 1) * spacing) / columns;
              final slotHeight = slotWidth * 0.95;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: slots.map((slot) {
                  final isSelected = selectedSlotId == slot.id;
                  final isBooked = slot.status == SlotStatus.booked;
                  final isBlocked = slot.status == SlotStatus.blocked;

                  Color slotColor;
                  if (isSelected || isBooked) {
                    slotColor = _primaryPurple;
                  } else if (isBlocked) {
                    slotColor = _blockedColor;
                  } else {
                    slotColor = _availableColor;
                  }

                  return InkWell(
                    onTap: (isBooked || isBlocked)
                        ? null
                        : () => onSlotTapped(slot.id),
                    borderRadius: BorderRadius.circular(10),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: slotWidth,
                      height: slotHeight,
                      decoration: BoxDecoration(
                        color: slotColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: _primaryPurple.withValues(alpha: 0.35),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem({
    required Color color,
    required String label,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: Color(0xFF475569),
          ),
        ),
      ],
    );
  }
}
