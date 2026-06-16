import 'package:flutter/material.dart';

import '../../models/quiz.dart';
import '../../services/quiz_service.dart';
import '../../theme/app_theme.dart';

/// One topic-mastery row.
class _TopicScore {
  final String topic;
  final int percent;
  const _TopicScore(this.topic, this.percent);
}

/// A performance dashboard for aspirants: headline stats, topic mastery bars,
/// weak areas and a recent-trend chart. Rebuilds live with [QuizService].
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Performance Analytics')),
      body: AnimatedBuilder(
        animation: QuizService.instance,
        builder: (context, _) => _body(context),
      ),
    );
  }

  Widget _body(BuildContext context) {
    final attempts = QuizService.instance.attempts;
    final total = attempts.length;
    final avg = total == 0
        ? 0
        : (attempts.map((a) => a.percent).reduce((a, b) => a + b) / total)
            .round();
    final best = total == 0
        ? 0
        : attempts.map((a) => a.percent).reduce((a, b) => a > b ? a : b);

    final mastery = _mastery(attempts);
    final usingSample = attempts.length < 3;
    final weak = [...mastery]..sort((a, b) => a.percent.compareTo(b.percent));
    final trend = attempts.take(8).toList().reversed.toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            _statCard(context, 'Attempts', total == 0 ? '—' : '$total',
                Icons.assignment_turned_in, AppTheme.seed),
            const SizedBox(width: 10),
            _statCard(context, 'Average', total == 0 ? '—' : '$avg%',
                Icons.show_chart, const Color(0xFF2E7D32)),
            const SizedBox(width: 10),
            _statCard(context, 'Best', total == 0 ? '—' : '$best%',
                Icons.emoji_events, const Color(0xFFE6A700)),
          ],
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Text('Topic mastery',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(width: 8),
            if (usingSample)
              Chip(
                label: const Text('Sample data',
                    style: TextStyle(fontSize: 10)),
                visualDensity: VisualDensity.compact,
                backgroundColor:
                    Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
          ],
        ),
        const SizedBox(height: 12),
        for (final t in mastery) _masteryBar(context, t),
        const SizedBox(height: 22),
        Text('Weak areas',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        for (final t in weak.take(3)) _weakTile(context, t),
        const SizedBox(height: 22),
        Text('Recent trend',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        _trendCard(context, trend),
        const SizedBox(height: 16),
      ],
    );
  }

  /// Derive topic-mastery bars. With enough attempts we surface real attempt
  /// percentages; otherwise we fall back to an illustrative fixed set.
  List<_TopicScore> _mastery(List<QuizAttempt> attempts) {
    const fixed = [
      _TopicScore('Climate', 78),
      _TopicScore('Drainage', 64),
      _TopicScore('Soils', 55),
      _TopicScore('Minerals', 49),
      _TopicScore('Population', 71),
    ];
    if (attempts.length < 3) return fixed;

    // Group attempts by level label and average their percentages.
    final byTopic = <String, List<int>>{};
    for (final a in attempts) {
      byTopic.putIfAbsent(a.levelLabel, () => []).add(a.percent);
    }
    final derived = byTopic.entries
        .map((e) => _TopicScore(
              e.key,
              (e.value.reduce((x, y) => x + y) / e.value.length).round(),
            ))
        .toList()
      ..sort((a, b) => b.percent.compareTo(a.percent));
    if (derived.length < 3) return fixed;
    return derived.take(6).toList();
  }

  Color _barColor(int pct) {
    if (pct >= 70) return const Color(0xFF2E7D32);
    if (pct >= 55) return const Color(0xFFE6A700);
    return const Color(0xFFC62828);
  }

  Widget _statCard(BuildContext context, String label, String value,
      IconData icon, Color color) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 8),
              Text(value,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 11,
                      color:
                          Theme.of(context).colorScheme.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _masteryBar(BuildContext context, _TopicScore t) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                  child: Text(t.topic,
                      style: const TextStyle(fontWeight: FontWeight.w600))),
              Text('${t.percent}%',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: _barColor(t.percent))),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: t.percent / 100),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOut,
              builder: (_, v, __) => LinearProgressIndicator(
                value: v,
                minHeight: 10,
                backgroundColor: scheme.surfaceContainerHighest,
                valueColor:
                    AlwaysStoppedAnimation<Color>(_barColor(t.percent)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _weakTile(BuildContext context, _TopicScore t) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _barColor(t.percent).withOpacity(0.15),
          child: Icon(Icons.trending_down, color: _barColor(t.percent)),
        ),
        title: Text(t.topic,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('${t.percent}% mastery'),
        trailing: OutlinedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${t.topic} added to revision')),
            );
          },
          child: const Text('Revise'),
        ),
      ),
    );
  }

  Widget _trendCard(BuildContext context, List<QuizAttempt> trend) {
    final scheme = Theme.of(context).colorScheme;
    if (trend.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Text('No attempts yet — take a quiz to see your trend.',
                style: TextStyle(color: scheme.onSurfaceVariant)),
          ),
        ),
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              height: 120,
              child: CustomPaint(
                size: const Size(double.infinity, 120),
                painter: _TrendPainter(
                  values: trend.map((a) => a.percent.toDouble()).toList(),
                  lineColor: AppTheme.seed,
                  gridColor: scheme.outlineVariant,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
                'Last ${trend.length} attempt${trend.length == 1 ? '' : 's'} '
                '(oldest → newest)',
                style: TextStyle(
                    fontSize: 11, color: scheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}

/// A tiny line chart of recent percentages.
class _TrendPainter extends CustomPainter {
  final List<double> values;
  final Color lineColor;
  final Color gridColor;

  _TrendPainter({
    required this.values,
    required this.lineColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    if (values.isEmpty) return;

    final dx = values.length == 1 ? 0.0 : size.width / (values.length - 1);
    Offset pointAt(int i) {
      final x = values.length == 1 ? size.width / 2 : dx * i;
      final y = size.height - (values[i] / 100) * size.height;
      return Offset(x, y);
    }

    final line = Paint()
      ..color = lineColor
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()..moveTo(pointAt(0).dx, pointAt(0).dy);
    for (var i = 1; i < values.length; i++) {
      final p = pointAt(i);
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path, line);

    final dot = Paint()..color = lineColor;
    for (var i = 0; i < values.length; i++) {
      canvas.drawCircle(pointAt(i), 3.5, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendPainter old) =>
      old.values != values || old.lineColor != lineColor;
}
