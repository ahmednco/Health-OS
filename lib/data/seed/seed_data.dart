import '../../domain/models/app_models.dart';

class SeedData {
  static const phases = [
    ProgramPhase(
      name: 'Skill Acquisition',
      weeks: '1-4',
      focus: 'Motor learning, connective tissue prep, work capacity',
      volume: '6-8 sets/muscle/week',
      rir: 'Compounds 3-4, isolations 2-3',
      calories: '2050 kcal/day in nutrition file; operating-system ramp may use maintenance',
      notes: 'Deliberate under-loading. If it feels too easy, the base is being built.',
    ),
    ProgramPhase(
      name: 'Volume Accumulation',
      weeks: '5-8',
      focus: 'Hypertrophy base, MEV to MAV',
      volume: '10-12 sets/muscle/week',
      rir: 'Compounds 2-3, isolations 2',
      calories: '2000 kcal/day, reduce only if weight and waist stall',
      notes: 'Watch under-recovery and preserve sleep.',
    ),
    ProgramPhase(
      name: 'Hypertrophic Intensification',
      weeks: '9-12',
      focus: 'Peak stimulus and strength expression',
      volume: '12-16 sets/muscle/week',
      rir: 'Compounds 1-2, isolation last sets can reach 1',
      calories: '1950-2000 kcal/day',
      notes: 'Highest fatigue phase. Recovery system must be working.',
    ),
    ProgramPhase(
      name: 'Deload and Consolidation',
      weeks: '13-16',
      focus: 'Recovery, retest, assessment, next-block planning',
      volume: 'Week 13 full deload, then rebuild',
      rir: 'Week 13 RIR 4-5, then RIR 2-3',
      calories: '2050 kcal/day; week 13 may use maintenance calories',
      notes: 'Do not skip the deload. Week 16 gathers data, not new PRs.',
    ),
  ];

  static const upperA = WorkoutSession(
    name: 'Upper A',
    day: 'Monday',
    focus: 'Horizontal push/pull and vertical press',
    duration: '60-75 min',
    exercises: [
      Exercise(slot: 'Primary compound', name: 'Barbell Bench Press', prescription: 'Phase-specific', rir: 'By phase', rest: '2.5-4 min', tempo: 'Phase-specific', phaseOneSub: 'Machine Chest Press', substitution: 'Dumbbell Bench Press'),
      Exercise(slot: 'Secondary compound', name: 'Barbell Row', prescription: 'Phase-specific', rir: 'By phase', rest: '2-2.5 min', tempo: '2-0-1-0', phaseOneSub: 'Chest-supported Row', substitution: 'Seated Cable Row'),
      Exercise(slot: 'Vertical press', name: 'Seated Dumbbell Shoulder Press', prescription: 'Phase-specific', rir: 'By phase', rest: '2 min', tempo: '2-0-1-0', phaseOneSub: 'Machine Shoulder Press', substitution: 'Standing Landmine Press'),
      Exercise(slot: 'Vertical pull', name: 'Lat Pulldown wide pronated', prescription: '3 x 8-12', rir: 'By phase', rest: '2 min', tempo: '2-0-1-0', phaseOneSub: 'Same', substitution: 'Assisted Pull-up'),
      Exercise(slot: 'Arms', name: 'Barbell Curl', prescription: '3 x 10-15', rir: '2-3', rest: '60-90 sec', tempo: '2-0-1-0', phaseOneSub: 'Dumbbell Curl', substitution: 'Cable Curl'),
      Exercise(slot: 'Finisher', name: 'Face Pull', prescription: '2-3 x 15', rir: '2-3', rest: '60 sec', tempo: 'Controlled', phaseOneSub: 'Same', substitution: 'Band Pull-Apart', notes: 'Non-negotiable in operating-system template.'),
    ],
  );

  static const lowerA = WorkoutSession(
    name: 'Lower A',
    day: 'Tuesday or Wednesday',
    focus: 'Squat-dominant lower body',
    duration: '60-75 min',
    exercises: [
      Exercise(slot: 'Primary compound', name: 'Back Squat', prescription: 'Phase-specific', rir: 'By phase', rest: '2.5-4 min', tempo: 'Phase-specific', phaseOneSub: 'Goblet Squat + Leg Press', substitution: 'Hack Squat Machine'),
      Exercise(slot: 'Hinge', name: 'Romanian Deadlift', prescription: '3 x 8-10', rir: 'By phase', rest: '2 min', tempo: '2-0-1-0', phaseOneSub: 'Dumbbell RDL', substitution: '45 degree Hip Extension'),
      Exercise(slot: 'Leg press', name: 'Leg Press', prescription: '3 x 10-12', rir: '2-3', rest: '2 min', tempo: '2-0-1-0', phaseOneSub: 'Same', substitution: 'Bulgarian Split Squat'),
      Exercise(slot: 'Hamstring iso', name: 'Seated Hamstring Curl', prescription: '3 x 12', rir: '2-3', rest: '60-90 sec', tempo: '2-0-1-0', phaseOneSub: 'Same', substitution: 'Lying Hamstring Curl'),
      Exercise(slot: 'Calf', name: 'Standing Calf Raise', prescription: '3 x 12', rir: '2-3', rest: '60-90 sec', tempo: 'Controlled', phaseOneSub: 'Seated Calf Raise', substitution: 'Leg Press Calf'),
      Exercise(slot: 'Core', name: 'Pallof Press + Dead Bug', prescription: '3 x 10/side each', rir: 'Quality only', rest: '45 sec', tempo: 'Slow', phaseOneSub: 'Same', substitution: 'Anti-rotation cable or band work'),
    ],
  );

  static const upperB = WorkoutSession(
    name: 'Upper B',
    day: 'Thursday or Friday',
    focus: 'Vertical pull, incline push, arms',
    duration: '60-75 min',
    exercises: [
      Exercise(slot: 'Primary compound', name: 'Incline Dumbbell Press 30 deg', prescription: '3-4 x 8-10', rir: 'By phase', rest: '2-3 min', tempo: '2-0-1-0', phaseOneSub: 'Incline Machine Press', substitution: 'Incline Barbell Press'),
      Exercise(slot: 'Vertical pull', name: 'Pull-up assisted or neutral pulldown', prescription: '3 x 6-10', rir: 'By phase', rest: '2 min', tempo: '2-0-1-0', phaseOneSub: 'Lat Pulldown neutral', substitution: 'Assisted Pull-up Machine'),
      Exercise(slot: 'Secondary pull', name: 'Single-Arm Dumbbell Row', prescription: '3 x 10/side', rir: '2', rest: '2 min', tempo: '2-0-1-0', phaseOneSub: 'Chest-supported DB Row', substitution: 'Seal Row'),
      Exercise(slot: 'Delts', name: 'Dumbbell Lateral Raise', prescription: '3 x 12-15', rir: '1-2', rest: '60-90 sec', tempo: 'Controlled', phaseOneSub: 'Cable Lateral Raise', substitution: 'Machine Lateral Raise'),
      Exercise(slot: 'Triceps', name: 'Cable Tricep Pushdown rope', prescription: '3 x 12', rir: '1-2', rest: '60-90 sec', tempo: '2-0-1-0', phaseOneSub: 'Same', substitution: 'Overhead Cable Extension'),
      Exercise(slot: 'Biceps', name: 'Incline Dumbbell Curl', prescription: '3 x 10', rir: '1-2', rest: '60-90 sec', tempo: '2-0-1-0', phaseOneSub: 'Standing DB Curl', substitution: 'Preacher Curl'),
      Exercise(slot: 'Finisher', name: 'Loaded Carry', prescription: '2-3 x 30-40m', rir: 'Crisp posture', rest: '60 sec', tempo: 'Walk tall', substitution: 'Farmer or suitcase carry'),
    ],
  );

  static const lowerB = WorkoutSession(
    name: 'Lower B',
    day: 'Friday',
    focus: 'Hinge-dominant lower body',
    duration: '60-75 min',
    exercises: [
      Exercise(slot: 'Primary compound', name: 'Trap-Bar Deadlift', prescription: 'Phase-specific', rir: 'By phase', rest: '3-4 min', tempo: 'Phase-specific', phaseOneSub: 'Trap-bar empty bar Wk 1', substitution: 'Rack Pull mid-shin', notes: 'Trap-bar remains default if hinge form is not clean.'),
      Exercise(slot: 'Secondary squat', name: 'Hack Squat', prescription: '3-4 x 8-10', rir: 'By phase', rest: '2-3 min', tempo: '2-0-1-0', phaseOneSub: 'Same', substitution: 'Front Squat or Bulgarian Split Squat'),
      Exercise(slot: 'Unilateral', name: 'Walking Dumbbell Lunge', prescription: '3 x 10/side', rir: '2-3', rest: '2 min', tempo: 'Controlled', phaseOneSub: 'Stationary DB Lunge', substitution: 'Reverse Lunge'),
      Exercise(slot: 'Quad iso', name: 'Leg Extension', prescription: '3-4 x 10-15', rir: '1-2', rest: '60-90 sec', tempo: 'Slow eccentric', phaseOneSub: 'Same', substitution: 'Sissy Squat'),
      Exercise(slot: 'Core', name: 'Side Plank + Bird Dog', prescription: '3 x 20-30 sec/side + 3 x 8/side', rir: 'Quality only', rest: '45 sec', tempo: 'Pause at top', phaseOneSub: 'Same', substitution: 'Controlled anti-lateral flexion work'),
      Exercise(slot: 'Calf optional', name: 'Seated Calf Raise', prescription: '3 x 12', rir: '2', rest: '60-90 sec', tempo: 'Controlled', phaseOneSub: 'Same'),
    ],
  );

  static const workouts = [upperA, lowerA, upperB, lowerB];

  static const meals = [
    MealOption(meal: 'Breakfast', name: 'Option A', items: ['4 whole eggs', '2 chapati', '250 ml milk', 'banana'], protein: 'Approx 42g'),
    MealOption(meal: 'Breakfast', name: 'Option B', items: ['Oats', 'Milk', 'Whey', 'Almonds', 'Fruit'], protein: 'Approx 45g'),
    MealOption(meal: 'Breakfast', name: 'Option C', items: ['Paneer Bhurji', '2 chapati', 'Curd'], protein: 'Approx 40g'),
    MealOption(meal: 'Breakfast', name: 'Option D', items: ['Chicken Sandwich', 'Whole wheat bread', '150 g chicken'], protein: 'Approx 42g'),
    MealOption(meal: 'Lunch', name: 'Chicken', items: ['200 g chicken curry', '1 cup rice', 'Dal', 'Vegetables', 'Curd'], protein: 'Approx 50g'),
    MealOption(meal: 'Lunch', name: 'Fish', items: ['200 g fish', 'Rice', 'Vegetables', 'Dal'], protein: 'Approx 48g'),
    MealOption(meal: 'Lunch', name: 'Mutton', items: ['180 g lean mutton', '2 chapati', 'Vegetables'], protein: 'Approx 45g', notes: 'Limit to once weekly.'),
    MealOption(meal: 'Lunch', name: 'Paneer', items: ['250 g paneer', 'Chapati', 'Vegetables'], protein: 'Approx 45g'),
    MealOption(meal: 'Snack', name: 'Evening snack rotation', items: ['Whey + Banana', 'Greek Yogurt', 'Curd + Whey', 'Boiled Eggs', 'Chicken Sandwich', 'Sprouts + Paneer'], protein: 'Target 30g'),
    MealOption(meal: 'Dinner', name: 'Chicken dinner', items: ['200 g chicken', 'Large vegetables', '1 chapati', 'Salad'], protein: 'Approx 45g'),
    MealOption(meal: 'Dinner', name: 'Fish dinner', items: ['Fish', 'Vegetables', 'Dal'], protein: '40g+'),
    MealOption(meal: 'Dinner', name: 'Egg curry', items: ['6 eggs', 'Vegetables'], protein: '40g+'),
  ];

  static const habits = [
    HabitItem(group: 'Morning', title: 'Water 500 ml', detail: 'Immediately after alarm, feet on floor, no snooze.'),
    HabitItem(group: 'Morning', title: 'Sunlight', detail: '10 min within 30 min of waking.'),
    HabitItem(group: 'Morning', title: 'Readiness log', detail: 'Sleep, energy, resting HR, joint scan.'),
    HabitItem(group: 'Morning', title: 'Protein breakfast', detail: '35-40g protein within 90 min of waking.'),
    HabitItem(group: 'Gym', title: 'Warmup never skipped', detail: '5 min bike, 3 min mobility, ramp sets.'),
    HabitItem(group: 'Gym', title: 'Log compounds', detail: 'Squat, Bench, Row, Deadlift as weight x reps x RIR.'),
    HabitItem(group: 'Nutrition', title: 'Protein floor', detail: '160g/day nutrition target; OS non-negotiable floor is 140g.'),
    HabitItem(group: 'Nutrition', title: 'Hydration', detail: '3.5-4 L/day across wake, meals, gym, before bed.'),
    HabitItem(group: 'Night', title: 'Digital sunset', detail: 'Dim lights, blue-light filter, phone out of room.'),
    HabitItem(group: 'Night', title: 'Tier 2 mobility', detail: 'Couch stretch, pec stretch, cat-cow, 4-7-8 breathing.'),
    HabitItem(group: 'Weekly', title: 'Sunday review', detail: 'Adherence, weight avg, waist, top sets, stress, one change.'),
    HabitItem(group: 'Weekly', title: 'Meal prep', detail: 'Eggs, chicken, rice, dal, vegetables, whey containers.'),
  ];

  static const rules = [
    RuleCard(category: 'Tier 0', title: 'Emergency floor', body: 'If life implodes: sleep + protein + 20-minute walk. Habit preserved. Zero guilt. Resume when the storm passes.', priority: 0),
    RuleCard(category: 'Readiness', title: '0 flags', body: 'Train as planned.', priority: 1),
    RuleCard(category: 'Readiness', title: '2 flags', body: 'Drop volume 40%, skip cardio, add 20g protein at dinner, bed by 10:00 PM.', priority: 1),
    RuleCard(category: 'Readiness', title: '3 flags', body: 'Skip lifting. Do a 20-minute walk. Reassess tomorrow; persistent flags trigger unscheduled deload.', priority: 0),
    RuleCard(category: 'Missed workout', title: 'No cramming', body: 'Move a missed session only if it does not create unsafe consecutive training. Never make up volume by extending the next session.', priority: 1),
    RuleCard(category: 'Meal curveball', title: 'Resume next meal', body: 'Protein first. No punishment cardio. No restriction tomorrow.', priority: 1),
    RuleCard(category: 'Plateau', title: 'Two-week stall', body: 'Drop load 10%, rebuild via reps first for 2 weeks, then reset and progress normally.', priority: 1),
    RuleCard(category: 'Sleep', title: 'Cognitive lock', body: '8:30 PM lock in OS; productivity planner has a later block. Prefer recovery when flags are present.', priority: 0),
    RuleCard(category: 'Illness', title: 'Below-neck symptoms', body: 'No training until 24-48 hours symptom-free. Maintenance calories, protein locked, hydrate aggressively.', priority: 0),
    RuleCard(category: 'Travel', title: '1-3 nights', body: 'Founder Mode by default. Hotel gym full-body or no-gym walk plus bodyweight circuit.', priority: 2),
    RuleCard(category: 'Deload', title: 'Triggers', body: 'Top sets drop 3 workouts, RPE +2, HR +10 for 2 mornings, sleep under 6 for 3 nights, energy under 4 for 3 days, or joint discomfort.', priority: 0),
    RuleCard(category: 'Progression', title: 'Double progression', body: 'If all sets hit top of rep range with target RIR for 2 consecutive sessions, add load next session.', priority: 1),
  ];

  static const planner = [
    PlannerBlock(time: '6:00 AM', title: 'Wake', detail: 'Water, sunlight, bathroom, mobility, readiness check.'),
    PlannerBlock(time: '6:30 AM', title: 'Top 3', detail: 'Review today priorities.'),
    PlannerBlock(time: '6:40 AM', title: 'Breakfast', detail: '35-40g protein, supplements, 300 ml water.'),
    PlannerBlock(time: '7:00-8:00 AM', title: 'Deep Work 1', detail: 'Learning, planning, high-value thinking.'),
    PlannerBlock(time: '9:00 AM-5:30 PM', title: 'Internship / College', detail: '3-minute movement every 45 min.'),
    PlannerBlock(time: '1:00 PM', title: 'Lunch', detail: '40g protein, then 10-minute walk.'),
    PlannerBlock(time: '3:30 PM', title: 'Snack', detail: '30-35g protein and 500 ml water.'),
    PlannerBlock(time: '6:30-8:00 PM', title: 'Gym', detail: 'Weights and cardio according to program.'),
    PlannerBlock(time: '8:30 PM', title: 'Dinner', detail: '40g protein, then walk.'),
    PlannerBlock(time: '10:30 PM', title: 'Journal', detail: 'Tomorrow top 3, mobility, breathing, magnesium if taking.'),
    PlannerBlock(time: '11:00 PM', title: 'Sleep', detail: 'Sleep is the highest priority.'),
  ];

  static const grocery = [
    '3-4 kg chicken',
    '30 eggs',
    '2 kg curd',
    '1 kg paneer',
    'Milk',
    'Whey',
    'Rice',
    'Whole wheat flour',
    'Oats',
    'Sweet potatoes',
    'Fruit',
    'Spinach',
    'Broccoli',
    'Beans',
    'Carrot',
    'Cucumber',
    'Tomato',
    'Onion',
    'Capsicum',
    'Almonds',
    'Walnuts',
    'Peanut butter',
    'Olive oil',
  ];
}
