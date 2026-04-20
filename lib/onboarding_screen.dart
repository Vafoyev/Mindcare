import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'navigation_container.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  static const List<Map<String, dynamic>> _pages = [
    {
      'icon': Icons.self_improvement,
      'title': 'MindCare\'ga\nXush Kelibsiz!',
      'desc':
      'Ruhiy salomatligingizni kuzatib boring, o\'zingizni yaxshiroq his qiling. Har kuni bir qadam oldinga.',
      'gradient': [Color(0xFF5C6BC0), Color(0xFF7E57C2)],
    },
    {
      'icon': Icons.psychology_outlined,
      'title': 'PHQ-9 & GAD-7\nTestlari',
      'desc':
      'Ilmiy asoslangan 16 ta savollik test orqali depressiya va tashvish darajangizni aniqlang.',
      'gradient': [Color(0xFF26A69A), Color(0xFF00BCD4)],
    },
    {
      'icon': Icons.bar_chart_rounded,
      'title': 'Natijalaringizni\nKuzating',
      'desc':
      'Har bir test natijasi qurilmangizga saqlanadi. Vaqt o\'tishi bilan o\'zgarishlarni ko\'ring.',
      'gradient': [Color(0xFFEF5350), Color(0xFFEC407A)],
    },
    {
      'icon': Icons.tips_and_updates_outlined,
      'title': 'Kunlik Maslahatlar\nva Tavsiyalar',
      'desc':
      'Har kuni yangi maslahatlar, nafas mashqlari va ijobiy ibora (affirmatsiya)lar bilan hayotingizni boyiting.',
      'gradient': [Color(0xFFFFA726), Color(0xFFFF7043)],
    },
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => const NavigationContainer(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemCount: _pages.length,
            itemBuilder: (context, index) {
              final page = _pages[index];
              return _buildPage(page);
            },
          ),
          // Pastki navigatsiya
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(Map<String, dynamic> page) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: (page['gradient'] as List<Color>),
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 60, 32, 160),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Icon(
                  page['icon'] as IconData,
                  size: 70,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 48),
              Text(
                page['title'] as String,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                page['desc'] as String,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 16,
                  height: 1.7,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    final page = _pages[_currentPage];
    final isLast = _currentPage == _pages.length - 1;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            (page['gradient'] as List<Color>)[0].withOpacity(0.0),
            (page['gradient'] as List<Color>)[1],
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
                  (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: i == _currentPage ? 28 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _currentPage
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Tugmalar
          Row(
            children: [
              if (!isLast)
                TextButton(
                  onPressed: _finish,
                  child: Text(
                    'O\'tkazib yuborish',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 15,
                    ),
                  ),
                ),
              const Spacer(),
              GestureDetector(
                onTap: _nextPage,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 32, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isLast ? 'Boshlash' : 'Keyingisi',
                        style: TextStyle(
                          color: (page['gradient'] as List<Color>)[0],
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        isLast ? Icons.check_circle : Icons.arrow_forward,
                        color: (page['gradient'] as List<Color>)[0],
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}