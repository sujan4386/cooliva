import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _quizIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _quizCompleted = false;

  static const List<_SafetyTip> _safetyTips = [
    _SafetyTip(
      title: 'Stay Hydrated',
      subtitle: 'Drink water every 20–30 mins, even before feeling thirsty.',
      icon: Icons.water_drop_rounded,
      color: Color(0xFF0077B6),
    ),
    _SafetyTip(
      title: 'Avoid Peak Sun',
      subtitle: 'Limit outdoor activity between 11:00 AM and 4:00 PM.',
      icon: Icons.wb_sunny_rounded,
      color: Color(0xFF0096C7),
    ),
    _SafetyTip(
      title: 'Wear Light Gear',
      subtitle: 'Choose loose, breathable, light-colored cotton clothing.',
      icon: Icons.checkroom_rounded,
      color: Color(0xFF00B4D8),
    ),
    _SafetyTip(
      title: 'Cool Your Space',
      subtitle: 'Close blinds during peak heat and use fans or AC wisely.',
      icon: Icons.ac_unit_rounded,
      color: Color(0xFF023E8A),
    ),
  ];

  static const List<_FirstAidItem> _firstAidItems = [
    _FirstAidItem(
      title: 'Heat Exhaustion',
      symptoms: 'Heavy sweating, weakness, dizziness, nausea, cool clammy skin.',
      steps: [
        'Move to a shaded or air-conditioned area.',
        'Loosen tight clothing and apply cool wet cloths.',
        'Sip cool water slowly if fully conscious.',
      ],
      isEmergency: false,
    ),
    _FirstAidItem(
      title: 'Heat Stroke (Emergency)',
      symptoms: 'High body temp (>40°C), confusion, hot/dry skin, rapid pulse.',
      steps: [
        'Call emergency services immediately.',
        'Cool rapidly with ice packs on neck, armpits, and groin.',
        'Do NOT give fluids if the person is confused or unconscious.',
      ],
      isEmergency: true,
    ),
  ];

  static const List<_QuizQuestion> _quizQuestions = [
    _QuizQuestion(
      question: 'Which time window has the highest heatwave risk?',
      options: ['6:00 AM – 9:00 AM', '11:00 AM – 4:00 PM', '7:00 PM – 10:00 PM'],
      correctIndex: 1,
    ),
    _QuizQuestion(
      question: 'What is the first step for someone showing heat stroke signs?',
      options: [
        'Give them hot tea',
        'Call emergency services & cool them rapidly',
        'Have them run to sweat it out',
      ],
      correctIndex: 1,
    ),
    _QuizQuestion(
      question: 'Which clothing helps most during a heatwave?',
      options: [
        'Dark, tight synthetic fabric',
        'Loose, light-colored breathable cotton',
        'Heavy layered jackets',
      ],
      correctIndex: 1,
    ),
  ];

  void _answerQuiz(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _quizQuestions[_quizIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_quizIndex < _quizQuestions.length - 1) {
        _quizIndex++;
        _selectedOption = null;
      } else {
        _quizCompleted = true;
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      _quizIndex = 0;
      _selectedOption = null;
      _score = 0;
      _quizCompleted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // 1. Heatwave Awareness Banner
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF03045E), Color(0xFF0077B6), Color(0xFF00B4D8)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.warning_amber_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'HEATWAVE AWARENESS',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Stay Cool • Stay Safe',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text(
                'High Heat Advisory Today',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Extreme heat increases dehydration and heat-stress risk. Keep your indoor zones cool and check on vulnerable neighbors.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.5,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // 2. Safety Tips Section
        Text(
          'Safety Tips',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth > 720 ? 2 : 1;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _safetyTips.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 96,
              ),
              itemBuilder: (context, index) {
                final tip = _safetyTips[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: tip.color.withValues(alpha: 0.14),
                          foregroundColor: tip.color,
                          child: Icon(tip.icon),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                tip.title,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                tip.subtitle,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),

        const SizedBox(height: 24),

        // 3. First Aid Section
        Text(
          'First Aid',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ..._firstAidItems.map((item) {
          final accent = item.isEmergency
              ? theme.colorScheme.error
              : theme.colorScheme.primary;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          item.isEmergency
                              ? Icons.medical_services_rounded
                              : Icons.healing_rounded,
                          color: accent,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          item.title,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: accent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Signs: ${item.symptoms}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...item.steps.map(
                      (step) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('• ', style: TextStyle(color: accent)),
                            Expanded(
                              child: Text(
                                step,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),

        const SizedBox(height: 12),

        // 4. Interactive Quiz Section
        Text(
          'Heatwave Safety Quiz',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: _quizCompleted
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quiz Complete!',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'You scored $_score out of ${_quizQuestions.length}.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: _restartQuiz,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Retake Quiz'),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Question ${_quizIndex + 1} of ${_quizQuestions.length}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _quizQuestions[_quizIndex].question,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...List.generate(
                        _quizQuestions[_quizIndex].options.length,
                        (i) {
                          final isSelected = _selectedOption == i;
                          final isCorrect =
                              i == _quizQuestions[_quizIndex].correctIndex;
                          Color? tileColor;
                          if (_selectedOption != null) {
                            if (isCorrect) {
                              tileColor = Colors.green.withValues(alpha: 0.14);
                            } else if (isSelected) {
                              tileColor = Colors.red.withValues(alpha: 0.14);
                            }
                          }
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => _answerQuiz(i),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: tileColor,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: theme.colorScheme.outlineVariant,
                                  ),
                                ),
                                child: Text(
                                  _quizQuestions[_quizIndex].options[i],
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      if (_selectedOption != null) ...[
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton(
                            onPressed: _nextQuestion,
                            child: Text(
                              _quizIndex < _quizQuestions.length - 1
                                  ? 'Next Question'
                                  : 'See Score',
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

class _SafetyTip {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _SafetyTip({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

class _FirstAidItem {
  final String title;
  final String symptoms;
  final List<String> steps;
  final bool isEmergency;

  const _FirstAidItem({
    required this.title,
    required this.symptoms,
    required this.steps,
    required this.isEmergency,
  });
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}
