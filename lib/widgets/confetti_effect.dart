import 'dart:math';

import 'package:flutter/material.dart';

class ConfettiEffect extends StatefulWidget {
  const ConfettiEffect({super.key});

  @override
  State<ConfettiEffect> createState() => _ConfettiEffectState();
}

class _ConfettiEffectState extends State<ConfettiEffect>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        child: Stack(
          children: List.generate(
            40,
                (index) => Positioned(
              top: -50,
              left: index * MediaQuery.of(context).size.width / 20,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final rotation = _controller.value * 10;
                  final fallDistance = _controller.value * MediaQuery.of(context).size.height;
                  final horizontalDrift = sin(_controller.value * 10 + index) * 50;

                  return Transform.translate(
                    offset: Offset(
                      horizontalDrift,
                      fallDistance,
                    ),
                    child: Transform.rotate(
                      angle: rotation,
                      child: Container(
                        width: 12 + (index % 3) * 4,
                        height: 12 + (index % 3) * 4,
                        decoration: BoxDecoration(
                          color: _getColor(index),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getColor(int index) {
    final colors = [
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.yellow,
      Colors.purple,
      Colors.orange,
      Colors.pink,
    ];
    return colors[index % colors.length];
  }
}