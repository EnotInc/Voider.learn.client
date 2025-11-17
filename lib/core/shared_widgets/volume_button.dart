import 'package:flutter/material.dart';

class VolumeButton extends StatefulWidget {
  const VolumeButton({
    super.key,
    required Widget child,
    this.color = Colors.blueGrey,
    this.disableColor = Colors.grey,
    this.backgroudColor = Colors.transparent,
    this.active = true,
  }) : curretn = child;
  final Widget curretn;
  final Color color;
  final Color disableColor;
  final Color backgroudColor;
  final bool active;

  @override
  State<VolumeButton> createState() => _MyRoundButtonState();
}

class _MyRoundButtonState extends State<VolumeButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (_) => setState(() => isPressed = true),
      onTapDown: (_) => setState(() => isPressed = true),
      onTapCancel: () => setState(() => isPressed = false),
      child: Container(
        decoration: BoxDecoration(
          color: widget.backgroudColor,
          borderRadius: BorderRadius.circular(20),
          border: Border(
            top: BorderSide(
              color: widget.active ? widget.color : widget.disableColor,
              width: isPressed && widget.active ? 6 : 2,
            ),
            left: BorderSide(
              color: widget.active ? widget.color : widget.disableColor,
              width: 2,
            ),
            right: BorderSide(
              color: widget.active ? widget.color : widget.disableColor,
              width: 2,
            ),
            bottom: BorderSide(
              color: widget.active ? widget.color : widget.disableColor,
              width: isPressed && widget.active ? 2 : 6,
            ),
          ),
        ),
        child: widget.curretn,
      ),
    );
  }
}
