# Hackathon Team and Project Manager — Database System

A relational database for an organizing body that runs many hackathons over time. It manages participants, judges, teams, submitted projects and judges' evaluations, and ranks teams by their average score.

Built in **Microsoft SQL Server (T-SQL)** as a team project for the Database Systems course (CS372) at Taibah University, 2026.

## Highlights

- Full design cycle: user requirements → EER model → relational schema → normalization to **BCNF** → implementation.
- **9 relations** with primary, candidate (UNIQUE), foreign key and CHECK constraints.
- **EER specialization:** `PERSON` → `PARTICIPANT`, `JUDGE` (total, overlapping — a person can judge one hackathon and compete in another).
- **7 triggers** enforce business rules that key and CHECK constraints cannot.
- Sample data, a data validation script, update and delete transactions, and **12 queries** (joins, subqueries, aggregation, ranking).

## Design

### EER model

![EER diagram](eer-diagram.png)

### Relational schema

![Relational schema](relational-schema.png)

| Relation | Primary key | Foreign keys |
|---|---|---|
| PERSON | PersonID | — |
| PARTICIPANT | PersonID | PersonID → PERSON |
| JUDGE | PersonID | PersonID → PERSON |
| HACKATHON | HackathonID | — |
| TEAM | TeamID | HackathonID → HACKATHON, LeaderID → PARTICIPANT |
| TEAM_MEMBER | (TeamID, ParticipantID) | TeamID → TEAM, ParticipantID → PARTICIPANT |
| PROJECT | ProjectID | TeamID → TEAM (unique: one project per team) |
| HACKATHON_JUDGE | (HackathonID, JudgeID) | HackathonID → HACKATHON, JudgeID → JUDGE |
| EVALUATION | (ProjectID, JudgeID) | ProjectID → PROJECT, JudgeID → JUDGE |

## Business rules

| Rule | Enforced by |
|---|---|
| Unique email; unique hackathon name; unique team name within a hackathon | UNIQUE |
| End date not before start date; max team size > 0; score between 0 and 100 | CHECK |
| A participant joins only one team per hackathon | `TR_TEAM_MEMBER_Rules` |
| A team cannot exceed the hackathon's maximum team size | `TR_TEAM_MEMBER_Rules`, `TR_HACKATHON_MaxTeamSize` |
| Each team has one leader who is also a member (added automatically) | `TR_TEAM_AddLeader`, `TR_TEAM_LeaderIsMember`, `TR_TEAM_MEMBER_KeepLeader` |
| Only judges assigned to a hackathon can evaluate its projects | `TR_EVALUATION_AssignedJudge` |
| A judge's assignment can be removed only before judging starts | `TR_HACKATHON_JUDGE_BeforeJudging` |
| Deleting a team removes its members | `ON DELETE CASCADE` |

## How to run

Run the scripts in SQL Server Management Studio, in this order:

| # | Script | Purpose |
|---|---|---|
| 1 | `01_create_tables.sql` | Creates the `HackathonDB` database, tables and constraints |
| 2 | `02_business_rules.sql` | Adds the 7 triggers |
| 3 | `03_insert_data.sql` | Inserts sample data |
| 4 | `04_check_data.sql` | Validates the data (all 5 checks return no rows) |
| 5 | `05_update_transactions.sql` | Update transactions (before/after) |
| 6 | `06_queries.sql` | The 12 queries |
| 7 | `07_delete_transactions.sql` | Delete transactions (run last) |

## Queries

1. Hackathons that start after a given date
2. Teams in a hackathon with their leader's name
3. Members of a team with their roles
4. Teams that have not submitted a project
5. Judges assigned to a hackathon with their expertise
6. Number of members in each team of a hackathon
7. Average score of each project in a hackathon
8. Leaderboard: teams ranked by average score
9. Projects not evaluated by every assigned judge
10. People who acted as both participant and judge
11. Participant who joined the most hackathons (ties included)
12. Teams in a hackathon with no Designer

Example result (query 8, leaderboard):

![Query 8 result](query_08_result.png)

All query, update and delete results are in the `query_*`, update and delete screenshot files.

## Project structure

| Files | Content |
|---|---|
| `01_…sql` to `07_…sql` | T-SQL scripts (run in order) |
| `eer-diagram.png`, `relational-schema.png` | Design diagrams |
| `query_01_result.png` to `query_12_result.png` | Query results |
| `1_person.png` to `6_team_member_role.png` | Update results (before/after) |
| `1_remove_member.png`, `2_delete_team.png`, `3_remove_judge_assignment.png` | Delete results (before/after) |

## My role

Team leader. Coordinated the three project phases, implemented the database creation script with all constraints, the business-rule triggers and the delete transactions, and compiled the final report.

## Tech

Microsoft SQL Server · T-SQL · SQL Server Management Studio · draw.io
