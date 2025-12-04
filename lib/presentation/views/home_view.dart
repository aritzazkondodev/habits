import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:habits/config/common/app_dates.dart';
import 'package:habits/config/theme/app_colors.dart';
import 'package:habits/config/theme/app_text_styles.dart';
import 'package:habits/domain/entities/habit_log.dart';
import 'package:habits/presentation/widgets/habit_card.dart';
import 'package:habits/presentation/widgets/primary_icon_button.dart';
import 'package:habits/providers/storage/habits_provider.dart';
import 'package:intl/intl.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  HomeViewState createState() => HomeViewState();
}

class HomeViewState extends ConsumerState<HomeView> {
  bool isLoading = false;
  DateTime? selectedDay = DateTime.now();

  @override
  void initState() {
    super.initState();

    loadHabits();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void loadHabits() async {
    if (isLoading) return;

    isLoading = true;

    await ref
        .read(habitsProvider.notifier)
        .loadHabitLogsByDate(selectedDate: AppDates.getTodayUTC());

    isLoading = false;
  }

  List<DateTime> _currentWeekDays(DateTime now) {
    final monday = now.subtract(Duration(days: now.weekday - 1)); // Lunes=1
    return List.generate(
      7,
      (i) => DateTime(monday.year, monday.month, monday.day + i),
    );
  }

  Future<DateTime?> _selectCalendarDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    return picked;
  }

  @override
  Widget build(BuildContext context) {
    final List<HabitLog> habitLogs = ref.watch(habitsProvider);

    final now = DateTime.now();
    final week = _currentWeekDays(now);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //Botonera superior, calendario y ajustes
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //TODO: Fade animation should trigger every time selectedDay changes
                  Text(
                    DateFormat(
                      'dd/MM/yyy',
                    ).format(selectedDay ?? DateTime.now()),
                    style: AppTextStyles.headline3,
                  ).fadeInLeft(animate: true),
                  Row(
                    children: [
                      PrimaryIconButton(
                        icon: Icons.calendar_month_rounded,
                        onPressed: () async {
                          DateTime? selectedCalendarDate =
                              await _selectCalendarDate();

                          if (selectedCalendarDate != null) {
                            selectedDay = selectedCalendarDate;

                            ref
                                .read(habitsProvider.notifier)
                                .loadHabitLogsByDate(
                                  selectedDate: selectedCalendarDate,
                                );
                          }
                        },
                      ),
                      const SizedBox(width: 6),
                      PrimaryIconButton(
                        icon: Icons.settings,
                        onPressed: () {
                          print('Boton ajustes');
                        },
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 8),

              //Selector de dias de la semana
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (final day in week)
                    _DayPill(
                      day: day,
                      label: DateFormat(
                        'EEE',
                        'es_ES',
                      ).format(day), // Lunes, Martes, ...
                      isToday: DateUtils.isSameDay(day, now),
                      isSelected: DateUtils.isSameDay(day, selectedDay),
                      onTap: () {
                        setState(() {
                          if (!DateUtils.isSameDay(day, selectedDay)) {
                            selectedDay = day;

                            ref
                                .read(habitsProvider.notifier)
                                .loadHabitLogsByDate(selectedDate: day);
                          }
                        });
                      },
                    ),
                ],
              ),

              const SizedBox(height: 12),

              //Listado de habitos
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : habitLogs.isEmpty
                    ? const Center(child: Text('Añade tu primer habito'))
                    : ListView.builder(
                        physics: const ClampingScrollPhysics(),
                        itemCount: habitLogs.length,
                        padding: const EdgeInsets.only(bottom: 12),
                        itemBuilder: (BuildContext context, int index) {
                          final habitLog = habitLogs[index];
                          return HabitCard(
                            habitLog: habitLog,
                            onStatusChanged: (status) {
                              ref
                                  .read(habitsProvider.notifier)
                                  .updateLogHabitStatus(
                                    habitLog: habitLog,
                                    status: status,
                                  );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        shape: const ContinuousRectangleBorder(
          borderRadius: BorderRadiusGeometry.all(Radius.circular(45)),
        ),
        onPressed: () => context.push('/create'),
        tooltip: 'Add habit',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _DayPill extends StatelessWidget {
  const _DayPill({
    required this.day,
    required this.label,
    required this.isToday,
    required this.isSelected,
    this.onTap,
  });

  final DateTime day;
  final String label;
  final bool isToday;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isToday ? AppColors.primary : AppColors.weekDay;
    final dayTextColor = isToday ? AppColors.white : AppColors.weekDayText;
    final dayNumberTextColor = isToday
        ? AppColors.white
        : AppColors.weekDayNumber;
    final borderColor = isSelected ? AppColors.primary : Colors.transparent;

    final child = Container(
      width: 45,
      height: 50,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          style: BorderStyle.solid,
          color: borderColor,
          width: isSelected ? 2 : 0,
        ),
        boxShadow: isToday
            ? [
                BoxShadow(
                  blurRadius: 10,
                  spreadRadius: 0,
                  offset: const Offset(0, 2),
                  color: Colors.green.shade100,
                ),
              ]
            : const [],
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label[0].toUpperCase() + label.substring(1), // “Lun”
            style: TextStyle(
              fontSize: AppTextStyles.caption.fontSize,
              fontWeight: FontWeight.w600,
              color: dayTextColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            day.day.toString(),
            style: TextStyle(
              color: dayNumberTextColor,
              fontSize: AppTextStyles.caption.fontSize,
              fontWeight: FontWeight.w800,
            ),
          ), // tu contador/valor
        ],
      ),
    );

    // pequeño feedback táctil/visual
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: AnimatedScale(
        scale: 1.0,
        duration: const Duration(milliseconds: 150),
        child: child,
      ),
    );
  }
}
