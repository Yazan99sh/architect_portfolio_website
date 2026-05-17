import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubmitButton extends StatefulWidget {
  final Function() onTap;

  SubmitButton(this.onTap);

  @override
  _SubmitButtonState createState() => _SubmitButtonState();
}

class _SubmitButtonState extends State<SubmitButton>
    with TickerProviderStateMixin {
  bool hover = false;
  late AnimationController _animationController;
  late Animation<double> _animationOpacity;
  late Animation<double> l;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: Duration(milliseconds: 1500));
    _animationController.repeat(reverse: true);
    _animationOpacity = Tween<double>(begin: 1.0, end: 0.1).animate(
        CurvedAnimation(
            parent: _animationController, curve: Curves.easeInOut));
    l = Tween<double>(begin: 0, end: 15).animate(CurvedAnimation(
        parent: _animationController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      onHover: (hov) {
        setState(() {
          hover = hov;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 150,
        height: 50,
        decoration: BoxDecoration(
          color: hover ? Colors.black : Colors.white,
          border: Border.all(
              color: Colors.black, width: 2.0, style: BorderStyle.solid),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Stack(
                children: [
                  Opacity(
                    opacity: _animationOpacity.value,
                    child: Padding(
                      padding: EdgeInsets.only(left: l.value),
                      child: Text(
                        'Submit',
                        style: GoogleFonts.cairo(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: hover
                                ? Colors.white.withValues(alpha: 0.5)
                                : Colors.black.withValues(alpha: 0.5)),
                        textScaler: TextScaler.noScaling,
                      ),
                    ),
                  ),
                  Text(
                    'Submit',
                    style: GoogleFonts.cairo(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: hover ? Colors.white : Colors.black),
                    textScaler: TextScaler.noScaling,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
