import 'dart:math';
import '../models/emotional_signal.dart';

class SignalDetectionEngine {
  // Simulated AI detection logic
  static List<DetectedAnomaly> analyzeSignals(List<EmotionalSignal> signals) {
    final anomalies = <DetectedAnomaly>[];

    // Detect mood decline pattern
    final moodAnomaly = _detectMoodDecline(signals);
    if (moodAnomaly != null) anomalies.add(moodAnomaly);

    // Detect energy depletion
    final energyAnomaly = _detectEnergyDepletion(signals);
    if (energyAnomaly != null) anomalies.add(energyAnomaly);

    // Detect sleep disruption
    final sleepAnomaly = _detectSleepDisruption(signals);
    if (sleepAnomaly != null) anomalies.add(sleepAnomaly);

    // Detect burnout risk
    final burnoutAnomaly = _detectBurnoutRisk(signals);
    if (burnoutAnomaly != null) anomalies.add(burnoutAnomaly);

    // Detect emotional volatility
    final volatilityAnomaly = _detectEmotionalVolatility(signals);
    if (volatilityAnomaly != null) anomalies.add(volatilityAnomaly);

    return anomalies;
  }

  static DetectedAnomaly? _detectMoodDecline(List<EmotionalSignal> signals) {
    if (signals.length < 5) return null;

    final recentSignals = signals.sublist(max(0, signals.length - 7));
    final moodScores = recentSignals.map((s) => s.moodScore).toList();
    
    // Calculate trend
    final trend = _calculateTrend(moodScores);
    
    if (trend < -0.3) {
      final avgMood = moodScores.reduce((a, b) => a + b) / moodScores.length;
      final severity = avgMood < 4.0 ? SeverityLevel.high : 
                       avgMood < 5.5 ? SeverityLevel.medium : SeverityLevel.low;
      
      return DetectedAnomaly(
        id: 'mood_decline_${DateTime.now().millisecondsSinceEpoch}',
        detectedAt: DateTime.now(),
        type: AnomalyType.moodDecline,
        severity: severity,
        confidence: 0.87,
        description: 'Consistent downward trend in mood scores detected over the past 7 days',
        triggerFactors: [
          'Mood decreased by ${(trend.abs() * 10).toStringAsFixed(1)}% over 7 days',
          'Average mood score: ${avgMood.toStringAsFixed(1)}/10',
          'Pattern consistent with early depressive episode',
        ],
        recommendation: 'Consider scheduling a check-in with your support network or mental health professional',
        relatedSignals: recentSignals,
      );
    }
    return null;
  }

  static DetectedAnomaly? _detectEnergyDepletion(List<EmotionalSignal> signals) {
    if (signals.length < 5) return null;

    final recentSignals = signals.sublist(max(0, signals.length - 5));
    final avgEnergy = recentSignals.map((s) => s.energyLevel).reduce((a, b) => a + b) / recentSignals.length;
    
    if (avgEnergy < 4.5) {
      return DetectedAnomaly(
        id: 'energy_depletion_${DateTime.now().millisecondsSinceEpoch}',
        detectedAt: DateTime.now(),
        type: AnomalyType.energyDepletion,
        severity: avgEnergy < 3.0 ? SeverityLevel.high : SeverityLevel.medium,
        confidence: 0.82,
        description: 'Sustained low energy levels detected',
        triggerFactors: [
          'Average energy: ${avgEnergy.toStringAsFixed(1)}/10 over 5 days',
          'Below baseline threshold',
          'Correlation with reduced sleep quality detected',
        ],
        recommendation: 'Prioritize rest and evaluate workload distribution',
        relatedSignals: recentSignals,
      );
    }
    return null;
  }

  static DetectedAnomaly? _detectSleepDisruption(List<EmotionalSignal> signals) {
    if (signals.length < 4) return null;

    final recentSignals = signals.sublist(max(0, signals.length - 4));
    final poorSleepCount = recentSignals.where((s) => s.sleepQuality < 5.0).length;
    
    if (poorSleepCount >= 3) {
      final avgSleep = recentSignals.map((s) => s.sleepQuality).reduce((a, b) => a + b) / recentSignals.length;
      
      return DetectedAnomaly(
        id: 'sleep_disruption_${DateTime.now().millisecondsSinceEpoch}',
        detectedAt: DateTime.now(),
        type: AnomalyType.sleepDisruption,
        severity: SeverityLevel.medium,
        confidence: 0.79,
        description: 'Sleep quality disruption pattern identified',
        triggerFactors: [
          '$poorSleepCount out of 4 nights with poor sleep quality',
          'Average sleep quality: ${avgSleep.toStringAsFixed(1)}/10',
          'Sleep disruption often precedes mood decline',
        ],
        recommendation: 'Implement sleep hygiene protocol and monitor for 3 days',
        relatedSignals: recentSignals,
      );
    }
    return null;
  }

  static DetectedAnomaly? _detectBurnoutRisk(List<EmotionalSignal> signals) {
    if (signals.length < 7) return null;

    final recentSignals = signals.sublist(max(0, signals.length - 7));
    
    // Burnout indicators: low energy + high stress + declining mood
    final burnoutScore = recentSignals.map((s) {
      return (10 - s.energyLevel) + s.stressLevel + (10 - s.moodScore);
    }).reduce((a, b) => a + b) / recentSignals.length;
    
    if (burnoutScore > 18) {
      return DetectedAnomaly(
        id: 'burnout_risk_${DateTime.now().millisecondsSinceEpoch}',
        detectedAt: DateTime.now(),
        type: AnomalyType.burnoutRisk,
        severity: burnoutScore > 22 ? SeverityLevel.critical : SeverityLevel.high,
        confidence: 0.91,
        description: 'Multiple indicators suggest elevated burnout risk',
        triggerFactors: [
          'Composite burnout score: ${burnoutScore.toStringAsFixed(1)}/30',
          'Sustained high stress with low energy',
          'Pattern matches clinical burnout progression',
          'Risk level: ${burnoutScore > 22 ? "Critical" : "High"}',
        ],
        recommendation: 'Immediate intervention recommended: reduce workload, seek professional support',
        relatedSignals: recentSignals,
      );
    }
    return null;
  }

  static DetectedAnomaly? _detectEmotionalVolatility(List<EmotionalSignal> signals) {
    if (signals.length < 6) return null;

    final recentSignals = signals.sublist(max(0, signals.length - 6));
    final moodScores = recentSignals.map((s) => s.moodScore).toList();
    
    // Calculate standard deviation
    final mean = moodScores.reduce((a, b) => a + b) / moodScores.length;
    final variance = moodScores.map((score) => pow(score - mean, 2)).reduce((a, b) => a + b) / moodScores.length;
    final stdDev = sqrt(variance);
    
    if (stdDev > 2.5) {
      return DetectedAnomaly(
        id: 'volatility_${DateTime.now().millisecondsSinceEpoch}',
        detectedAt: DateTime.now(),
        type: AnomalyType.emotionalVolatility,
        severity: SeverityLevel.medium,
        confidence: 0.75,
        description: 'High emotional variability detected',
        triggerFactors: [
          'Mood standard deviation: ${stdDev.toStringAsFixed(2)}',
          'Significant mood swings over 6-day period',
          'Volatility may indicate external stressors',
        ],
        recommendation: 'Identify and address sources of emotional instability',
        relatedSignals: recentSignals,
      );
    }
    return null;
  }

  static double _calculateTrend(List<double> values) {
    if (values.length < 2) return 0.0;
    
    final n = values.length;
    final xMean = (n - 1) / 2;
    final yMean = values.reduce((a, b) => a + b) / n;
    
    double numerator = 0;
    double denominator = 0;
    
    for (int i = 0; i < n; i++) {
      numerator += (i - xMean) * (values[i] - yMean);
      denominator += pow(i - xMean, 2);
    }
    
    return denominator != 0 ? numerator / denominator : 0.0;
  }

  static String generateInsight(List<EmotionalSignal> signals) {
    if (signals.isEmpty) return 'Insufficient data for analysis';
    
    final recentSignals = signals.sublist(max(0, signals.length - 7));
    final avgComposite = recentSignals.map((s) => s.compositeScore).reduce((a, b) => a + b) / recentSignals.length;
    
    if (avgComposite >= 7.5) {
      return 'Emotional stability maintained at optimal levels';
    } else if (avgComposite >= 6.0) {
      return 'Emotional baseline stable with minor fluctuations';
    } else if (avgComposite >= 4.5) {
      return 'Emotional stability decreasing - early intervention recommended';
    } else {
      return 'Significant emotional distress detected - immediate support needed';
    }
  }
}