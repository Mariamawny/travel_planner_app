import 'package:flutter/material.dart';

class PlaneLogo extends StatelessWidget {
  final double size;
  const PlaneLogo({super.key, this.size = 88});

  static const imageUrl =
      'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?auto=format&fit=crop&w=400&q=80';

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: ClipOval(
      child: Image.network(
        imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => const ColoredBox(
          color: Color(0xFFDFF4FF),
          child: Icon(Icons.flight, color: Color(0xFF63C6EC)),
        ),
      ),
    ),
  );
}
