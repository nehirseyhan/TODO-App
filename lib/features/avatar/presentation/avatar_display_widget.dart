import 'package:flutter/material.dart';

import '../../dashboard/models/user_stats_model.dart';

class AvatarDisplayWidget extends StatelessWidget {
  const AvatarDisplayWidget({
    super.key,
    required this.stats,
  });

  final UserStats stats;

  @override
  Widget build(BuildContext context) {
    final unlockedCount = stats.unlockedFurniture.length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Your Avatar',
          style: TextStyle(
            color: Color.fromARGB(255, 54, 9, 82),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Stack(
          alignment: Alignment.center,
          children: [
            _AvatarBase(
              bodyColor: const Color(0xFFFFB3A3),
              faceColor: const Color(0xFFFFF4E8),
              outlineColor: const Color(0xFF37145A).withValues(alpha: 0.16),
            ),
            Positioned(
              top: 16,
              child: _HeadPiece(
                icon: Icons.circle,
                color: const Color(0xFFB65C77),
              ),
            ),
            Positioned(
              top: 54,
              child: _FaceAccessory(
                icon: Icons.remove,
                color: const Color(0xFF4FC3F7),
              ),
            ),
            Positioned(
              bottom: 20,
              child: _TorsoPiece(
                accentColor: const Color(0xFFF2A68F),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          unlockedCount == 0
              ? 'No furniture purchased yet.'
              : '$unlockedCount furniture item(s) purchased.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color.fromARGB(255, 54, 9, 82).withValues(alpha: 0.72),
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

class _AvatarBase extends StatelessWidget {
  const _AvatarBase({
    required this.bodyColor,
    required this.faceColor,
    required this.outlineColor,
  });

  final Color bodyColor;
  final Color faceColor;
  final Color outlineColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 22,
            child: Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: faceColor,
                border: Border.all(color: outlineColor, width: 2),
              ),
            ),
          ),
          Positioned(
            top: 92,
            child: Container(
              width: 104,
              height: 116,
              decoration: BoxDecoration(
                color: bodyColor,
                borderRadius: BorderRadius.circular(52),
                border: Border.all(color: outlineColor, width: 2),
              ),
            ),
          ),
          Positioned(
            top: 86,
            child: Container(
              width: 110,
              height: 10,
              decoration: BoxDecoration(
                color: outlineColor,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeadPiece extends StatelessWidget {
  const _HeadPiece({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: 28, color: color);
  }
}

class _FaceAccessory extends StatelessWidget {
  const _FaceAccessory({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.36)),
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }
}

class _TorsoPiece extends StatelessWidget {
  const _TorsoPiece({required this.accentColor});

  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 86,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.42),
          width: 2,
        ),
      ),
      child: Icon(
        Icons.checkroom_outlined,
        color: accentColor.withValues(alpha: 0.9),
        size: 34,
      ),
    );
  }
}