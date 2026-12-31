import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'quiz_result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int? _selectedIndex;
  int _score = 0;
  bool _isFinished = false;

  static const List<_Question> _questions = [
    _Question(
      question: 'Which hours have the highest heatwave and UV risk?',
      options: [
        '6:00 AM – 9:00 AM',
        '11:00 AM – 4:00 PM',
        '7:00 PM – 10:00 PM',
      ],
      correctIndex: 1,
      explanation:
          'Solar radiation and ambient temperatures peak between 11:00 AM and 4:00 PM.',
    ),
    _Question(
      question: 'How often should you drink water during extreme heat?',
      options: [
        'Only when you feel very thirsty',
        'Every 20–30 minutes, even before feeling thirsty',
        'Once every 4 hours',
      ],
      correctIndex: 1,
      explanation:
          'Thirst lags behind fluid loss; sipping water every 20–30 minutes prevents dehydration.',
    ),
    _Question(
      question: 'What clothing is best for staying cool in a heatwave?',
      options: [
        'Dark, tight-fitting synthetic fabric',
        'Loose, light-colored cotton or linen',
        'Heavy layered jackets',
      ],
      correctIndex: 1,
      explanation:
          'Light colors reflect sunlight, and loose cotton lets air circulate and sweat evaporate.',
    ),
    _Question(
      question: 'What is the FIRST thing to do if someone shows heat stroke signs?',
      options: [
        'Call emergency services immediately & cool them rapidly',
        'Give them a hot drink',
        'Have them walk around to cool down',
      ],
      correctIndex: 0,
      explanation:
          'Heat stroke (>40°C) is a medical emergency. Call emergency services first and cool rapidly.',
    ),
    _Question(
      question: 'Should you give water to someone who is confused or unconscious from heat?',
      options: [
        'Yes, force them to drink quickly',
        'No, never give fluids to a confused or unconscious person',
        'Only give them coffee',
      ],
      correctIndex: 1,
      explanation:
          'A confused or unconscious person cannot swallow safely and may choke.',
    ),
    _Question(
      question: 'Which simple habit helps keep your home cooler naturally?',
      options: [
        'Keep sun-facing blinds open all afternoon',
        'Close blinds before 10 AM and open windows at night',
        'Run the oven during peak afternoon heat',
      ],
      correctIndex: 1,
      explanation:
          'Blocking sunlight early and ventilating with cooler night air reduces indoor heat buildup.',
    ),
  ];

  void _selectOption(int index) {
    if (_selectedIndex != null) return;
    setState(() {
      _selectedIndex = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    setState(() {
      if (_currentIndex < _questions.length - 1) {
        _currentIndex++;
        _selectedIndex = null;
      } else {
        _isFinished = true;
        _saveQuizScore();
      }
    });
  }

  Future<void> _saveQuizScore() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('cooliva_quiz_score', _score);
    await prefs.setInt('cooliva_quiz_total', _questions.length);
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _selectedIndex = null;
      _score = 0;
      _isFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isFinished) {
      return QuizResultScreen(
        score: _score,
        totalQuestions: _questions.length,
        onRetake: _restart,
      );
    }

    final q = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF03045E), Color(0xFF0077B6)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentIndex + 1} of ${_questions.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Score: $_score',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: progress,
                minHeight: 7,
                borderRadius: BorderRadius.circular(8),
                backgroundColor: Colors.white.withValues(alpha: 0.25),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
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
                  q.question,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ...List.generate(q.options.length, (i) {
                  final isSelected = _selectedIndex == i;
                  final isCorrect = i == q.correctIndex;
                  Color? bgColor;
                  Color borderColor = theme.colorScheme.outlineVariant;

                  if (_selectedIndex != null) {
                    if (isCorrect) {
                      bgColor = Colors.green.withValues(alpha: 0.14);
                      borderColor = Colors.green;
                    } else if (isSelected) {
                      bgColor = Colors.red.withValues(alpha: 0.14);
                      borderColor = Colors.red;
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _selectOption(i),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: borderColor),
                        ),
                        child: Text(
                          q.options[i],
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  );
                }),
                if (_selectedIndex != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _selectedIndex == q.correctIndex
                          ? Colors.green.withValues(alpha: 0.12)
                          : Colors.red.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              _selectedIndex == q.correctIndex
                                  ? Icons.check_circle_rounded
                                  : Icons.cancel_rounded,
                              size: 18,
                              color: _selectedIndex == q.correctIndex
                                  ? Colors.green
                                  : Colors.red,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _selectedIndex == q.correctIndex
                                  ? 'Correct!'
                                  : 'Incorrect',
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: _selectedIndex == q.correctIndex
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          q.explanation,
                          style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton.icon(
                      onPressed: _next,
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: Text(
                        _currentIndex < _questions.length - 1
                            ? 'Next Question'
                            : 'Finish Quiz',
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Question {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const _Question({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}
