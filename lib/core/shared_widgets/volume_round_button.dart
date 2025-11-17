import 'package:flutter/material.dart';

class VolumeRoundButton extends StatefulWidget {
  const VolumeRoundButton({
    super.key,
    required Widget child,
    this.color = Colors.blueGrey,
    this.backgroundColor = Colors.transparent,
    this.active = true,
    this.radius = 96,
  }) : curretn = child;
  final double radius;
  final Widget curretn;
  final Color color;
  final Color backgroundColor;
  final bool active;

  @override
  State<VolumeRoundButton> createState() => _MyRoundButtonState();
}

class _MyRoundButtonState extends State<VolumeRoundButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (_) => setState(() => isPressed = true),
      onTapDown: (_) => setState(() => isPressed = true),
      onTapCancel: () => setState(() => isPressed = false),
      child: Container(
        width: widget.radius,
        height: widget.radius,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.backgroundColor,
          border: Border(
            top: BorderSide(
              color: widget.color,
              width: isPressed && widget.active ? 8 : 4,
            ),
            left: BorderSide(color: widget.color, width: 4),
            right: BorderSide(color: widget.color, width: 4),
            bottom: BorderSide(
              color: widget.color,
              width: isPressed && widget.active ? 4 : 8,
            ),
          ),
        ),
        child: widget.curretn,
      ),
    );
  }
}
