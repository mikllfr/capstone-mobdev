import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mood_entry.dart';
import '../widgets/mood_style.dart';
import 'home_screen.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingSlideData> _slides = const [
    _OnboardingSlideData(
      title: 'Kenali Setiap\nPerasaanmu',
      subtitle:
          'Setiap mood yang kamu rasakan itu berharga.\nCatat, pahami, dan rayakan perjalanan\nemosimu.',
    ),
    _OnboardingSlideData(
      title: 'Catat Mood dalam\nHitungan Detik',
      subtitle:
          'Pilih mood, tambahkan catatan singkat, dan\nselesai. Secepat itu untuk mengenal dirimu lebih\nbaik.',
    ),
    _OnboardingSlideData(
      title: 'Temukan Pola\n& Pemicunya',
      subtitle:
          'Lihat tren emosimu dari waktu ke waktu dan\npahami apa yang memengaruhi harimu.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_seen_onboarding', true);
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  void _onNextPressed() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentPage == _slides.length - 1;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 48,
              child: Align(
                alignment: Alignment.centerRight,
                child: isLastPage
                    ? const SizedBox.shrink()
                    : TextButton(
                        onPressed: _completeOnboarding,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.textSecondary,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                        child: const Text(
                          'Lewati',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  final slide = _slides[index];
                  return Column(
                    children: [
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 310,
                        width: double.infinity,
                        child: _buildIllustration(index),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: Column(
                          children: [
                            Text(
                              slide.title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 14),
                            Text(
                              slide.subtitle,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                    ],
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_slides.length, (index) {
                final isActive = index == _currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 22 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.primary
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _onNextPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    isLastPage ? 'Mulai Sekarang' : 'Lanjut',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration(int index) {
    switch (index) {
      case 0:
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              left: -35,
              top: 10,
              child: _CircleCharacter(
                size: 350,
                color: MoodStyle.colorFor(MoodType.bersemangat),
                mood: MoodType.bersemangat,
              ),
            ),
            Positioned(
              left: 150,
              top: 150,
              child: _SquareCharacter(
                size: 82,
                mood: MoodType.bersemangat,
              ),
            ),
            Positioned(
              right: -50,
              top: 150,
              child: _CircleCharacter(
                size: 350,
                color: MoodStyle.colorFor(MoodType.tenang),
                mood: MoodType.tenang,
              ),
            ),
            Positioned(
              right: 100,
              top: 300,
              child: _SquareCharacter(
                size: 82,
                mood: MoodType.tenang,
              ),
            ),
            Positioned(
              right: 645,
              top: 100,
              child: _SquareCharacter(
                size: 250,
                mood: MoodType.senang,
              ),
            ),
          ],
        );
      case 1:
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              right: -45,
              top: 0,
              child: Container(
                width: 175,
                height: 175,
                decoration: BoxDecoration(
                  color: MoodStyle.colorFor(MoodType.senang),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: -45,
              bottom: 10,
              child: Container(
                width: 165,
                height: 165,
                decoration: BoxDecoration(
                  color: MoodStyle.colorFor(MoodType.sedih),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: 72,
              top: 48,
              child: Transform.rotate(
                angle: -0.1,
                child: const _SquareCharacter(
                  size: 74,
                  mood: MoodType.tenang,
                ),
              ),
            ),
            Positioned(
              right: 76,
              top: 32,
              child: Transform.rotate(
                angle: 0.12,
                child: const _SquareCharacter(
                  size: 76,
                  mood: MoodType.senang,
                ),
              ),
            ),
            Positioned(
              left: 78,
              bottom: 54,
              child: Transform.rotate(
                angle: -0.08,
                child: const _SquareCharacter(
                  size: 76,
                  mood: MoodType.sedih,
                ),
              ),
            ),
            Positioned(
              right: 76,
              bottom: 62,
              child: Transform.rotate(
                angle: 0.08,
                child: const _SquareCharacter(
                  size: 74,
                  mood: MoodType.bersemangat,
                ),
              ),
            ),
          ],
        );
      default:
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Positioned(
              left: -55,
              top: 30,
              child: Container(
                width: 175,
                height: 175,
                decoration: BoxDecoration(
                  color: MoodStyle.colorFor(MoodType.cemas).withValues(alpha: 0.7),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: -45,
              bottom: 15,
              child: Container(
                width: 165,
                height: 165,
                decoration: BoxDecoration(
                  color: MoodStyle.colorFor(MoodType.marah),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const Positioned(
              left: 66,
              top: 28,
              child: _SquareCharacter(size: 64, mood: MoodType.senang),
            ),
            const Positioned(
              top: 16,
              child: _SquareCharacter(size: 64, mood: MoodType.sedih),
            ),
            const Positioned(
              right: 66,
              top: 30,
              child: _SquareCharacter(size: 64, mood: MoodType.marah),
            ),
            const Positioned(
              left: 68,
              top: 118,
              child: _SquareCharacter(size: 64, mood: MoodType.tenang),
            ),
            const Positioned(
              top: 128,
              child: _SquareCharacter(size: 64, mood: MoodType.cemas),
            ),
            const Positioned(
              top: 212,
              child: _SquareCharacter(size: 64, mood: MoodType.bersemangat),
            ),
          ],
        );
    }
  }
}

class _OnboardingSlideData {
  final String title;
  final String subtitle;

  const _OnboardingSlideData({
    required this.title,
    required this.subtitle,
  });
}

class _SquareCharacter extends StatelessWidget {
  final double size;
  final MoodType mood;
  final double elevation;

  const _SquareCharacter({
    required this.size,
    required this.mood,
    this.elevation = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: elevation,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(31)),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: MoodStyle.colorFor(mood),
          borderRadius: BorderRadius.circular(31),
        ),
        child: SvgPicture.asset(
          MoodStyle.iconFor(mood),
          width: size * 0.5,
          height: size * 0.5,
        ),
      ),
    );
  }
}

class _CircleCharacter extends StatelessWidget {
  final double size;
  final Color color;
  final MoodType mood;

  const _CircleCharacter({
    required this.size,
    required this.color,
    required this.mood,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: CustomPaint(
        painter: _MoodFacePainter(mood),
      ),
    );
  }
}

class _MoodFacePainter extends CustomPainter {
  final MoodType mood;

  const _MoodFacePainter(this.mood);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    SvgPicture.asset(
      MoodStyle.iconFor(mood),
      width: w,
      height: h,
    );
  }

  @override
  bool shouldRepaint(covariant _MoodFacePainter oldDelegate) {
    return oldDelegate.mood != mood;
  }
}