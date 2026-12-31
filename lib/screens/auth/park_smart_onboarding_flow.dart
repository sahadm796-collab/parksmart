import 'package:material_ui/material_ui.dart';

class ParkSmartOnboardingFlow extends StatefulWidget {
  final VoidCallback? onFinished;

  const ParkSmartOnboardingFlow({super.key, this.onFinished});

  @override
  State<ParkSmartOnboardingFlow> createState() =>
      _ParkSmartOnboardingFlowState();
}

class _ParkSmartOnboardingFlowState extends State<ParkSmartOnboardingFlow> {
  static const _navy = Color(0xFF0E2238);
  static const _green = Color(0xFF27C46B);
  static const _greenSoft = Color(0xFFE6F9EE);
  static const _greenText = Color(0xFF15803D);
  static const _muted = Color(0xFF5A6778);
  static const _border = Color(0xFFE6EBF2);

  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingPageData> _pages = const [
    _OnboardingPageData(
      badge: null,
      title: 'Find Smart Parking.',
      description: 'Discover verified bays across Thrissur, Kochi, Kozhikode, and Thiruvananthapuram in seconds.',
      assetPath: 'assets/images/onboarding_parking.png',
      fallbackIcon: Icons.local_parking_rounded,
      accentColor: Color(0xFF1D4ED8),
      gradientColors: [Color(0xFFEBF3FF), Color(0xFFF8FAFC)],
    ),
    _OnboardingPageData(
      badge: '24/7 ROAD ASSISTANCE',
      title: 'Help When You Need It',
      description: 'Instant towing, flat-tyre repair, battery jump-starts, and live helpline dispatch anywhere in Kerala.',
      assetPath: 'assets/images/onboarding_assistance.png',
      fallbackIcon: Icons.car_repair_rounded,
      accentColor: Color(0xFFD97706),
      gradientColors: [Color(0xFFFFF7ED), Color(0xFFF8FAFC)],
    ),
    _OnboardingPageData(
      badge: 'QR PASS & EV READY',
      title: 'Scan, Park & Explore',
      description: 'Instant QR gate passes, UPI checkout, and nearby EV chargers and cafes in one app.',
      assetPath: 'assets/images/onboarding_ev_qr.png',
      fallbackIcon: Icons.qr_code_2_rounded,
      accentColor: Color(0xFF16A34A),
      gradientColors: [Color(0xFFECFDF5), Color(0xFFF8FAFC)],
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  void _goBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
      );
    } else {
      Navigator.maybePop(context);
    }
  }

  void _finish() {
    if (widget.onFinished != null) {
      widget.onFinished!();
    } else {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Welcome to ParkSmart!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(showSkip: !isLastPage),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) => _buildPage(_pages[index]),
              ),
            ),
            _buildPageIndicator(),
            const SizedBox(height: 22),
            _buildBottomCta(isLastPage: isLastPage),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar({required bool showSkip}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 18, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: _goBack,
            icon: const Icon(Icons.arrow_back_rounded, color: _navy, size: 22),
          ),
          const SizedBox(width: 4),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: _green,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              const Text(
                'ParkSmart',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                  color: _navy,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          const Spacer(),
          if (showSkip)
            TextButton(
              onPressed: _finish,
              style: TextButton.styleFrom(foregroundColor: _muted),
              child: const Text(
                'Skip',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPage(_OnboardingPageData page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const Spacer(flex: 2),
          _buildImageCard(page),
          const Spacer(flex: 2),
          if (page.badge != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: _greenSoft,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                page.badge!,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: _greenText,
                  letterSpacing: 0.6,
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: _navy,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Text(
              page.description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, height: 1.48, color: _muted),
            ),
          ),
          const Spacer(flex: 1),
        ],
      ),
    );
  }

  Widget _buildImageCard(_OnboardingPageData page) {
    return Container(
      width: double.infinity,
      height: 270,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: page.gradientColors,
        ),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Image.asset(
          page.assetPath,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: page.accentColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(
                    page.fallbackIcon,
                    size: 44,
                    color: page.accentColor,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  page.assetPath,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: _muted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_pages.length, (index) {
        final active = index == _currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: active ? _navy : const Color(0xFFD5DCE5),
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }

  Widget _buildBottomCta({required bool isLastPage}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: FilledButton(
          onPressed: _goNext,
          style: FilledButton.styleFrom(
            backgroundColor: isLastPage ? _green : _navy,
            foregroundColor: isLastPage ? _navy : Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isLastPage ? 'Get Started' : 'Next',
                style: const TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, size: 19),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageData {
  final String? badge;
  final String title;
  final String description;
  final String assetPath;
  final IconData fallbackIcon;
  final Color accentColor;
  final List<Color> gradientColors;

  const _OnboardingPageData({
    required this.badge,
    required this.title,
    required this.description,
    required this.assetPath,
    required this.fallbackIcon,
    required this.accentColor,
    required this.gradientColors,
  });
}
