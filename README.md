
# Daily Workout Database

A personal workout management database built using SQLite.

The purpose of this project is to organize weekly workout schedules, gym equipment, exercises, workout plans and eventually workout performance history.

## Technology Stack

- Database: SQLite
- SQL Editor: DB Browser for SQLite
- Code Editor: Visual Studio Code
- Version Control: Git and GitHub
- Database Visualization: Mermaid

## Database Overview

The database currently contains four tables:

| Table | Description |
|---|---|
| weekly_split | Stores the seven-day training schedule |
| equipment | Stores gym equipment |
| exercise | Stores the exercise library |
| workout_plan | Connects exercises to training days and stores planned sets and reps |

## Database Relationship Diagram

```mermaid
erDiagram
    WEEKLY_SPLIT ||--o{ WORKOUT_PLAN : schedules
    EXERCISE ||--o{ WORKOUT_PLAN : assigned_to
    EQUIPMENT ||--o{ EXERCISE : used_by

    WEEKLY_SPLIT {
        INTEGER day_order PK
        TEXT day_name
        TEXT training
    }

    EQUIPMENT {
        INTEGER equipment_id PK
        TEXT equipment_name
        TEXT equipment_type
    }

    EXERCISE {
        INTEGER exercise_id PK
        TEXT exercise_name
        INTEGER equipment_id FK
    }

    WORKOUT_PLAN {
        INTEGER plan_id PK
        INTEGER day_order FK
        INTEGER exercise_id FK
        INTEGER exercise_order
        INTEGER sets
        INTEGER reps
    }
```

## Table Details

### 1. weekly_split

Stores the weekly workout schedule.

| Column | Description |
|---|---|
| day_order | Day identifier and primary key |
| day_name | Name of the day |
| training | Assigned training split |

### 2. equipment

Stores gym equipment.

| Column | Description |
|---|---|
| equipment_id | Unique equipment identifier |
| equipment_name | Equipment name |
| equipment_type | Equipment category |

### 3. exercise

Stores the exercise library.

| Column | Description |
|---|---|
| exercise_id | Unique exercise identifier |
| exercise_name | Exercise name |
| equipment_id | Associated equipment identifier |

### 4. workout_plan

Connects exercises to weekly training days.

| Column | Description |
|---|---|
| plan_id | Unique workout-plan entry |
| day_order | References weekly_split |
| exercise_id | References exercise |
| exercise_order | Exercise sequence |
| sets | Planned number of sets |
| reps | Planned repetitions |

## Project Roadmap

- [x] Create weekly workout schedule
- [x] Create equipment table
- [x] Create exercise library
- [x] Create workout_plan structure
- [ ] Populate workout plans
- [ ] Create workout logs
- [ ] Track weights and repetitions
- [ ] Build workout progress analysis

## Project Status

Currently under development.

This project is being built incrementally to practise SQL, relational database design and data analysis.
