import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData icon;
  final bool isSecondary;

  const AnimatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.icon,
    this.isSecondary = false,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isVerySmallScreen = screenWidth < 400;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isVerySmallScreen ? 20.0 : isSmallScreen ? 24.0 : 30.0,
            vertical: isSmallScreen ? 12.0 : 15.0,
          ),
          decoration: BoxDecoration(
            gradient: widget.isSecondary
                ? LinearGradient(
              colors: [
                Colors.white.withOpacity(0.1),
                Colors.white.withOpacity(0.05),
              ],
            )
                : LinearGradient(
              colors: [
                const Color(0xFF00C9FF),
                const Color(0xFF92FE9D),
              ],
            ),
            borderRadius: BorderRadius.circular(isSmallScreen ? 12.0 : 15.0),
            border: Border.all(
              color: widget.isSecondary
                  ? Colors.white.withOpacity(0.2)
                  : Colors.transparent,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.isSecondary
                    ? Colors.black.withOpacity(0.1)
                    : const Color(0xFF00C9FF).withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                widget.icon,
                color: widget.isSecondary ? Colors.white : Colors.black,
                size: isSmallScreen ? 18.0 : 20.0,
              ),
              SizedBox(width: isSmallScreen ? 8.0 : 10.0),
              Flexible(
                child: Text(
                  widget.text,
                  style: TextStyle(
                    fontSize: isVerySmallScreen
                        ? 14.0
                        : isSmallScreen
                        ? 16.0
                        : 18.0,
                    fontWeight: FontWeight.bold,
                    color: widget.isSecondary ? Colors.white : Colors.black,
                    fontFamily: 'Poppins',
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}