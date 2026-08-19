import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class AppTabs extends StatelessWidget {
  final Color color;
  final String text;
  const AppTabs({Key? key, required this.color, required this.text})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 50,
      // ignore: sort_child_properties_last
      child: Text(this.text, style: TextStyle(color: Colors.white, fontSize: 20)),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: this.color,
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 7,
            offset: Offset(0, 0),
          ),
        ],
      ),
    );
  }
}
