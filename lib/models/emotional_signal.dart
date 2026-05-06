class EmotionalSignal {
  final DateTime timestamp;
  final double moodScore; // 0-10
  final double energyLevel; // 0-10
  final double sleepQuality; // 0-10
  final double stressLevel; // 0-10
  final Map<String, dynamic> contextualData;

  EmotionalSignal({
    required this.timestamp,
    required this.moodScore,
    required this.energyLevel,
    required this.sleepQuality,
    required this.stressLevel,
    this.contextualData = const {},
  });

  double get compositeScore =>
      (moodScore + energyLevel + sleepQuality + (10 - stressLevel)) / 4;

  bool get isAnomaly => compositeScore < 5.0;
}

class DetectedAnomaly {
  final String id;
  final DateTime detectedAt;
  final AnomalyType type;
  final SeverityLevel severity;
  final double confidence;
  final String description;
  final List<String> triggerFactors;
  final String recommendation;
  final List<EmotionalSignal> relatedSignals;

  DetectedAnomaly({
    required this.id,
    required this.detectedAt,
    required this.type,
    required this.severity,
    required this.confidence,
    required this.description,
    required this.triggerFactors,
    required this.recommendation,
    required this.relatedSignals,
  });
}

enum AnomalyType {
  moodDecline,
  energyDepletion,
  sleepDisruption,
  stressEscalation,
  burnoutRisk,
  emotionalVolatility,
}

enum SeverityLevel {
  low,
  medium,
  high,
  critical,
}

extension AnomalyTypeExtension on AnomalyType {
  String get displayName {
    switch (this) {
      case AnomalyType.moodDecline:
        return 'Mood Decline Pattern';
      case AnomalyType.energyDepletion:
        return 'Energy Depletion';
      case AnomalyType.sleepDisruption:
        return 'Sleep Disruption';
      case AnomalyType.stressEscalation:
        return 'Stress Escalation';
      case AnomalyType.burnoutRisk:
        return 'Burnout Risk';
      case AnomalyType.emotionalVolatility:
        return 'Emotional Volatility';
    }
  }
}

extension SeverityLevelExtension on SeverityLevel {
  String get displayName {
    switch (this) {
      case SeverityLevel.low:
        return 'Low';
      case SeverityLevel.medium:
        return 'Medium';
      case SeverityLevel.high:
        return 'High';
      case SeverityLevel.critical:
        return 'Critical';
    }
  }
}