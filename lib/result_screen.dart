import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'navigation_container.dart';

class ResultScreen extends StatefulWidget {
  final int totalScore;
  final int phqScore;
  final int gadScore;

  const ResultScreen({
    super.key,
    required this.totalScore,
    required this.phqScore,
    required this.gadScore,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  late Animation<double> _fade;
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _scale = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();
    _saveResult();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList('test_results') ?? [];
    final date = DateFormat('dd.MM.yyyy HH:mm').format(DateTime.now());
    final phqConc = _phqConclusion(widget.phqScore);
    final gadConc = _gadConclusion(widget.gadScore);
    // Format: "20.04.2026 14:30 - 28 ball - PHQ:Yengil | GAD:O'rtacha"
    final entry =
        '$date - ${widget.totalScore} ball - PHQ:$phqConc | GAD:$gadConc';
    existing.add(entry);
    await prefs.setStringList('test_results', existing);
    if (mounted) setState(() => _isSaved = true);
  }

  String _phqConclusion(int s) {
    if (s <= 4) return 'Minimal';
    if (s <= 9) return 'Yengil';
    if (s <= 14) return 'O\'rtacha';
    if (s <= 19) return 'O\'rtacha-og\'ir';
    return 'Og\'ir';
  }

  String _gadConclusion(int s) {
    if (s <= 4) return 'Minimal';
    if (s <= 9) return 'O\'rtacha';
    return 'Og\'ir';
  }

  Color _phqColor(int s) {
    if (s <= 4) return const Color(0xFF43A047);
    if (s <= 9) return const Color(0xFFFFA726);
    if (s <= 14) return const Color(0xFFEF5350);
    return const Color(0xFFB71C1C);
  }

  Color _gadColor(int s) {
    if (s <= 4) return const Color(0xFF43A047);
    if (s <= 9) return const Color(0xFFFFA726);
    return const Color(0xFFEF5350);
  }

  String _phqAdvice(int s) {
    if (s <= 4) return 'Depressiya belgilari deyarli yo\'q. Ajoyib!';
    if (s <= 9)
      return 'Yengil depressiya belgilari bor. Dam olish va o\'z-o\'ziga g\'amxo\'rlik muhim.';
    if (s <= 14)
      return 'O\'rtacha depressiya. Psixolog bilan maslahatlashish tavsiya etiladi.';
    return 'Og\'ir depressiya belgilari. Zudlik bilan mutaxassisga murojaat qiling.';
  }

  String _gadAdvice(int s) {
    if (s <= 4) return 'Tashvish darajasi normal. Yaxshi!';
    if (s <= 9) return 'O\'rtacha tashvish bor. Nafas mashqlari va meditatsiya foydali.';
    return 'Yuqori tashvish darajasi. Mutaxassis yordami tavsiya etiladi.';
  }

  void _goHome() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const NavigationContainer()),
          (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final phqColor = _phqColor(widget.phqScore);
    final gadColor = _gadColor(widget.gadScore);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Natijalari'),
        automaticallyImplyLeading: false,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF1A1A2E), const Color(0xFF252540)]
                  : [const Color(0xFF5C6BC0), const Color(0xFF7E57C2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: FadeTransition(
        opacity: _fade,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 12),

              // Umumiy ball
              ScaleTransition(
                scale: _scale,
                child: _buildTotalScoreCircle(),
              ),

              const SizedBox(height: 28),

              // PHQ + GAD kartalar
              Row(
                children: [
                  Expanded(
                    child: _buildSubScoreCard(
                      label: 'PHQ-9',
                      title: 'Depressiya',
                      score: widget.phqScore,
                      maxScore: 27,
                      conclusion: _phqConclusion(widget.phqScore),
                      color: phqColor,
                      icon: Icons.mood_bad_outlined,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildSubScoreCard(
                      label: 'GAD-7',
                      title: 'Tashvish',
                      score: widget.gadScore,
                      maxScore: 21,
                      conclusion: _gadConclusion(widget.gadScore),
                      color: gadColor,
                      icon: Icons.psychology_outlined,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // PHQ tavsiya
              _buildAdviceCard(
                title: 'Depressiya bo\'yicha tavsiya',
                advice: _phqAdvice(widget.phqScore),
                color: phqColor,
                icon: Icons.info_outline,
              ),

              const SizedBox(height: 12),

              // GAD tavsiya
              _buildAdviceCard(
                title: 'Tashvish bo\'yicha tavsiya',
                advice: _gadAdvice(widget.gadScore),
                color: gadColor,
                icon: Icons.lightbulb_outline,
              ),

              const SizedBox(height: 16),

              // Shkala
              _buildScaleCard(),

              const SizedBox(height: 16),

              // Saqlandi
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: _isSaved
                    ? Container(
                  key: const ValueKey('saved'),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border:
                    Border.all(color: Colors.green.withOpacity(0.4)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle,
                          color: Colors.green, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Natija profilingizga saqlandi ✓',
                        style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w600,
                            fontSize: 13),
                      ),
                    ],
                  ),
                )
                    : const SizedBox.shrink(),
              ),

              const SizedBox(height: 20),

              // Qaytish tugmasi
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _goHome,
                  icon: const Icon(Icons.home_rounded, size: 22),
                  label: const Text('Bosh Sahifaga Qaytish',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700)),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),

              const SizedBox(height: 12),
              const Text(
                '* Bu test tibbiy tashxis emas. Mutaxassisga murojaat qilish tavsiya etiladi.',
                style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTotalScoreCircle() {
    final total = widget.totalScore;
    final maxTotal = 48; // 27 + 21
    final percent = (total / maxTotal).clamp(0.0, 1.0);
    Color color;
    if (percent < 0.25) color = const Color(0xFF43A047);
    else if (percent < 0.5) color = const Color(0xFFFFA726);
    else if (percent < 0.75) color = const Color(0xFFEF5350);
    else color = const Color(0xFFB71C1C);

    return Column(
      children: [
        SizedBox(
          width: 160,
          height: 160,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 160,
                height: 160,
                child: CircularProgressIndicator(
                  value: percent,
                  strokeWidth: 10,
                  backgroundColor: color.withOpacity(0.1),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$total',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: color,
                      height: 1,
                    ),
                  ),
                  Text(
                    'dan $maxTotal ball',
                    style: TextStyle(
                        fontSize: 13,
                        color: color.withOpacity(0.7),
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Umumiy natija',
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }

  Widget _buildSubScoreCard({
    required String label,
    required String title,
    required int score,
    required int maxScore,
    required String conclusion,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w800,
                      fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          Text(title,
              style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(
            '$score / $maxScore',
            style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: color),
          ),
          const SizedBox(height: 4),
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(conclusion,
                style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _buildAdviceCard(
      {required String title,
        required String advice,
        required Color color,
        required IconData icon}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 8),
            Text(title,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w700,
                    fontSize: 14)),
          ]),
          const SizedBox(height: 8),
          Text(advice,
              style: const TextStyle(fontSize: 14, height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildScaleCard() {
    final rows = [
      // PHQ-9
      {'label': 'PHQ 0–4', 'name': 'Minimal', 'color': const Color(0xFF43A047)},
      {'label': 'PHQ 5–9', 'name': 'Yengil', 'color': const Color(0xFFFFA726)},
      {'label': 'PHQ 10–14', 'name': 'O\'rtacha', 'color': const Color(0xFFEF5350)},
      {'label': 'PHQ 15–27', 'name': 'Og\'ir', 'color': const Color(0xFFB71C1C)},
      // GAD-7
      {'label': 'GAD 0–4', 'name': 'Minimal', 'color': const Color(0xFF43A047)},
      {'label': 'GAD 5–9', 'name': 'O\'rtacha', 'color': const Color(0xFFFFA726)},
      {'label': 'GAD 10–21', 'name': 'Og\'ir', 'color': const Color(0xFFEF5350)},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Baho Shkalasi',
              style: TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ...rows.map((r) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: r['color'] as Color,
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 80,
                  child: Text(r['label'] as String,
                      style: TextStyle(
                          fontSize: 12,
                          color: r['color'] as Color,
                          fontWeight: FontWeight.w600)),
                ),
                Text(r['name'] as String,
                    style: const TextStyle(
                        fontSize: 13, color: Colors.grey)),
              ],
            ),
          )),
        ],
      ),
    );
  }
}