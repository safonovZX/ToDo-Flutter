import 'package:flutter/material.dart';
import '../widgets/shared/header.dart';
import '../widgets/shared/action_card.dart';
import '../widgets/team/status_chip.dart';
import '../../data/repositories/mock_calendar_repo.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = MockCalendarRepository.getEvents();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TasksHeader(title: "Календарь"),
        
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: const [
              StatusChip(label: "Задачи", count: "17", color: Colors.cyan, isSelected: true),
              StatusChip(label: "События", count: "5", color: Colors.green),
              StatusChip(label: "Мероприятия", count: "2", color: Colors.amber),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: events.map((event) => ActionCard(item: event)).toList(),
          ),
        ),
      ],
    );
  }
}