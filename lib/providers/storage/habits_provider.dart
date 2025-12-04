import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habits/config/common/enums.dart';
import 'package:habits/domain/entities/habit.dart';
import 'package:habits/domain/repositories/local_storage_repository.dart';
import 'package:habits/providers/storage/local_storage_provider.dart';

final habitsProvider =
    StateNotifierProvider<StorageHabitsNotifier, Map<int, Habit>>((ref) {
      final localStorageRepository = ref.watch(localStorageRepositoryProvider);
      return StorageHabitsNotifier(
        localStorageRepository: localStorageRepository,
      );
    });

class StorageHabitsNotifier extends StateNotifier<Map<int, Habit>> {
  final LocalStorageRepository localStorageRepository;

  StorageHabitsNotifier({required this.localStorageRepository}) : super({});

  Future<List<Habit>> loadHabits() async {
    final habits = await localStorageRepository.loadHabits();

    final tempHabitsMap = <int, Habit>{};

    for (final Habit habit in habits) {
      tempHabitsMap[habit.id] = habit;
    }

    state = {...state, ...tempHabitsMap};

    return habits;
  }

  Future<void> createHabit(Habit habit) async {
    await localStorageRepository.createHabit(habit);
    await loadHabits();
  }

  Future<void> logHabitStatus({
    required Habit habit,
    required HabitStatus status,
    DateTime? date,
  }) async {
    await localStorageRepository.saveHabitLog(
      habit: habit,
      status: status,
      date: date,
    );
  }
}
