import 'package:flutter/material.dart';

class QuizResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final VoidCallback onRetake;

  const QuizResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.onRetake,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percent =
        totalQuestions == 0 ? 0 : ((score / totalQuestions) * 100).round();
    final progress = totalQuestions == 0 ? 0.0 : score / totalQuestions;

    final String title;
    final String feedback;
    final IconData icon;

    if (percent >= 80) {
      title = 'Heatwave Safety Pro';
      feedback =
          'Excellent work! You know how to prevent heat stress, stay hydrated, and respond fast in an emergency.';
      icon = Icons.emoji_events_rounded;
    } else if (percent >= 50) {
      title = 'Heat Smart';
      feedback =
          'Good job! You have solid heatwave awareness. Review the First Aid and Hydration guides to master every detail.';
      icon = Icons.thumb_up_rounded;
    } else {
      title = 'Keep Learning';
      feedback =
          'Great start! Explore the Awareness and Safety tabs to learn key heatwave protection steps and try again.';
      icon = Icons.school_rounded;
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF03045E), Color(0xFF0077B6), Color(0xFF00B4D8)],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 52),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 116,
                height: 116,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 10,
                      backgroundColor: Colors.white.withValues(alpha: 0.25),
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                    Center(
                      child: Text(
                        '$percent%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Score: $score out of $totalQuestions',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Performance Feedback',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  feedback,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onRetake,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Retake Quiz'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
