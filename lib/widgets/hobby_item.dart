import 'package:flutter/material.dart';
import '../models/profile.dart';

class HobbyItem extends StatelessWidget {
  final Hobi hobi;
  const HobbyItem({super.key, required this.hobi});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [cs.primary, cs.primary.withOpacity(0.7)]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(hobi.icon, color: cs.onPrimary, size: 32),
          const SizedBox(height: 6),
          Text(hobi.nama, style: TextStyle(color: cs.onPrimary, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
