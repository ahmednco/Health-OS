import '../data/seed/seed_data.dart';
import '../domain/models/app_models.dart';

class ProgramEngine {
  static ProgramPhase phaseForWeek(int week) {
    if (week <= 4) return SeedData.phases[0];
    if (week <= 8) return SeedData.phases[1];
    if (week <= 12) return SeedData.phases[2];
    return SeedData.phases[3];
  }

  static WorkoutSession? workoutFor(DateTime date, WeekMode mode) {
    final weekday = date.weekday;
    if (mode == WeekMode.abort2) {
      if (weekday == DateTime.monday) return SeedData.upperA;
      if (weekday == DateTime.thursday) return SeedData.lowerB;
      return null;
    }
    if (mode == WeekMode.crunch3 || mode == WeekMode.founder) {
      if (weekday == DateTime.monday) return SeedData.upperA;
      if (weekday == DateTime.wednesday) return SeedData.lowerA;
      if (weekday == DateTime.friday) return SeedData.upperB;
      return null;
    }
    if (mode == WeekMode.emergency || mode == WeekMode.maintenance) {
      if (weekday == DateTime.monday) return SeedData.upperA;
      return null;
    }
    switch (weekday) {
      case DateTime.monday:
        return SeedData.upperA;
      case DateTime.tuesday:
        return SeedData.lowerA;
      case DateTime.thursday:
        return SeedData.upperB;
      case DateTime.friday:
        return SeedData.lowerB;
    }
    return null;
  }

  static int recoveryScore(DailyLog log) {
    var score = 100;
    if (log.sleepHours < 7) score -= 25;
    if (log.energy < 5) score -= 20;
    if (!log.proteinDone) score -= 15;
    if (log.waterMl < 3000) score -= 10;
    return score.clamp(0, 100).toInt();
  }

  static String readinessDecision(DailyLog log) {
    var flags = 0;
    if (log.sleepHours > 0 && log.sleepHours < 6.5) flags++;
    if (log.energy < 5) flags++;
    if (log.mood < 4) flags++;
    if (flags == 0) return 'Train as planned.';
    if (flags == 1) return 'Train as planned. Watch closely.';
    if (flags == 2) return 'Drop volume 40%, skip cardio, add protein, early bed.';
    return 'Skip lifting. Walk 20 min. Reassess tomorrow.';
  }
}
