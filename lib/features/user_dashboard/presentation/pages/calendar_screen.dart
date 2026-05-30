import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/mock_calendar_repo.dart';
import '../cubit/calendar_cubit.dart';
import '../cubit/calendar_state.dart';
import '../widgets/shared/header.dart';
import '../widgets/team/status_chip.dart';


class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CalendarCubit(MockCalendarRepository())..loadEvents(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TasksHeader(title: "Календарь"),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  children: const [
                    StatusChip(label: "Все", count: "17", color: Colors.blue),
                    SizedBox(width: 10),
                    StatusChip(label: "События", count: "5", color: Colors.green),
                    SizedBox(width: 10),
                    StatusChip(label: "Мероприятия", count: "12", color: Colors.orange),
                  ],
                ),
              ),
              BlocBuilder<CalendarCubit, CalendarState>(
                builder: (context, state) {
                  if (state is CalendarLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is CalendarLoaded) {
                    return Expanded(
                      child: ListView.builder(
                        itemCount: state.events.length,
                        itemBuilder: (context, index) {
                          final event = state.events[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(event.userAvatar),
                            ),
                            title: Text(event.title),
                            subtitle: Text("${event.time} • ${event.category}"),
                            trailing: Text("${event.progress}%"),
                          );
                        },
                      ),
                    );
                  } else if (state is CalendarError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
        ),

      ),
      ),
    );
  }
}
