enum WeekMode { standard4, crunch3, abort2, founder, emergency, maintenance }

class ProgramPhase {
  const ProgramPhase({
    required this.name,
    required this.weeks,
    required this.focus,
    required this.volume,
    required this.rir,
    required this.calories,
    required this.notes,
  });

  final String name;
  final String weeks;
  final String focus;
  final String volume;
  final String rir;
  final String calories;
  final String notes;
}

class Exercise {
  const Exercise({
    required this.slot,
    required this.name,
    required this.prescription,
    required this.rir,
    required this.rest,
    required this.tempo,
    this.phaseOneSub,
    this.substitution,
    this.notes,
  });

  final String slot;
  final String name;
  final String prescription;
  final String rir;
  final String rest;
  final String tempo;
  final String? phaseOneSub;
  final String? substitution;
  final String? notes;
}

class WorkoutSession {
  const WorkoutSession({
    required this.name,
    required this.day,
    required this.focus,
    required this.duration,
    required this.exercises,
  });

  final String name;
  final String day;
  final String focus;
  final String duration;
  final List<Exercise> exercises;
}

class MealOption {
  const MealOption({
    required this.meal,
    required this.name,
    required this.items,
    required this.protein,
    this.notes,
  });

  final String meal;
  final String name;
  final List<String> items;
  final String protein;
  final String? notes;
}

class HabitItem {
  const HabitItem({required this.group, required this.title, required this.detail});

  final String group;
  final String title;
  final String detail;
}

class RuleCard {
  const RuleCard({
    required this.category,
    required this.title,
    required this.body,
    required this.priority,
  });

  final String category;
  final String title;
  final String body;
  final int priority;
}

class PlannerBlock {
  const PlannerBlock({required this.time, required this.title, required this.detail});

  final String time;
  final String title;
  final String detail;
}

class DailyLog {
  const DailyLog({
    required this.dateKey,
    this.sleepHours = 0,
    this.energy = 5,
    this.mood = 5,
    this.proteinDone = false,
    this.trained = false,
    this.waterMl = 0,
    this.calories = 0,
    this.notes = '',
  });

  final String dateKey;
  final double sleepHours;
  final int energy;
  final int mood;
  final bool proteinDone;
  final bool trained;
  final int waterMl;
  final int calories;
  final String notes;

  Map<String, dynamic> toMap() => {
        'dateKey': dateKey,
        'sleepHours': sleepHours,
        'energy': energy,
        'mood': mood,
        'proteinDone': proteinDone,
        'trained': trained,
        'waterMl': waterMl,
        'calories': calories,
        'notes': notes,
      };

  factory DailyLog.fromMap(Map<dynamic, dynamic> map) => DailyLog(
        dateKey: map['dateKey'] as String,
        sleepHours: (map['sleepHours'] as num? ?? 0).toDouble(),
        energy: map['energy'] as int? ?? 5,
        mood: map['mood'] as int? ?? 5,
        proteinDone: map['proteinDone'] as bool? ?? false,
        trained: map['trained'] as bool? ?? false,
        waterMl: map['waterMl'] as int? ?? 0,
        calories: map['calories'] as int? ?? 0,
        notes: map['notes'] as String? ?? '',
      );
}

class AppSettings {
  const AppSettings({
    required this.programStartIso,
    this.programLengthWeeks = 16,
    this.weekMode = WeekMode.standard4,
    this.darkMode = true,
    this.units = 'metric',
  });

  final String programStartIso;
  final int programLengthWeeks;
  final WeekMode weekMode;
  final bool darkMode;
  final String units;

  Map<String, dynamic> toMap() => {
        'programStartIso': programStartIso,
        'programLengthWeeks': programLengthWeeks,
        'weekMode': weekMode.name,
        'darkMode': darkMode,
        'units': units,
      };

  factory AppSettings.fromMap(Map<dynamic, dynamic> map) => AppSettings(
        programStartIso: map['programStartIso'] as String,
        programLengthWeeks: map['programLengthWeeks'] as int? ?? 16,
        weekMode: WeekMode.values.firstWhere(
          (mode) => mode.name == map['weekMode'],
          orElse: () => WeekMode.standard4,
        ),
        darkMode: map['darkMode'] as bool? ?? true,
        units: map['units'] as String? ?? 'metric',
      );
}
