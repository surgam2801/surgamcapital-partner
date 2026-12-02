class Lead {
  const Lead({
    required this.id,
    required this.name,
    required this.city,
    required this.occupation,
    required this.source,
    required this.category,
    required this.score,
    required this.lastActivity,
    required this.followUp,
  });

  final String id;
  final String name;
  final String city;
  final String occupation;
  final String source;
  final String category;
  final int score;
  final String lastActivity;
  final String followUp;
}

class Investor {
  const Investor({
    required this.id,
    required this.name,
    required this.status,
    required this.portfolioValue,
    required this.sipAmount,
    required this.xirr,
    required this.onboardingStage,
  });

  final String id;
  final String name;
  final String status;
  final int portfolioValue;
  final int sipAmount;
  final double xirr;
  final String onboardingStage;
}

class TrainingModule {
  const TrainingModule({
    required this.code,
    required this.title,
    required this.description,
    required this.duration,
    required this.completed,
  });

  final String code;
  final String title;
  final String description;
  final String duration;
  final bool completed;
}
