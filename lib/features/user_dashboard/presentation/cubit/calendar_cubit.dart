import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/calendar_repository.dart';
import 'calendar_state.dart';

class CalendarCubit extends Cubit<CalendarState> {
  final CalendarRepository repository;

  CalendarCubit(this.repository) : super(CalendarInitial());

  Future<void> loadEvents() async {
    emit(CalendarLoading());
    try {
      final events = await repository.getEvents();
      emit(CalendarLoaded(events));
    } catch (e) {
      emit(CalendarError('Ошибка загрузки'));
    }
  }
}