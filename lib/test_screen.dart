import 'package:flutter/material.dart';
import 'result_screen.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen>
    with SingleTickerProviderStateMixin {
  int _currentQuestion = 0;
  final List<int?> _answers = List.filled(16, null);
  late AnimationController _animController;
  late Animation<Offset> _slideAnim;

  // -------------------------------------------------------
  // PHQ-9 (9 ta) + GAD-7 (7 ta) = 16 ta savol
  // -------------------------------------------------------
  static const List<Map<String, dynamic>> _questions = [
    // === PHQ-9 — Depressiya ===
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'Ishlarga yoki hayotga bo\'lgan qiziqish va zavqingizni yo\'qotdingizmi?',
    },
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'Kayfiyatingiz tushkun, umidsiz yoki qo\'ng\'ir edi?',
    },
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'Uxlashda qiyinchilik bo\'ldimi yoki haddan tashqari ko\'p uxladingizmi?',
    },
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'Charchagan va energiyasiz his qildingizmi?',
    },
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'Ishtahangiz yo\'qoldi yoki ko\'p ovqatlanib yubordingizmi?',
    },
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'O\'zingizni yomon his qildingiz yoki muvaffaqiyatsizlikdek tuyuldingizmi?',
    },
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'Narsalarga e\'tibor berishda — gazeta, televizor, kitob — qiyinchilik bo\'ldimi?',
    },
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'Harakatlaringiz yoki nutqingiz boshqalar sezarli darajada sekinlashdimi yoki haddan ziyod bezovtalandingizmi?',
    },
    {
      'section': 'PHQ-9: Depressiya Testi',
      'q': 'O\'zingizga zarar yetkazish yoki o\'lim haqida fikrlar bo\'ldimi?',
    },
    // === GAD-7 — Tashvish (Anxiety) ===
    {
      'section': 'GAD-7: Tashvish Testi',
      'q': 'Bezovtalandingizmi, asabiylashdingizmi yoki qo\'rquv his qildingizmi?',
    },
    {
      'section': 'GAD-7: Tashvish Testi',
      'q': 'Tashvishlaringizni nazorat qila olmadingizmi yoki to\'xtata olmadingizmi?',
    },
    {
      'section': 'GAD-7: Tashvish Testi',
      'q': 'Turli xil narsalar haqida haddan oshiq tashvishan?',
    },
    {
      'section': 'GAD-7: Tashvish Testi',
      'q': 'Dam olishda qiyinchilik bo\'ldimi?',
    },
    {
      'section': 'GAD-7: Tashvish Testi',
      'q': 'Shu qadar bezovtaki, joyingizda tinch o\'tirib bo\'lmadimi?',
    },
    {
      'section': 'GAD-7: Tashvish Testi',
      'q': 'Osonlikcha jahlingiz chiqib, bezovtalanib qolasizmi?',
    },
    {
      'section': 'GAD-7: Tashvish Testi',
      'q': 'Biror yomon narsa bo\'lib qolishidan qo\'rqdingizmi?',
    },
  ];

  static const List<String> _options = [
    'Umuman yo\'q',
    'Bir necha kun',
    'Yarmidan ko\'p kun',
    'Deyarli har kuni',
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 350));
    _slideAnim = Tween<Offset>(
      begin: const Offset(1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _selectAnswer(int value) => setState(() => _answers[_currentQuestion] = value);

  void _next() {
    if (_answers[_currentQuestion] == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Iltimos, javob tanlang'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: const Color(0xFF5C6BC0),
        duration: const Duration(seconds: 1),
      ));
      return;
    }
    if (_currentQuestion < _questions.length - 1) {
      setState(() => _currentQuestion++);
      _animController.forward(from: 0);
    } else {
      final total = _answers.fold<int>(0, (s, v) => s + (v ?? 0));
      final phq = _answers
          .sublist(0, 9)
          .fold<int>(0, (s, v) => s + (v ?? 0));
      final gad = _answers
          .sublist(9, 16)
          .fold<int>(0, (s, v) => s + (v ?? 0));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            totalScore: total,
            phqScore: phq,
            gadScore: gad,
          ),
        ),
      );
    }
  }

  void _previous() {
    if (_currentQuestion > 0) {
      setState(() => _currentQuestion--);
      _animController.forward(from: 0);
    }
  }

  // Joriy bo'lim nomi
  String get _currentSection =>
      _questions[_currentQuestion]['section'] as String;

  bool get _isPHQ => _currentQuestion < 9;

  Color get _sectionColor =>
      _isPHQ ? const Color(0xFF5C6BC0) : const Color(0xFF26A69A);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = (_currentQuestion + 1) / _questions.length;
    final total = _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('${_currentQuestion + 1} / $total savol'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: _showExitDialog,
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF1A1A2E), const Color(0xFF252540)]
                  : [_sectionColor, _sectionColor.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Progress + bo'lim
          Container(
            color: _isPHQ
                ? (isDark ? const Color(0xFF1A1A2E) : const Color(0xFF5C6BC0))
                : (isDark ? const Color(0xFF1A2E2A) : const Color(0xFF26A69A)),
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _currentSection,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: Colors.white24,
                    valueColor:
                    const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SlideTransition(
              position: _slideAnim,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Badge
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: _sectionColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_currentQuestion + 1}-savol',
                            style: TextStyle(
                              color: _sectionColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: (_isPHQ
                                ? const Color(0xFF5C6BC0)
                                : const Color(0xFF26A69A))
                                .withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _isPHQ ? 'PHQ-9' : 'GAD-7',
                            style: TextStyle(
                              color: _sectionColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Savol
                    Text(
                      _questions[_currentQuestion]['q'] as String,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'So\'nggi 2 hafta davomida qanchalik tez-tez?',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Javob variantlari
                    ...List.generate(_options.length, (i) {
                      final selected = _answers[_currentQuestion] == i;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () => _selectAnswer(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: selected
                                  ? _sectionColor
                                  : Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: selected
                                    ? _sectionColor
                                    : Colors.grey.withOpacity(0.2),
                                width: selected ? 2 : 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: selected
                                      ? _sectionColor.withOpacity(0.3)
                                      : Colors.black.withOpacity(0.04),
                                  blurRadius: selected ? 10 : 4,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: selected
                                        ? Colors.white
                                        : Colors.grey.withOpacity(0.1),
                                  ),
                                  child: Center(
                                    child: selected
                                        ? Icon(Icons.check,
                                        color: _sectionColor, size: 18)
                                        : Text(
                                      '$i',
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    _options[i],
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: selected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: selected
                                          ? Colors.white
                                          : null,
                                    ),
                                  ),
                                ),
                                Text(
                                  '+$i ball',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: selected
                                        ? Colors.white70
                                        : Colors.grey,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),

          // Tugmalar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              border: Border(
                top: BorderSide(color: Colors.grey.withOpacity(0.15)),
              ),
            ),
            child: Row(
              children: [
                if (_currentQuestion > 0)
                  Expanded(
                    flex: 1,
                    child: OutlinedButton.icon(
                      onPressed: _previous,
                      icon: const Icon(Icons.arrow_back, size: 18),
                      label: const Text('Orqaga'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _sectionColor,
                        side: BorderSide(color: _sectionColor),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                if (_currentQuestion > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: _next,
                    icon: Icon(
                      _currentQuestion < _questions.length - 1
                          ? Icons.arrow_forward
                          : Icons.check_circle,
                      size: 20,
                    ),
                    label: Text(
                      _currentQuestion < _questions.length - 1
                          ? 'Keyingisi'
                          : 'Natijani Ko\'rish',
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _sectionColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Testni to\'xtatish'),
        content:
        const Text('Testni to\'xtatmoqchimisiz? Jarayoningiz saqlanmaydi.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Davom etish')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Chiqish'),
          ),
        ],
      ),
    );
  }
}