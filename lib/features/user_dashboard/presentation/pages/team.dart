import 'package:flutter/material.dart';
import '../widgets/shared/header.dart';
import '../widgets/shared/action_card.dart';
import '../widgets/team/status_chip.dart';
import '/features/user_dashboard/data/models/team_model.dart';

class TeamScreen extends StatelessWidget {
  const TeamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final members = MockTeamRepository.getTeamMembers();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TasksHeader(title: "Команда"),
        
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: const [
              StatusChip(label: "Всего", count: "17", color: Colors.teal, isSelected: true),
              StatusChip(label: "Работают", count: "5", color: Colors.green),
              StatusChip(label: "Пауза", count: "3", color: Colors.orange),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: members.map((member) => ActionCard(item: member)).toList(),
          ),
        ),
      ],
    );
  }
}