import 'package:flutter/material.dart';

class DisButton extends StatefulWidget {
  final GestureTapCallback? onTap;
  final IconData? icon;
  final Color? color;
  DisButton({this.onTap, this.icon, this.color});

  @override
  _DisButtonState createState() => _DisButtonState();
}

class _DisButtonState extends State<DisButton> {
  var opacity = 0.3;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: InkWell(
        onHover: (hover) {
          if (hover) {
            setState(() {
              opacity = 0.8;
            });
          } else {
            setState(() {
              opacity = 0.3;
            });
          }
        },
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 500),
          width: 75,
          height: 75,
          decoration: BoxDecoration(
            color: widget.color == Colors.black54
                ? Colors.transparent
                : Colors.white.withValues(alpha: opacity),
          ),
          child: Center(
            child: Icon(
              widget.icon,
              color: widget.color == null ? Colors.black : widget.color,
              size: 35,
            ),
          ),
        ),
      ),
    );
  }
}
