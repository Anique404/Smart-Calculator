import 'package:flutter/material.dart';

class Mybutton extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback? onpressed;
  const Mybutton({
    super.key,
    required this.title,
    this.color = const Color(0xFF212121),
    this.onpressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onpressed,
      child: Container(
        height: 80,
        width: 80,

        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Center(
          child: Text(
            title,
            style: TextStyle(color: Colors.white, fontSize: 27),
          ),
        ),
      ),
    );
  }
}
