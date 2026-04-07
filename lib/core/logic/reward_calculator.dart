/// Reward Logic Engine
/// Contains pure functions to calculate coin yields.

/// Calculates coins yielded from a good habit based on the completion percentage.
/// e.g., 100% yields 10 coins.
int calculateGoodHabitCoins(double percentage) {
  // Assuming percentage is between 0.0 and 100.0, or 0.0 and 1.0.
  // We'll treat it as 0 to 100 max.
  final normalizedPercentage = percentage.clamp(0.0, 100.0);
  // Yields 1 coin per 10% completed.
  return (normalizedPercentage / 10).round();
}

/// Calculates coins yielded from a todo completion.
/// Gives a base amount of 5 coins for completion, and 
/// a bonus of 5 coins if completed well before the deadline (e.g., more than 2 hours before).
int calculateTodoCoins(bool deadlineMet, DateTime deadline) {
  if (!deadlineMet) {
    return 0; // No coins if not met
  }

  int coins = 5; // Base amount

  final now = DateTime.now();
  if (now.isBefore(deadline)) {
    final difference = deadline.difference(now);
    // If completed 2 or more hours before deadline, add bonus
    if (difference.inHours >= 2) {
      coins += 5;
    } else if (difference.inHours >= 1) {
      coins += 2;
    }
  }

  return coins;
}

/// Calculates deduction or penalty if necessary, placeholders for BadHabit logic etc.
/// e.g., penalty based on how far above the max percentage limit a bad habit went.
int calculateBadHabitPenalty(double percentage, double maxPercentageLimit) {
  if (percentage <= maxPercentageLimit) return 0;
  
  final excess = percentage - maxPercentageLimit;
  // Penalty of 1 coin per 10% excess
  return (excess / 10).round();
}
