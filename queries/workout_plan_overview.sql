SELECT
    workout_plan.plan_id,
    weekly_split.day_name,
    exercise.exercise_name,
    workout_plan.exercise_order,
    workout_plan.sets,
    workout_plan.reps

FROM workout_plan

JOIN weekly_split
    ON workout_plan.day_order = weekly_split.day_order

JOIN exercise
    ON workout_plan.exercise_id = exercise.exercise_id

ORDER BY
    weekly_split.day_order,
    workout_plan.exercise_order;