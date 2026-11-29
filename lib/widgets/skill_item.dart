import 'package:flutter/material.dart';
import '../models/profile.dart';


class SkillItem extends StatelessWidget {
  final Skill skill;
  const SkillItem({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(skill.nama, style: Theme.of(context).textTheme.titleSmall),
              Text('${(skill.level * 100).round()}%', style: TextStyle(color: cs.secondary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: skill.level, minHeight: 10, color: cs.secondary, backgroundColor: cs.secondary.withOpacity(0.15)),
          ),
        ],
      ),
    );
  }
}
