import 'dart:math';
import '../models/emotional_signal.dart';

class MockDataService {
  static final Random _random = Random();

  // Generate realistic mock data with patterns
  static List<EmotionalSignal> generateMockSignals({int days = 14}) {
    final signals = <EmotionalSignal>[];
    final now = DateTime.now();

    // Simulate a declining pattern (burnout scenario)
    for (int i = days - 1; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      
      // Create declining trend
      final declineFactor = (days - i) / days;
      final baselineMood = 7.5 - (declineFactor * 3.5);
      final baselineEnergy = 7.0 - (declineFactor * 3.0);
      final baselineSleep = 7.5 - (declineFactor * 2.5);
      final baselineStress = 3.0 + (declineFactor * 4.0);

      signals.add(EmotionalSignal(
        timestamp: date,
        moodScore: _addNoise(baselineMood, 0.8),
        energyLevel: _addNoise(baselineEnergy, 0.7),
        sleepQuality: _addNoise(baselineSleep, 1.0),
        stressLevel: _addNoise(baselineStress, 0.6),
        contextualData: {
          'workload': declineFactor > 0.5 ? 'high' : 'moderate',
          'social_interaction': declineFactor > 0.6 ? 'low' : 'moderate',
        },
      ));
    }

    return signals;
  }

  static double _addNoise(double value, double variance) {
    final noise = (_random.nextDouble() - 0.5) * variance * 2;
    return (value + noise).clamp(0.0, 10.0);
  }

  static List<EmotionalSignal> generateStableSignals({int days = 14}) {
    final signals = <EmotionalSignal>[];
    final now = DateTime.now();

    for (int i = days - 1; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      
      signals.add(EmotionalSignal(
        timestamp: date,
        moodScore: _addNoise(7.5, 0.5),
        energyLevel: _addNoise(7.0, 0.6),
        sleepQuality: _addNoise(7.5, 0.7),
        stressLevel: _addNoise(3.5, 0.5),
      ));
    }

    return signals;
  }
}