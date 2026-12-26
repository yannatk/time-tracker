/*
 * Mission 05 - Time Tracker
 * Functions and billing calculation engine
 */

import 'dart:io';

const int minutesPerHour = 60;
double minutesToHours(int minutes) {
  return minutes / minutesPerHour;
}

int calculateTotalDuration({required List<int> durations}) {
  if (durations.isEmpty) {
    return 0;
  }
  return durations.reduce((total, duration) => total + duration);
}

int calculateBillableMinutes({
  required List<int> sessionDurations,
  List<int> breakDurations = const [],
}) {
  final int totalSessionDuration = calculateTotalDuration(
    durations: sessionDurations,
  );
  final int totalBreakDuration = calculateTotalDuration(
    durations: breakDurations,
  );
  return totalSessionDuration - totalBreakDuration;
}

double calculateAverageSessionDuration({required List<int> sessionDurations}) {
  if (sessionDurations.isEmpty) {
    return 0.0;
  }

  final int totalSessionDuration = calculateTotalDuration(
    durations: sessionDurations,
  );

  return totalSessionDuration / sessionDurations.length;
}

double calculateRevenue({
  required double hourlyRate,
  required int billableMinutes,
}) {
  final double billableHours = minutesToHours(billableMinutes);
  return hourlyRate * billableHours;
}

bool hasReachedDailyGoal({
  required double dailyGoalHours,
  required int billableMinutes,
}) {
  final double billableHours = minutesToHours(billableMinutes);
  return billableHours >= dailyGoalHours;
}

bool isOvertime({
  required double dailyGoalHours,
  required int billableMinutes,
}) {
  final double billableHours = minutesToHours(billableMinutes);
  return billableHours > dailyGoalHours;
}

String formatDuration({required int totalMinutes}) {
  final int hours = totalMinutes ~/ minutesPerHour;
  final int minutes = totalMinutes % minutesPerHour;
  return '$hours h $minutes min';
}

void main() {
  print('TIME TRACKER - V0.5.0');
  print('REGISTER WORK SESSIONS');

  stdout.write('Client name: ');
  final String? clientName = stdin.readLineSync();
  if (clientName == null || clientName.trim().isEmpty) {
    print('Invalid client name');
    return;
  }

  stdout.write('Project name: ');
  final String? projectName = stdin.readLineSync();
  if (projectName == null || projectName.trim().isEmpty) {
    print('Invalid project name');
    return;
  }

  stdout.write('Hourly rate (€): ');
  final String? inputHourlyRate = stdin.readLineSync();
  if (inputHourlyRate == null) {
    print('Invalid hourly rate');
    return;
  }
  final double? hourlyRate = double.tryParse(inputHourlyRate);
  if (hourlyRate == null) {
    print('Invalid hourly rate');
    return;
  }
  if (hourlyRate <= 0 || !hourlyRate.isFinite) {
    print('Enter a positive and finite hourly rate');
    return;
  }

  stdout.write('Daily goal (h): ');
  final String? inputDailyGoalHours = stdin.readLineSync();
  if (inputDailyGoalHours == null) {
    print('Invalid daily goal');
    return;
  }
  final double? dailyGoalHours = double.tryParse(inputDailyGoalHours);
  if (dailyGoalHours == null) {
    print('Invalid daily goal');
    return;
  }
  if (dailyGoalHours <= 0 || !dailyGoalHours.isFinite) {
    print('Enter a positive and finite daily goal value');
    return;
  }

  final List<int> sessionDurationsMinutes = [];
  final List<int> breakDurationsMinutes = [];
  String? registerAnotherSessionInput = 'y';

  do {
    print(
      '___________________________________________________________________________',
    );
    print('SESSION #${sessionDurationsMinutes.length + 1}');
    stdout.write('Session duration (min): ');
    final String? inputSessionDurationMinutes = stdin.readLineSync();
    if (inputSessionDurationMinutes == null) {
      print('End of input.');
      break;
    }

    final int? sessionDurationMinutes = int.tryParse(
      inputSessionDurationMinutes,
    );

    if (sessionDurationMinutes == null) {
      print('Invalid session duration');
      continue;
    }
    if (sessionDurationMinutes <= 0) {
      print('Enter positive session duration');
      continue;
    }

    stdout.write('Break duration (min): ');
    final String? inputBreakDurationMinutes = stdin.readLineSync();
    if (inputBreakDurationMinutes == null) {
      print('Break duration is null. Invalid break duration');
      break;
    }

    int breakDurationMinutes = 0;

    if (inputBreakDurationMinutes.trim().isNotEmpty) {
      final int? parsedBreakDurationMinutes = int.tryParse(
        inputBreakDurationMinutes,
      );

      if (parsedBreakDurationMinutes == null) {
        print('Invalid break duration');
        continue;
      }
      if (parsedBreakDurationMinutes < 0) {
        print('Enter a positive break duration');
        continue;
      }
      if (parsedBreakDurationMinutes > sessionDurationMinutes) {
        print('Break duration cannot be greater than session duration');
        continue;
      }
      breakDurationMinutes = parsedBreakDurationMinutes;
    }
    sessionDurationsMinutes.add(sessionDurationMinutes);
    breakDurationsMinutes.add(breakDurationMinutes);

    print('Session registered successfully.');

    do {
      stdout.write('Register another session? (y/n): ');
      registerAnotherSessionInput = stdin.readLineSync()?.trim().toLowerCase();
      if (registerAnotherSessionInput == null) {
        print('End of input.');
        break;
      }

      if (registerAnotherSessionInput != 'y' &&
          registerAnotherSessionInput != 'n') {
        print('Invalid input. Please enter y or n.');
      }
    } while (registerAnotherSessionInput != 'y' &&
        registerAnotherSessionInput != 'n');
  } while (registerAnotherSessionInput == 'y');

  if (sessionDurationsMinutes.isEmpty || breakDurationsMinutes.isEmpty) {
    print('No sessions registered.');
    return;
  }
  final int totalSessionsDurationMinutes = calculateTotalDuration(
    durations: sessionDurationsMinutes,
  );
  final int totalBreakDurationMinutes = calculateTotalDuration(
    durations: breakDurationsMinutes,
  );
  final double averageSessionDurationMinutes = calculateAverageSessionDuration(
    sessionDurations: sessionDurationsMinutes,
  );

  final int billableMinutes = calculateBillableMinutes(
    sessionDurations: sessionDurationsMinutes,
    breakDurations: breakDurationsMinutes,
  );

  final double dailyRevenue = calculateRevenue(
    hourlyRate: hourlyRate,
    billableMinutes: billableMinutes,
  );

  final bool isDailyGoalReached = hasReachedDailyGoal(
    dailyGoalHours: dailyGoalHours,
    billableMinutes: billableMinutes,
  );

  print(
    '___________________________________________________________________________',
  );
  print('DAILY WORK SUMMARY');
  for (int i = 0; i < sessionDurationsMinutes.length; i++) {
    final int billableSessionMinutes =
        sessionDurationsMinutes[i] - breakDurationsMinutes[i];
    print('Session #${i + 1} -> $billableSessionMinutes billable min');
  }
  print(
    '___________________________________________________________________________',
  );
  print('Client -> $clientName');
  print('Project -> $projectName');
  print('Sessions -> ${sessionDurationsMinutes.length}');
  print('Total duration -> $totalSessionsDurationMinutes min');
  print('Break duration -> $totalBreakDurationMinutes min');
  print(
    'Billable duration ->  ${formatDuration(totalMinutes: billableMinutes)}',
  );
  print('Average session duration -> $averageSessionDurationMinutes min');
  print('Hourly rate -> ${hourlyRate.toStringAsFixed(2)} €');
  print('Daily goal reached -> $isDailyGoalReached');
  print(
    'Overtime -> ${isOvertime(dailyGoalHours: dailyGoalHours, billableMinutes: billableMinutes)}',
  );
  print(
    '___________________________________________________________________________',
  );
  print('Total revenue -> ${dailyRevenue.toStringAsFixed(2)} €');
}
