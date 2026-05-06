import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/theme.dart';
import '../main.dart';

class FeaturesScreen extends StatelessWidget {
  const FeaturesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Features'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Empowering Your\nMental Wellness',
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Discover how Unwind Minds supports your emotional health journey',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              _buildFeatureCard(
                icon: Icons.psychology_rounded,
                title: 'AI-Driven Signal Detection',
                description:
                    'Advanced algorithms detect early warning signs and patterns in your emotional well-being before they become critical.',
                color: AppTheme.primaryPurple,
                gradient: [AppTheme.primaryPurple, AppTheme.primaryPurple.withOpacity(0.7)],
              ),
              const SizedBox(height: 20),
              _buildFeatureCard(
                icon: Icons.favorite_border_rounded,
                title: 'Emotional Wellness Tracking',
                description:
                    'Track your mood, energy levels, and emotional patterns with intuitive daily check-ins and visualizations.',
                color: AppTheme.accentPink,
                gradient: [AppTheme.accentPink, AppTheme.accentPink.withOpacity(0.7)],
              ),
              const SizedBox(height: 20),
              _buildFeatureCard(
                icon: Icons.insights_rounded,
                title: 'Personalized Insights',
                description:
                    'Receive tailored recommendations and insights based on your unique emotional patterns and lifestyle.',
                color: AppTheme.secondaryTeal,
                gradient: [AppTheme.secondaryTeal, AppTheme.secondaryTeal.withOpacity(0.7)],
              ),
              const SizedBox(height: 20),
              _buildFeatureCard(
                icon: Icons.groups_rounded,
                title: 'Community Support',
                description:
                    'Connect with a supportive community of women on similar wellness journeys in a safe, moderated space.',
                color: AppTheme.softBlue,
                gradient: [AppTheme.softBlue, const Color(0xFF4FC3F7)],
              ),
              const SizedBox(height: 20),
              _buildFeatureCard(
                icon: Icons.shield_rounded,
                title: 'Preventive Care Focus',
                description:
                    'Shift from reactive to proactive mental health care with early intervention strategies and resources.',
                color: const Color(0xFF9C27B0),
                gradient: [const Color(0xFF9C27B0), const Color(0xFFBA68C8)],
              ),
              const SizedBox(height: 20),
              _buildFeatureCard(
                icon: Icons.spa_rounded,
                title: 'Holistic Wellness Tools',
                description:
                    'Access guided meditations, breathing exercises, and evidence-based techniques for emotional regulation.',
                color: const Color(0xFF66BB6A),
                gradient: [const Color(0xFF66BB6A), const Color(0xFF81C784)],
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainNavigationScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                  ),
                  child: const Text('Start Your Journey'),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required List<Color> gradient,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 32,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.white.withOpacity(0.95),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}