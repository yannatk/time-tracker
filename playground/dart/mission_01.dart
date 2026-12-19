/*
 * Mission 01 - Time Tracker
 * Daily Work Summary
 * This program calculates the total billable hours and revenue for a day of work.
 * It tracks the number of sessions, total duration, break duration, and calculates
 * the average session time, daily revenue, and whether the daily goal has been reached.
 */
void main() {
  const String clientName = 'Boowoo Agency';
  const String projectName = 'Mobile Application';
  const int dailyGoalHours = 7;
  final double hourlyRate = 85.50;
  int sessionCount = 0;
  int totalDurationMinutes = 0;
  const int minutesPerHour = 60;

  final int session1 = 90;
  sessionCount++;
  totalDurationMinutes += session1;

  final int session2 = 135;
  sessionCount++;
  totalDurationMinutes += session2;

  final int session3 = 75;
  sessionCount++;
  totalDurationMinutes += session3;

  final int session4 = 150;
  sessionCount++;
  totalDurationMinutes += session4;

  final int breakDuration = 30;
  int billableMinutes = totalDurationMinutes;
  billableMinutes -= breakDuration;

  final double billableHours = billableMinutes / minutesPerHour;
  final int billableWholesHours = billableMinutes ~/ minutesPerHour;
  final int remainingMinutes = billableMinutes % minutesPerHour;
  final double averageSessionMinutes = totalDurationMinutes / sessionCount;
  final double dailyRevenue = hourlyRate * billableHours;

  final bool isDailyGoalReached = billableHours >= dailyGoalHours;
  final bool isOvertime = billableHours > dailyGoalHours;
  final bool isDayCompleted = isDailyGoalReached && sessionCount > 0;

  print('TIME TRACKER - V0.1.0');
  print('DAILY WORK SUMMARY');
  print(
    '_________________________________________________________________________________________________',
  );
  print('Client -> $clientName');
  print('Project -> $projectName');
  print('Sessions -> $sessionCount');
  print('Total duration -> $totalDurationMinutes min');
  print('Break duration -> $breakDuration min');
  print('Billable duration -> $billableWholesHours h $remainingMinutes min');
  print('Average session -> $averageSessionMinutes min');
  print('Hourly rate -> ${hourlyRate.toStringAsFixed(2)} €');
  print(
    '_________________________________________________________________________________________________',
  );
  print('Daily revenue -> ${dailyRevenue.toStringAsFixed(2)} €');
  print('Daily goal reached -> $isDailyGoalReached');
  print('Overtime -> $isOvertime');
  print('Day completed -> $isDayCompleted');
}
