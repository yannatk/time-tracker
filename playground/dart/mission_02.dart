/*
 * Mission 02 - Time Tracker
 * Daily Work Summary with User Input
 * This program calculates the total billable hours and revenue for a day of work.
 * It prompts the user for client name, project name, session duration, break duration,
 * hourly rate, and daily goal. It then calculates the billable hours, daily revenue,
 * and whether the daily goal has been reached or if there is overtime.
 */

import 'dart:io';

void main() {
  print('TIME TRACKER - V0.2.0');
  print('REGISTER WORK SESSION');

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

  stdout.write('Session duration (min): ');
  final String? inputSessionDurationMinutes = stdin.readLineSync();
  if (inputSessionDurationMinutes == null) {
    print('Invalid session duration');
    return;
  }

  final int? sessionDurationMinutes = int.tryParse(inputSessionDurationMinutes);

  if (sessionDurationMinutes == null) {
    print('Invalid session duration');
    return;
  }
  if (sessionDurationMinutes <= 0) {
    print('Enter positive session duration');
    return;
  }

  stdout.write('Break duration (min): ');
  final String? inputBreakDurationMinutes = stdin.readLineSync();
  if (inputBreakDurationMinutes == null) {
    print('Break duration is null. Invalid break duration');
    return;
  }

  int breakDurationMinutes = 0;

  if (inputBreakDurationMinutes.trim().isNotEmpty) {
    final int? parsedBreakDurationMinutes = int.tryParse(
      inputBreakDurationMinutes,
    );

    if (parsedBreakDurationMinutes == null) {
      print('Invalid break duration');
      return;
    }
    if (parsedBreakDurationMinutes < 0) {
      print('Enter a positive break duration');
      return;
    }
    if (parsedBreakDurationMinutes > sessionDurationMinutes) {
      print('Break duration cannot be greater than session duration');
      return;
    }
    breakDurationMinutes = parsedBreakDurationMinutes;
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

  int billableMinutes = sessionDurationMinutes;
  billableMinutes -= breakDurationMinutes;

  final double billableHours = billableMinutes / minutesPerHour;
  final int billableWholeHours = billableMinutes ~/ minutesPerHour;
  final int remainingMinutes = billableMinutes % minutesPerHour;
  final double dailyRevenue = hourlyRate * billableHours;

  final bool isDailyGoalReached = billableHours >= dailyGoalHours;
  final bool isOvertime = billableHours > dailyGoalHours;

  print(
    '___________________________________________________________________________',
  );
  print('WORK SUMMARY');
  print('Client -> $clientName');
  print('Project -> $projectName');
  print('Total duration -> $sessionDurationMinutes min');
  print('Break duration -> $breakDurationMinutes min');
  print('Billable duration -> $billableWholeHours h $remainingMinutes min');
  print('Hourly rate -> ${hourlyRate.toStringAsFixed(2)} €');
  print('Daily goal reached -> $isDailyGoalReached');
  print('Overtime -> $isOvertime');
  print(
    '___________________________________________________________________________',
  );
  print('Total revenue -> ${dailyRevenue.toStringAsFixed(2)} €');
}
