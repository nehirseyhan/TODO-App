import 'package:flutter/material.dart';

class CoinCounterAction extends StatefulWidget {
  const CoinCounterAction({super.key, required this.coins});

  final int coins;

  @override
  State<CoinCounterAction> createState() => _CoinCounterActionState();
}

class _CoinCounterActionState extends State<CoinCounterAction>
    with SingleTickerProviderStateMixin {
  static const _gold = Color(0xFFFFC107);

  late final AnimationController _controller;
  late final Animation<double> _rotation;
  late final Animation<double> _jump;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _rotation = Tween<double>(begin: 0, end: 1).animate(curved);
    _jump = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -8)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -8, end: 0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 65,
      ),
    ]).animate(curved);
  }

  @override
  void didUpdateWidget(covariant CoinCounterAction oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.coins > oldWidget.coins) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _CoinBadgeBorderPainter(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, _jump.value),
                  child: Transform.rotate(
                    angle: _rotation.value * 6.283185307179586,
                    child: child,
                  ),
                );
              },
              child: const Icon(
                Icons.monetization_on,
                color: _gold,
                size: 18,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '${widget.coins}',
              style: const TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoinBadgeBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    if (size.width == 0 || size.height == 0) {
      return;
    }

    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final rect = Rect.fromLTWH(0.75, 0.75, size.width - 1.5, size.height - 1.5);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(999));
    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant _CoinBadgeBorderPainter oldDelegate) => false;
}