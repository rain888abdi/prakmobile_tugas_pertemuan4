import 'package:flutter/material.dart';
import 'package:pertemuan4_raina_2306112/models/quest_model.dart';

class QuestWidget extends StatelessWidget {
  final QuestModel quest;

  const QuestWidget({super.key, required this.quest});

  Color _difficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return Colors.green;
      case 'medium':
        return Colors.orange;
      case 'hard':
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final difficultyColor = _difficultyColor(quest.difficulty);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(14),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withAlpha(20)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: difficultyColor.withAlpha(25),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.task_alt, color: difficultyColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quest.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text('Difficulty: ${quest.difficulty}'),
              ],
            ),
          ),
          Text(
            '${quest.reward} Gold',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
