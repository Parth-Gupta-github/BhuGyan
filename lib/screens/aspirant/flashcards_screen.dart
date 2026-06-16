import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../services/library_service.dart';
import '../../theme/app_theme.dart';

/// A single flashcard: a front prompt and a back answer/detail.
class _Card {
  final String front;
  final String back;
  final bool isSample;
  const _Card(this.front, this.back, {this.isSample = false});
}

/// Spaced-repetition flashcards seeded from the user's bookmarks and notes,
/// topped up with sample geography cards so the screen always has content.
class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  static const _sampleCards = [
    _Card('Which soil is best for cotton cultivation?',
        'Black (regur) soil — moisture-retentive, found on the Deccan trap.',
        isSample: true),
    _Card('Name the longest river in India.',
        'The Ganga (about 2,525 km), flowing into the Bay of Bengal.',
        isSample: true),
    _Card('What is the Western Ghats also called?',
        'The Sahyadris — a biodiversity hotspot running along the west coast.',
        isSample: true),
    _Card('Which state is the largest producer of coffee in India?',
        'Karnataka, especially the Kodagu (Coorg) region.',
        isSample: true),
    _Card('What separates India from Sri Lanka?',
        'The Palk Strait and the Gulf of Mannar.',
        isSample: true),
    _Card('Which line divides India almost into two halves?',
        'The Tropic of Cancer (23.5°N).',
        isSample: true),
  ];

  late List<_Card> _cards;
  int _index = 0;
  bool _showBack = false;
  int _reviewed = 0;

  @override
  void initState() {
    super.initState();
    _cards = _buildCards();
  }

  List<_Card> _buildCards() {
    final cards = <_Card>[];
    for (final b in LibraryService.instance.bookmarks) {
      final back = [
        if (b.focus != null && b.focus!.isNotEmpty) 'Focus: ${b.focus}',
        '${b.chapterTitle} · Class ${b.grade}',
      ].join('\n');
      cards.add(_Card(b.layerTitle, back));
    }
    for (final n in LibraryService.instance.notes) {
      cards.add(_Card(
        '${n.layerTitle} (note)',
        '${n.text}\n\n— ${n.chapterTitle} · Class ${n.grade}',
      ));
    }
    if (cards.length < 5) {
      final need = 5 - cards.length;
      cards.addAll(_sampleCards.take(math.max(need, 3)));
    }
    cards.shuffle(math.Random());
    return cards;
  }

  bool get _done => _reviewed >= _cards.length;

  void _flip() => setState(() => _showBack = !_showBack);

  void _grade(String _) {
    setState(() {
      _reviewed++;
      _showBack = false;
      if (_index < _cards.length - 1) {
        _index++;
      } else {
        _index = _cards.length; // sentinel; _done becomes true
      }
    });
  }

  void _restart() {
    setState(() {
      _cards = _buildCards();
      _index = 0;
      _showBack = false;
      _reviewed = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: _cards.isEmpty
          ? const Center(child: Text('No cards available.'))
          : _done
              ? _caughtUp(context)
              : _deck(context),
    );
  }

  Widget _deck(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final card = _cards[_index];
    final progress = _cards.isEmpty ? 0.0 : _reviewed / _cards.length;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('${_cards.length - _reviewed} due today',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const Spacer(),
                  Text('$_reviewed / ${_cards.length} reviewed',
                      style: TextStyle(color: scheme.onSurfaceVariant)),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: scheme.surfaceContainerHighest,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppTheme.seed),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: GestureDetector(
              onTap: _flip,
              child: _FlipCard(showBack: _showBack, card: card),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            _showBack ? 'How well did you recall this?' : 'Tap card to flip',
            style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12),
          ),
        ),
        const SizedBox(height: 8),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                _srsButton(context, 'Again', const Color(0xFFC62828)),
                const SizedBox(width: 8),
                _srsButton(context, 'Hard', const Color(0xFFE6A700)),
                const SizedBox(width: 8),
                _srsButton(context, 'Good', AppTheme.seed),
                const SizedBox(width: 8),
                _srsButton(context, 'Easy', const Color(0xFF2E7D32)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _srsButton(BuildContext context, String label, Color color) {
    return Expanded(
      child: FilledButton(
        onPressed: () => _grade(label),
        style: FilledButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label, style: const TextStyle(fontSize: 13)),
      ),
    );
  }

  Widget _caughtUp(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🎉', style: TextStyle(fontSize: 56)),
            const SizedBox(height: 12),
            const Text('All caught up',
                style:
                    TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('You reviewed all ${_cards.length} cards.',
                style: TextStyle(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _restart,
              icon: const Icon(Icons.refresh),
              label: const Text('Restart'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Animates a Y-axis rotation between the card's front and back faces.
class _FlipCard extends StatelessWidget {
  final bool showBack;
  final _Card card;
  const _FlipCard({required this.showBack, required this.card});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: showBack ? 1.0 : 0.0),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      builder: (context, t, __) {
        // t goes 0..1; rotate 0..pi. Past the halfway point, show the back.
        final angle = t * math.pi;
        final isBackVisible = angle > math.pi / 2;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle),
          child: isBackVisible
              ? Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..rotateY(math.pi),
                  child: _face(context, back: true),
                )
              : _face(context, back: false),
        );
      },
    );
  }

  Widget _face(BuildContext context, {required bool back}) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 3,
      color: back ? scheme.primaryContainer : scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(back ? 'ANSWER' : 'PROMPT',
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          color: scheme.onSurfaceVariant)),
                  if (card.isSample) ...[
                    const SizedBox(width: 8),
                    Chip(
                      label: const Text('sample',
                          style: TextStyle(fontSize: 9)),
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 20),
              Flexible(
                child: SingleChildScrollView(
                  child: Text(
                    back ? card.back : card.front,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: back ? 17 : 19,
                        height: 1.4,
                        fontWeight:
                            back ? FontWeight.w500 : FontWeight.w600,
                        color: back
                            ? scheme.onPrimaryContainer
                            : scheme.onSurface),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
