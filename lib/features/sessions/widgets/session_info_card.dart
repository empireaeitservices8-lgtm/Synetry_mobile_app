import 'package:flutter/material.dart';
import '../models/session_model.dart';

class SessionInfoCard extends StatelessWidget {
  final LiveSessionModel session;

  const SessionInfoCard({
    super.key,
    required this.session,
  });

  static const Color _primaryPurple = Color(0xFF6B46C1);
  static const Color _iconGreen = Color(0xFF10B981);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Week Tag
        Text(
          session.weekTag,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: _primaryPurple,
            letterSpacing: 0.1,
          ),
        ),

        const SizedBox(height: 6),

        // Session Title
        Text(
          session.title,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F172A),
            letterSpacing: -0.3,
            height: 1.25,
          ),
        ),

        const SizedBox(height: 12),

        // Date and Time Row with Green Icons
        Row(
          children: [
            // Calendar icon + Date
            const Icon(
              Icons.calendar_today_outlined,
              size: 16,
              color: _iconGreen,
            ),
            const SizedBox(width: 6),
            Text(
              session.date,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF475569),
              ),
            ),

            const SizedBox(width: 18),

            // Clock icon + Time
            const Icon(
              Icons.access_time_rounded,
              size: 16,
              color: _iconGreen,
            ),
            const SizedBox(width: 6),
            Text(
              session.time,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF475569),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Seats Pill Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            session.seatsText,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
        ),
      ],
    );
  }
}
