---
title: Classroom
parent: Commands
has_children: true
nav_order: 11
---

# Classroom

{: .highlight }
6 commands (GET 6). Write commands (POST, PUT, PATCH, DELETE) change data on GitHub, use `-WhatIf` to preview a request

| Command | Alias | Method | Endpoint | Synopsis |
|---------|-------|--------|----------|----------|
| [Get-GitHubClassroom](Get-GitHubClassroom.md) | Get-GHClassroom | GET | `/classrooms` | Closed - List classrooms |
| [Get-GitHubClassroomAClassroom](Get-GitHubClassroomAClassroom.md) | Get-GHClassroomAClassroom | GET | `/classrooms/{classroom_id}` | Closed - Get a classroom |
| [Get-GitHubClassroomAcceptedAssignmentsForAnAssignment](Get-GitHubClassroomAcceptedAssignmentsForAnAssignment.md) | Get-GHClassroomAcceptedAssignmentsForAnAssignment | GET | `/assignments/{assignment_id}/accepted_assignments` | Closed - List accepted assignments for an assignment |
| [Get-GitHubClassroomAnAssignment](Get-GitHubClassroomAnAssignment.md) | Get-GHClassroomAnAssignment | GET | `/assignments/{assignment_id}` | Closed - Get an assignment |
| [Get-GitHubClassroomAssignmentGrades](Get-GitHubClassroomAssignmentGrades.md) | Get-GHClassroomAssignmentGrades | GET | `/assignments/{assignment_id}/grades` | Closed - Get assignment grades |
| [Get-GitHubClassroomAssignmentsForAClassroom](Get-GitHubClassroomAssignmentsForAClassroom.md) | Get-GHClassroomAssignmentsForAClassroom | GET | `/classrooms/{classroom_id}/assignments` | Closed - List assignments for a classroom |

Have a look around and if you would like to contribute please read over the [Contributing guide](https://github.com/Celerium/Celerium.GitHub/blob/main/.github/CONTRIBUTING.md)
