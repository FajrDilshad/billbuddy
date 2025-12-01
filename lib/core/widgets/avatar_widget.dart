import 'package:flutter/material.dart';

class AvatarCircle extends StatelessWidget {
  final String name;
  final double size;
  const AvatarCircle({required this.name, this.size = 48, Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final initials = name.trim().isEmpty ? "?" : name.trim().split(' ').map((e)=>e[0]).take(2).join();
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Colors.white24,
      child: Text(initials, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}
