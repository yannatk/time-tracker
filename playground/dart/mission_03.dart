/*
 * Mission 03 - Time Tracker
 * Add multiple sessions registration and calculate total revenue
 */

import 'dart:io';

void main() {
  print('TIME TRACKER - V0.3.0');
  print('REGISTER WORK SESSIONS');

  const minutesPerHour = 60;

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
  final int totalSessionsDurationMinutes = sessionDurationsMinutes.reduce(
    (total, sessionDuration) => total + sessionDuration,
  );
  final int totalBreakDurationMinutes = breakDurationsMinutes.reduce(
    (total, breakDuration) => total + breakDuration,
  );
  final double averageSessionDurationMinutes =
      totalSessionsDurationMinutes / sessionDurationsMinutes.length;

  final int billableMinutes =
      totalSessionsDurationMinutes - totalBreakDurationMinutes;

  final double billableHours = billableMinutes / minutesPerHour;
  final int billableWholeHours = billableMinutes ~/ minutesPerHour;
  final int remainingMinutes = billableMinutes % minutesPerHour;
  final double dailyRevenue = hourlyRate * billableHours;

  final bool isDailyGoalReached = billableHours >= dailyGoalHours;
  final bool isOvertime = billableHours > dailyGoalHours;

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
  print('Billable duration -> $billableWholeHours h $remainingMinutes min');
  print('Average session duration -> $averageSessionDurationMinutes min');
  print('Hourly rate -> ${hourlyRate.toStringAsFixed(2)} €');
  print('Daily goal reached -> $isDailyGoalReached');
  print('Overtime -> $isOvertime');
  print(
    '___________________________________________________________________________',
  );
  print('Total revenue -> ${dailyRevenue.toStringAsFixed(2)} €');
}
