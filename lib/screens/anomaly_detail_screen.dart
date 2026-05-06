import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/emotional_signal.dart';
import '../utils/theme.dart';

class AnomalyDetailScreen extends StatelessWidget {
  final DetectedAnomaly anomaly;

  const AnomalyDetailScreen({super.key, required this.anomaly});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text(
          'Understanding Your Patterns',
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.w600,
            fontSize: 22,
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
            _buildHeader(),
            _buildExplainability(),
            _buildTriggerFactors(),
            _buildConfidenceScore(),
            _buildRelatedSignals(),
            _buildRecommendation(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final severityColor = _getSeverityColor(anomaly.severity);
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [severityColor, severityColor.withOpacity(0.8)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              anomaly.severity.displayName.toUpperCase(),
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            anomaly.type.displayName,
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            anomaly.description,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.white.withOpacity(0.95),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.access_time, size: 14, color: Colors.white.withOpacity(0.8)),
              const SizedBox(width: 6),
              Text(
                'Detected ${_formatTimestamp(anomaly.detectedAt)}',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExplainability() {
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
          Row(
            children: [
              Icon(Icons.lightbulb_rounded, size: 22, color: AppTheme.primaryCoral),
              const SizedBox(width: 8),
              Text(
                'What We Noticed',
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            _getExplanation(),
            style: GoogleFonts.dmSans(
              fontSize: 15,
              color: AppTheme.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTriggerFactors() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TRIGGER FACTORS',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
          ...anomaly.triggerFactors.map((factor) => _buildFactorCard(factor)),
        ],
      ),
    );
  }

  Widget _buildFactorCard(String factor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: _getSeverityColor(anomaly.severity),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              factor,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppTheme.textPrimary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfidenceScore() {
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
            'DETECTION CONFIDENCE',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${(anomaly.confidence * 100).toInt()}%',
                      style: GoogleFonts.inter(
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primaryCoral,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: anomaly.confidence,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppTheme.primaryCoral,
                        ),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryCoral.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  anomaly.confidence >= 0.8 ? Icons.verified : Icons.info_outline,
                  size: 32,
                  color: AppTheme.primaryCoral,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _getConfidenceExplanation(),
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey.shade600,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedSignals() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SIGNAL DATA',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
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
                      reservedSize: 30,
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
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: anomaly.relatedSignals.asMap().entries.map((e) {
                      return FlSpot(e.key.toDouble(), e.value.compositeScore);
                    }).toList(),
                    isCurved: true,
                    color: _getSeverityColor(anomaly.severity),
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: _getSeverityColor(anomaly.severity),
                          strokeWidth: 2,
                          strokeColor: Colors.white,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: _getSeverityColor(anomaly.severity).withOpacity(0.1),
                    ),
                  ),
                ],
                minY: 0,
                maxY: 10,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Composite emotional score over ${anomaly.relatedSignals.length} day period',
            style: GoogleFonts.inter(
              fontSize: 11,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendation() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.accentPeach.withOpacity(0.3),
            AppTheme.secondaryPurple.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.primaryCoral.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.favorite_rounded, size: 22, color: AppTheme.primaryCoral),
              const SizedBox(width: 8),
              Text(
                'We\'re Here to Support You',
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            anomaly.recommendation,
            style: GoogleFonts.dmSans(
              fontSize: 15,
              color: AppTheme.textPrimary,
              height: 1.6,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getSeverityColor(SeverityLevel severity) {
    switch (severity) {
      case SeverityLevel.critical:
        return Colors.red.shade700;
      case SeverityLevel.high:
        return Colors.orange.shade600;
      case SeverityLevel.medium:
        return Colors.yellow.shade700;
      case SeverityLevel.low:
        return Colors.blue.shade600;
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }

  String _getExplanation() {
    switch (anomaly.type) {
      case AnomalyType.moodDecline:
        return 'Our detection algorithm identified a statistically significant downward trend in your mood scores. This pattern is calculated using linear regression analysis across your recent emotional data points. The decline rate exceeds the threshold for normal mood variation.';
      case AnomalyType.energyDepletion:
        return 'Energy levels have remained consistently below your personal baseline for an extended period. This sustained depletion pattern often precedes more serious emotional health issues and warrants preventive intervention.';
      case AnomalyType.sleepDisruption:
        return 'Sleep quality disruption was detected through pattern analysis. Poor sleep is a leading indicator of emotional distress and can cascade into other mental health challenges if not addressed early.';
      case AnomalyType.burnoutRisk:
        return 'Multiple risk factors for burnout were detected simultaneously: sustained high stress, depleted energy reserves, and declining mood. This combination matches clinical burnout progression patterns and requires immediate attention.';
      case AnomalyType.stressEscalation:
        return 'Stress levels have been escalating beyond normal fluctuation ranges. The rate of increase and sustained elevation suggest external stressors that may require intervention or coping strategy adjustment.';
      case AnomalyType.emotionalVolatility:
        return 'High variance in emotional scores indicates instability. This volatility pattern suggests external factors or internal regulation challenges that could benefit from targeted support.';
    }
  }

  String _getConfidenceExplanation() {
    if (anomaly.confidence >= 0.9) {
      return 'Very high confidence. Pattern strongly matches known clinical indicators with minimal ambiguity.';
    } else if (anomaly.confidence >= 0.8) {
      return 'High confidence. Pattern clearly matches detection criteria with strong statistical significance.';
    } else if (anomaly.confidence >= 0.7) {
      return 'Moderate confidence. Pattern detected but may benefit from additional data points for confirmation.';
    } else {
      return 'Lower confidence. Early signal detected. Continue monitoring for pattern confirmation.';
    }
  }
}