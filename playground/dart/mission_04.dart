/*
 * Mission 04 - Time Tracker
 * Client and project management
 */

import 'dart:io';

void main() {
  print('TIME TRACKER - V0.4.0');
  print('CLIENT & PROJECT MANAGEMENT');
  print(
    '___________________________________________________________________________',
  );

  final Map<String, Set<String>> projectsByClient = {};
  String? registerAnotherProjectInput = 'y';

  do {
    stdout.write('Client name: ');
    final String? clientNameInput = stdin.readLineSync();
    if (clientNameInput == null) {
      print('End of input.');
      break;
    }

    if (clientNameInput.trim().isEmpty) {
      print('Invalid input. Client must have a name.');
      continue;
    }

    stdout.write('Project name: ');
    final String? projectNameInput = stdin.readLineSync();
    if (projectNameInput == null) {
      print('End of input.');
      break;
    }
    if (projectNameInput.trim().isEmpty) {
      print('Invalid input. Project must have a name.');
      continue;
    }

    final String clientName = clientNameInput.trim();
    final String projectName = projectNameInput.trim();

    final Set<String>? clientProjects = projectsByClient[clientName];

    if (clientProjects == null) {
      projectsByClient[clientName] = {projectName};
      print('Client and project registered.');
    } else {
      if (clientProjects.add(projectName)) {
        print('Project registered.');
      } else {
        print('Project already exists for this client.');
      }
    }

    do {
      stdout.write('Register another project ? (y/n): ');
      registerAnotherProjectInput = stdin.readLineSync()?.trim().toLowerCase();
      if (registerAnotherProjectInput == null) {
        print('End of input.');
        break;
      }

      if (registerAnotherProjectInput != 'y' &&
          registerAnotherProjectInput != 'n') {
        print('Invalid input. Please enter y or n.');
      }
      print(
        '___________________________________________________________________________',
      );
    } while (registerAnotherProjectInput != 'y' &&
        registerAnotherProjectInput != 'n');
  } while (registerAnotherProjectInput == 'y');

  print('CLIENT PORTFOLIO');

  if (projectsByClient.isEmpty) {
    print('No clients registered.');
  } else {
    int clientCounter = 1;
    projectsByClient.forEach((client, projects) {
      print('Client #$clientCounter — $client');
      int projectCounter = 1;
      for (final String project in projects) {
        print('$projectCounter. $project');
        projectCounter++;
      }

      clientCounter++;
    });

    print(
      '___________________________________________________________________________',
    );
    print('Total clients -> ${projectsByClient.length}');
    print(
      'Total projects -> ${projectsByClient.values.fold(0, (totalProjects, projects) => totalProjects + projects.length)}',
    );
  }
}
