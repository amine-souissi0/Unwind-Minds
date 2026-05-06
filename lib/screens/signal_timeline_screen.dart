import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/emotional_signal.dart';
import '../services/signal_detection_engine.dart';
import '../utils/theme.dart';

class SignalTimelineScreen extends StatelessWidget {
  final List<EmotionalSignal> signals;

  const SignalTimelineScreen({super.key, required this.signals});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text(
          'Your Journey',
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.w600,
            fontSize: 24,
            letterSpacing: -0.5,
          ),
        ),
        backgroundColor: AppTheme.backgroundLight,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSystemStatus(),
            _buildTimelineChart(),
            _buildSignalMetrics(),
            _buildAnomalyIndicators(),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemStatus() {
    final insight = SignalDetectionEngine.generateInsight(signals);
    final avgComposite = signals.isEmpty ? 0.0 : 
        signals.map((s) => s.compositeScore).reduce((a, b) => a + b) / signals.length;
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: avgComposite < 5.0 ? Colors.red.shade200 : Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: avgComposite >= 6.0 ? Colors.green : 
                         avgComposite >= 4.5 ? Colors.orange : Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'SYSTEM STATUS',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            insight,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppTheme.textPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStatusMetric('Composite Score', avgComposite.toStringAsFixed(1)),
              const SizedBox(width: 24),
              _buildStatusMetric('Data Points', signals.length.toString()),
              const SizedBox(width: 24),
              _buildStatusMetric('Period', '${signals.length} days'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusMetric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.inter(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            color: Colors.grey.shade500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineChart() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'EMOTIONAL SIGNAL TRENDS',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 2,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.grey.shade200,
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 35,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: Colors.grey.shade600,
                          ),
                        );
                      },
                    ),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 2,
                      getTitlesWidget: (value, meta) {
                        if (value.toInt() >= 0 && value.toInt() < signals.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              'D${value.toInt() + 1}',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  // Mood line
                  LineChartBarData(
                    spots: signals.asMap().entries.map((e) {
                      return FlSpot(e.key.toDouble(), e.value.moodScore);
                    }).toList(),
                    isCurved: true,
                    color: AppTheme.primaryCoral,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                  ),
                  // Energy line
                  LineChartBarData(
                    spots: signals.asMap().entries.map((e) {
                      return FlSpot(e.key.toDouble(), e.value.energyLevel);
                    }).toList(),
                    isCurved: true,
                    color: AppTheme.secondaryPurple,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                  ),
                  // Sleep line
                  LineChartBarData(
                    spots: signals.asMap().entries.map((e) {
                      return FlSpot(e.key.toDouble(), e.value.sleepQuality);
                    }).toList(),
                    isCurved: true,
                    color: AppTheme.deepPurple,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                  ),
                  // Stress line (inverted for visualization)
                  LineChartBarData(
                    spots: signals.asMap().entries.map((e) {
                      return FlSpot(e.key.toDouble(), 10 - e.value.stressLevel);
                    }).toList(),
                    isCurved: true,
                    color: AppTheme.softPink,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                  ),
                ],
                minY: 0,
                maxY: 10,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildChartLegend(),
        ],
      ),
    );
  }

  Widget _buildChartLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildLegendItem('Mood', AppTheme.primaryCoral),
        _buildLegendItem('Energy', AppTheme.secondaryPurple),
        _buildLegendItem('Sleep', AppTheme.deepPurple),
        _buildLegendItem('Stress (inv)', Colors.red.shade300),
      ],
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 2,
          color: color,
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  Widget _buildSignalMetrics() {
    final recentSignals = signals.sublist(signals.length > 7 ? signals.length - 7 : 0);
    final avgMood = recentSignals.map((s) => s.moodScore).reduce((a, b) => a + b) / recentSignals.length;
    final avgEnergy = recentSignals.map((s) => s.energyLevel).reduce((a, b) => a + b) / recentSignals.length;
    final avgSleep = recentSignals.map((s) => s.sleepQuality).reduce((a, b) => a + b) / recentSignals.length;
    final avgStress = recentSignals.map((s) => s.stressLevel).reduce((a, b) => a + b) / recentSignals.length;

    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '7-DAY AVERAGES',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildMetricCard('Mood', avgMood, AppTheme.primaryCoral),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildMetricCard('Energy', avgEnergy, AppTheme.secondaryPurple),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildMetricCard('Sleep', avgSleep, AppTheme.deepPurple),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildMetricCard('Stress', avgStress, Colors.red.shade300),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String label, double value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
              color: Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value.toStringAsFixed(1),
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4, left: 2),
                child: Text(
                  '/10',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnomalyIndicators() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ANOMALY DETECTION',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
          ...signals.asMap().entries.where((e) => e.value.isAnomaly).map((e) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.red.shade700, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Day ${e.key + 1}: Composite score ${e.value.compositeScore.toStringAsFixed(1)} (threshold: 5.0)',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.red.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}