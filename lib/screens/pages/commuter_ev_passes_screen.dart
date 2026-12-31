import 'package:material_ui/material_ui.dart';
import 'common_page_widgets.dart';

class CommuterEvPassesScreen extends StatelessWidget {
  const CommuterEvPassesScreen({super.key});

  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mint = Color(0xFF4BE39A);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SharedScreenHeader(
              title: 'Commuter & EV Passes',
              onBack: () => Navigator.maybePop(context),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _navy,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _mintBg,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text(
                          'ACTIVE PASS',
                          style: TextStyle(
                            color: _mintText,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const Text(
                        'KL-08-BN-4021',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Thrissur City Unlimited',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Swaraj Round • MG Road • Valid till 31 Jan',
                    style: TextStyle(color: Colors.white70, fontSize: 12.5),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Remaining',
                            style: TextStyle(color: Colors.white60, fontSize: 11.5),
                          ),
                          Text(
                            '24 days left',
                            style: TextStyle(
                              color: _mint,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: _green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text('View Pass QR'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'AVAILABLE PLANS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: _slate,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 10),
            _PlanCard(
              badge: 'POPULAR',
              title: 'Monthly Commuter Pass',
              subtitle: 'Unlimited covered bays at Thrissur hubs',
              price: '₹1,499',
              unit: '/mo',
              ctaLabel: 'Renew Pass',
              darkCta: true,
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _PlanCard(
              badge: 'EV BOOST',
              title: 'EV Charger Power Pack',
              subtitle: '150 kWh fast charging across KSEB & partners',
              price: '₹2,199',
              unit: '/pack',
              ctaLabel: 'Subscribe',
              darkCta: false,
              onTap: () {},
            ),
          ],
        ),
      ),
      floatingActionButton: const AiFab(),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 3),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String badge;
  final String title;
  final String subtitle;
  final String price;
  final String unit;
  final String ctaLabel;
  final bool darkCta;
  final VoidCallback onTap;

  const _PlanCard({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.unit,
    required this.ctaLabel,
    required this.darkCta,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE4ECF2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF4FA),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: navy,
                  ),
                ),
              ),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: navy),
                  children: [
                    TextSpan(
                      text: price,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                    TextSpan(
                      text: unit,
                      style: const TextStyle(fontSize: 12, color: Color(0xFF5A6B7C)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: navy),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 13, color: Color(0xFF5A6B7C)),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: darkCta ? navy : const Color(0xFFEDF3F8),
                foregroundColor: darkCta ? Colors.white : navy,
                elevation: 0,
                minimumSize: const Size.fromHeight(46),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(ctaLabel, style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}