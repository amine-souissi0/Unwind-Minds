import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/emotional_signal.dart';
import '../services/signal_detection_engine.dart';
import '../services/mock_data_service.dart';
import '../utils/theme.dart';
import 'signal_timeline_screen.dart';
import 'anomaly_detail_screen.dart';

class DetectionDashboardScreen extends StatefulWidget {
  const DetectionDashboardScreen({super.key});

  @override
  State<DetectionDashboardScreen> createState() => _DetectionDashboardScreenState();
}

class _DetectionDashboardScreenState extends State<DetectionDashboardScreen> {
  late List<EmotionalSignal> signals;
  late List<DetectedAnomaly> anomalies;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      isLoading = true;
    });

    // Simulate data loading
    Future.delayed(const Duration(milliseconds: 500), () {
      signals = MockDataService.generateMockSignals(days: 14);
      anomalies = SignalDetectionEngine.analyzeSignals(signals);
      
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: AppTheme.backgroundLight,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                'Analyzing emotional signals...',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: Text(
          'Your Wellbeing',
          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.w600,
            fontSize: 24,
            letterSpacing: -0.5,
          ),
        ),
        backgroundColor: AppTheme.backgroundLight,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: AppTheme.primaryCoral.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.refresh_rounded),
              color: AppTheme.primaryCoral,
              onPressed: _loadData,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSystemOverview(),
            _buildAlertSummary(),
            _buildDetectedAnomalies(),
            _buildQuickActions(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemOverview() {
    final criticalCount = anomalies.where((a) => a.severity == SeverityLevel.critical).length;
    final highCount = anomalies.where((a) => a.severity == SeverityLevel.high).length;
    final mediumCount = anomalies.where((a) => a.severity == SeverityLevel.medium).length;

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: criticalCount > 0 
              ? [const Color(0xFFFF8A80), const Color(0xFFFF6B9D)]
              : highCount > 0
                  ? [AppTheme.primaryCoral, AppTheme.secondaryPurple]
                  : [AppTheme.primaryCoral, AppTheme.secondaryPurple],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppTheme.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Your Emotional Wellbeing',
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                  color: Colors.white.withOpacity(0.95),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            '${anomalies.length} Active Signal${anomalies.length != 1 ? 's' : ''}',
            style: GoogleFonts.inter(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Detected from ${signals.length} days of emotional data',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              if (criticalCount > 0)
                _buildSeverityChip('Critical', criticalCount, Colors.red.shade900),
              if (highCount > 0) ...[
                if (criticalCount > 0) const SizedBox(width: 8),
                _buildSeverityChip('High', highCount, Colors.orange.shade700),
              ],
              if (mediumCount > 0) ...[
                if (criticalCount > 0 || highCount > 0) const SizedBox(width: 8),
                _buildSeverityChip('Medium', mediumCount, Colors.yellow.shade700),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSeverityChip(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '$count $label',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertSummary() {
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
            'How You\'re Doing',
            style: GoogleFonts.dmSans(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'We\'re here to support you',
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          if (anomalies.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 48,
                      color: Colors.green.shade400,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'You\'re doing great!',
                      style: GoogleFonts.dmSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Your emotional wellbeing is balanced',
                      style: GoogleFonts.dmSans(
                        fontSize: 14,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...anomalies.take(3).map((anomaly) => _buildAlertCard(anomaly)),
        ],
      ),
    );
  }

  Widget _buildAlertCard(DetectedAnomaly anomaly) {
    final severityColor = _getSeverityColor(anomaly.severity);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: severityColor.withOpacity(0.2), width: 2),
        boxShadow: [
          BoxShadow(
            color: severityColor.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: severityColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  anomaly.severity.displayName.toUpperCase(),
                  style: GoogleFonts.inter(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${(anomaly.confidence * 100).toInt()}% confidence',
                style: GoogleFonts.inter(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Colors.grey.shade400,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            anomaly.type.displayName,
            style: GoogleFonts.dmSans(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            anomaly.description,
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: AppTheme.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    ).onTap(() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AnomalyDetailScreen(anomaly: anomaly),
        ),
      );
    });
  }

  Widget _buildDetectedAnomalies() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What We\'re Monitoring',
            style: GoogleFonts.dmSans(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Areas we\'re keeping an eye on for you',
            style: GoogleFonts.dmSans(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          ...AnomalyType.values.map((type) {
            final count = anomalies.where((a) => a.type == type).length;
            return _buildAnomalyTypeCard(type, count);
          }),
        ],
      ),
    );
  }

  Widget _buildAnomalyTypeCard(AnomalyType type, int count) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              type.displayName,
              style: GoogleFonts.dmSans(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: count > 0 ? Colors.red.shade50 : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: count > 0 ? Colors.red.shade700 : Colors.grey.shade600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ACTIONS',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 12),
          _buildActionButton(
            'View Signal Timeline',
            Icons.timeline,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SignalTimelineScreen(signals: signals),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          _buildActionButton(
            'Export Analysis Report',
            Icons.file_download_outlined,
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Report export feature coming soon')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.primaryCoral.withOpacity(0.2), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryCoral.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 22, color: AppTheme.primaryCoral),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppTheme.primaryCoral.withOpacity(0.6)),
          ],
        ),
      ),
    );
  }

  Color _getSeverityColor(SeverityLevel severity) {
    switch (severity) {
      case SeverityLevel.critical:
        return const Color(0xFFFF8A80); // Soft coral red
      case SeverityLevel.high:
        return AppTheme.primaryCoral; // Warm coral
      case SeverityLevel.medium:
        return AppTheme.secondaryPurple; // Soft lavender
      case SeverityLevel.low:
        return AppTheme.deepPurple; // Rich purple
    }
  }
}

extension on Widget {
  Widget onTap(VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: this,
    );
  }
}