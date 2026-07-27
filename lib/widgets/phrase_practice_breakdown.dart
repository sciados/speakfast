import 'package:flutter/material.dart';

import '../services/tts_service.dart';

/// Progressive "build-up" practice: reveals a Spanish sentence one word at
/// a time (word 1, then word 1-2, then word 1-2-3, ...) so a complete
/// beginner can repeat a short, manageable chunk before adding the next
/// piece, ending on the full sentence. Always plays at [TtsService.practiceRate]
/// regardless of the user's general speech-rate setting.
class PhrasePracticeBreakdown extends StatefulWidget {
  final String spanishText;

  const PhrasePracticeBreakdown({super.key, required this.spanishText});

  @override
  State<PhrasePracticeBreakdown> createState() => _PhrasePracticeBreakdownState();
}

class _PhrasePracticeBreakdownState extends State<PhrasePracticeBreakdown> {
  int _step = 0;

  List<String> get _words => widget.spanishText.trim().split(RegExp(r'\s+'));

  String get _currentText => _words.sublist(0, _step + 1).join(' ');

  @override
  void didUpdateWidget(covariant PhrasePracticeBreakdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spanishText != widget.spanishText) {
      setState(() => _step = 0);
    }
  }

  void _speakCurrent() {
    TtsService.instance.speakSpanish(_currentText, rateOverride: TtsService.practiceRate);
  }

  void _goTo(int step) {
    setState(() => _step = step);
    _speakCurrent();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final words = _words;
    final totalSteps = words.length;
    final step = _step.clamp(0, totalSteps - 1);

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Step ${step + 1} of $totalSteps — say this, then tap Next',
            style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.outline),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  _currentText,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.volume_up_rounded),
                tooltip: 'Listen slowly',
                color: theme.colorScheme.primary,
                onPressed: _speakCurrent,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: step > 0 ? () => _goTo(step - 1) : null,
                icon: const Icon(Icons.chevron_left),
                label: const Text('Back'),
              ),
              FilledButton.tonalIcon(
                onPressed: step < totalSteps - 1 ? () => _goTo(step + 1) : null,
                icon: const Icon(Icons.chevron_right),
                label: const Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
