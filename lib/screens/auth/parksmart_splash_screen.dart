import 'package:material_ui/material_ui.dart';

class ParkSmartSplashScreen extends StatelessWidget {
  final VoidCallback? onContinue;

  const ParkSmartSplashScreen({super.key, this.onContinue});

  static const _navy = Color(0xFF132943);
  static const _bgTop = Color(0xFFF5F8FA);
  static const _bgBottom = Color(0xFFFFFFFF);
  static const _muted = Color(0xFF64748B);
  static const _green = Color(0xFF22C55E);
  static const _greenButton = Color(0xFF27C46B);
  static const _border = Color(0xFFE5EAF0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.55, 1.0],
            colors: [_bgTop, _bgBottom, _bgBottom],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
            child: Column(
              children: [
                const Spacer(flex: 3),
                _buildLogoBadge(),
                const SizedBox(height: 28),
                const Text(
                  'ParkSmart',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    color: _navy,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Your Journey. Your\nParking. Simplified.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.5,
                    height: 1.4,
                    fontWeight: FontWeight.w400,
                    color: _muted,
                  ),
                ),
                const SizedBox(height: 28),
                _buildStatusPill(),
                const Spacer(flex: 4),
                _buildContinueButton(context),
                const SizedBox(height: 18),
                Container(
                  width: 136,
                  height: 5,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD5DCE4),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoBadge() {
    return Container(
      width: 112,
      height: 112,
      decoration: BoxDecoration(
        color: _navy,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: 0.20),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: SizedBox(
        width: 58,
        height: 58,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF8CA6C3), width: 3),
              ),
              alignment: Alignment.center,
              child: const Text(
                'P',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  height: 1.0,
                ),
              ),
            ),
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(
                  color: _green,
                  shape: BoxShape.circle,
                  border: Border.all(color: _navy, width: 2.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusPill() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 320),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'KERALA SMART MOBILITY',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: _muted,
                    letterSpacing: 1.1,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'LIVE  •  4 CITIES',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF14532D),
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 26),
          Container(
            width: 13,
            height: 13,
            decoration: const BoxDecoration(
              color: _green,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: FilledButton(
        onPressed:
            onContinue ??
            () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(content: Text('Continuing to ParkSmart...')),
                );
            },
        style: FilledButton.styleFrom(
          backgroundColor: _greenButton,
          foregroundColor: _navy,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Continue',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.1,
              ),
            ),
            SizedBox(width: 10),
            Icon(Icons.arrow_forward_rounded, size: 20),
          ],
        ),
      ),
    );
  }
}
