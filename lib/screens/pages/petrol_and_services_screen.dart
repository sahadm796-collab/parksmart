import 'package:material_ui/material_ui.dart';

class PetrolAndServicesScreen extends StatefulWidget {
  const PetrolAndServicesScreen({
    super.key,
    this.onTabChanged,
    this.onDirections,
    this.onReserve,
    this.onParkAi,
    this.onDispatch,
  });

  final ValueChanged<int>? onTabChanged;
  final ValueChanged<String>? onDirections;
  final ValueChanged<String>? onReserve;
  final VoidCallback? onParkAi;
  final VoidCallback? onDispatch;

  @override
  State<PetrolAndServicesScreen> createState() =>
      _PetrolAndServicesScreenState();
}

class _PetrolAndServicesScreenState extends State<PetrolAndServicesScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _dangerBg = Color(0xFFFDECEC);
  static const _dangerText = Color(0xFFC62828);
  static const _border = Color(0xFFE4ECF2);
  static const _softBtn = Color(0xFFEDF3F8);

  final List<String> _tabs = const ['All', 'Petrol', 'EV', 'Care'];
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final activeTab = _tabs[_selectedTabIndex];

    final showEv = activeTab == 'All' || activeTab == 'EV';
    final showPetrol = activeTab == 'All' || activeTab == 'Petrol';
    final showCare = activeTab == 'All' || activeTab == 'Care';

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => Navigator.maybePop(context),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: _border),
                    ),
                    child: const Icon(Icons.chevron_left, color: _navy),
                  ),
                ),
                const Text(
                  'Petrol & Services',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _dangerBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'SOS',
                        style: TextStyle(
                          color: _dangerText,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
                        '24/7',
                        style: TextStyle(
                          color: _dangerText,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Segmented Filter Bar
            Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: _border),
              ),
              child: Row(
                children: List.generate(_tabs.length, (index) {
                  final selected = index == _selectedTabIndex;
                  return Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _selectedTabIndex = index),
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: selected ? _navy : Colors.transparent,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _tabs[index],
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: selected ? Colors.white : _slate,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),

            // 1. KSEB HyperCharge (EV)
            if (showEv) ...[
              _HeroServiceCard(
                statusText: '3 of 4 Chargers Free',
                priceBadge: '₹18/kWh',
                title: 'KSEB HyperCharge — Punkunnam',
                subtitle: '650 m • 120 kW CCS2 & Type 2 • No Queue',
                heroIcon: Icons.ev_station,
                gradientColors: const [Color(0xFF1E4C5E), Color(0xFF3E7B8C)],
                primaryLabel: 'Reserve Charger',
                primaryIcon: Icons.bolt,
                primaryIconColor: const Color(0xFF4BE39A),
                onPrimaryTap: () =>
                    _handleReserve('KSEB HyperCharge — Punkunnam'),
                onGoTap: () =>
                    _handleDirections('KSEB HyperCharge — Punkunnam'),
              ),
              const SizedBox(height: 16),
            ],

            // 2. IndianOil XP95 (Petrol)
            if (showPetrol) ...[
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: _border),
                  boxShadow: [
                    BoxShadow(
                      color: _navy.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroImageBanner(
                      statusText: 'Open 24h • Air & PUC',
                      priceBadge: '₹107.4/L',
                      icon: Icons.local_gas_station,
                      gradientColors: const [
                        Color(0xFF1F456E),
                        Color(0xFF4C79A3),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'IndianOil XP95 — Swaraj Round',
                            style: TextStyle(
                              fontSize: 17.5,
                              fontWeight: FontWeight.w800,
                              color: _navy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            '380 m • Petrol, Diesel, CNG • UPI Pay',
                            style: TextStyle(fontSize: 13, color: _slate),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              _FuelChip(
                                label: 'Diesel ₹96.2',
                                bg: const Color(0xFFF0F4F8),
                                color: _navy,
                              ),
                              const SizedBox(width: 8),
                              _FuelChip(
                                label: 'CNG ₹86.0',
                                bg: _mintBg,
                                color: _mintText,
                              ),
                              const Spacer(),
                              FilledButton.icon(
                                onPressed: () => _handleDirections(
                                  'IndianOil XP95 — Swaraj Round',
                                ),
                                icon: const Icon(
                                  Icons.near_me_outlined,
                                  size: 16,
                                ),
                                label: const Text('Go'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: _navy,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 11,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // 3. 3M Car Care
            if (showCare) ...[
              _HeroServiceCard(
                statusText: 'Slot at 2:30 PM',
                priceBadge: '₹499',
                title: '3M Car Care — MG Road',
                subtitle: '1.4 km • ★ 4.9 • Ceramic Foam & Interior Vac',
                heroIcon: Icons.local_car_wash,
                gradientColors: const [Color(0xFF283E52), Color(0xFF536F86)],
                primaryLabel: 'Book Wash',
                primaryIcon: Icons.cleaning_services_outlined,
                primaryIconColor: Colors.white,
                onPrimaryTap: () => _handleReserve('3M Car Care'),
                onGoTap: () => _handleDirections('3M Car Care'),
              ),
              const SizedBox(height: 16),

              // 4. Bosch Car Service
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: _border),
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF1F7),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.car_repair,
                            color: _navy,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Bosch Car Service',
                                style: TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w800,
                                  color: _navy,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'Punkunnam • 920 m • AC & Alignment',
                                style: TextStyle(fontSize: 12.5, color: _slate),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: _mintBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            '★ 4.8',
                            style: TextStyle(
                              color: _mintText,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () =>
                                _handleReserve('Bosch Car Service'),
                            icon: const Icon(Icons.build_outlined, size: 17),
                            label: const Text('Schedule Bay'),
                            style: FilledButton.styleFrom(
                              backgroundColor: _navy,
                              foregroundColor: Colors.white,
                              minimumSize: const Size.fromHeight(48),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 96,
                          child: FilledButton.icon(
                            onPressed: () =>
                                _handleDirections('Bosch Car Service'),
                            icon: const Icon(Icons.near_me_outlined, size: 16),
                            label: const Text('Go'),
                            style: FilledButton.styleFrom(
                              backgroundColor: _softBtn,
                              foregroundColor: _navy,
                              elevation: 0,
                              minimumSize: const Size.fromHeight(48),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],

            // 5. Kerala Roadside Mechanics (Always shown in All & Care)
            if (showCare) ...[
              _CompactServiceRow(
                icon: Icons.support_agent,
                iconBg: _dangerBg,
                iconColor: _dangerText,
                title: 'Kerala Roadside Mechanics',
                subtitle: '12 min ETA • Jumpstart, Tyre & Tow',
                buttonLabel: 'Dispatch',
                darkButton: true,
                onTap: () {
                  if (widget.onDispatch != null) {
                    widget.onDispatch!();
                  } else {
                    _showSnack('Dispatching roadside mechanic...');
                  }
                },
              ),
              const SizedBox(height: 12),
            ],

            // 6. Bharat Petroleum — Mannuthy
            if (showPetrol || showEv)
              _CompactServiceRow(
                icon: Icons.local_gas_station_outlined,
                iconBg: const Color(0xFFFCF4E6),
                iconColor: const Color(0xFFB57A19),
                title: 'Bharat Petroleum — Mannuthy',
                subtitle: '2.1 km • Speed Petrol & EV',
                buttonLabel: 'Go',
                darkButton: false,
                onTap: () => _handleDirections('Bharat Petroleum — Mannuthy'),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onParkAi,
        backgroundColor: _navy,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.auto_awesome),
      ),
      bottomNavigationBar: _PetrolBottomNav(
        currentIndex: 1,
        onTap: widget.onTabChanged,
      ),
    );
  }

  void _handleDirections(String destination) {
    if (widget.onDirections != null) {
      widget.onDirections!(destination);
    } else {
      _showSnack('Navigating to $destination...');
    }
  }

  void _handleReserve(String facility) {
    if (widget.onReserve != null) {
      widget.onReserve!(facility);
    } else {
      _showSnack('Opening reservation for $facility...');
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

class _HeroServiceCard extends StatelessWidget {
  final String statusText;
  final String priceBadge;
  final String title;
  final String subtitle;
  final IconData heroIcon;
  final List<Color> gradientColors;
  final String primaryLabel;
  final IconData primaryIcon;
  final Color primaryIconColor;
  final VoidCallback onPrimaryTap;
  final VoidCallback onGoTap;

  const _HeroServiceCard({
    required this.statusText,
    required this.priceBadge,
    required this.title,
    required this.subtitle,
    required this.heroIcon,
    required this.gradientColors,
    required this.primaryLabel,
    required this.primaryIcon,
    required this.primaryIconColor,
    required this.onPrimaryTap,
    required this.onGoTap,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFFE4ECF2)),
        boxShadow: [
          BoxShadow(
            color: navy.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _HeroImageBanner(
            statusText: statusText,
            priceBadge: priceBadge,
            icon: heroIcon,
            gradientColors: gradientColors,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    color: navy,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF5A6B7C),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: onPrimaryTap,
                        icon: Icon(
                          primaryIcon,
                          size: 18,
                          color: primaryIconColor,
                        ),
                        label: Text(primaryLabel),
                        style: FilledButton.styleFrom(
                          backgroundColor: navy,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 96,
                      child: FilledButton.icon(
                        onPressed: onGoTap,
                        icon: const Icon(Icons.near_me_outlined, size: 16),
                        label: const Text('Go'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFEDF3F8),
                          foregroundColor: navy,
                          elevation: 0,
                          minimumSize: const Size.fromHeight(48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroImageBanner extends StatelessWidget {
  final String statusText;
  final String priceBadge;
  final IconData icon;
  final List<Color> gradientColors;

  const _HeroImageBanner({
    required this.statusText,
    required this.priceBadge,
    required this.icon,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 188,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Icon(
              icon,
              size: 68,
              color: Colors.white.withValues(alpha: 0.25),
            ),
          ),
          Positioned(
            top: 14,
            left: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 4,
                    backgroundColor: Color(0xFF18B86B),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    statusText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0E253D),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 14,
            right: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF0E253D).withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                priceBadge,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FuelChip extends StatelessWidget {
  final String label;
  final Color bg;
  final Color color;

  const _FuelChip({required this.label, required this.bg, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _CompactServiceRow extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final bool darkButton;
  final VoidCallback onTap;

  const _CompactServiceRow({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.darkButton,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE4ECF2)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: navy,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF5A6B7C),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          FilledButton(
            onPressed: onTap,
            style: FilledButton.styleFrom(
              backgroundColor: darkButton ? navy : const Color(0xFFEDF3F8),
              foregroundColor: darkButton ? Colors.white : navy,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: Text(
              buttonLabel,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _PetrolBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const _PetrolBottomNav({required this.currentIndex, this.onTap});

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.home_outlined, 'Home'),
      (Icons.explore, 'Explore'),
      (Icons.receipt_long_outlined, 'Activity'),
      (Icons.person_outline, 'Profile'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE4ECF2))),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final active = i == currentIndex;
          final color = active
              ? const Color(0xFF0E253D)
              : const Color(0xFF5A6B7C);
          return Expanded(
            child: InkWell(
              onTap: () {
                if (onTap != null) {
                  onTap!(i);
                  return;
                }
                const destinations = [
                  '/home',
                  '/explore',
                  '/activity',
                  '/profile',
                ];
                final destination = destinations[i];
                if (destination == ModalRoute.of(context)?.settings.name) {
                  return;
                }
                if (destination == '/home') {
                  Navigator.of(context, rootNavigator: true).popUntil(
                    (route) => route.settings.name == '/home' || route.isFirst,
                  );
                  return;
                }
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamedAndRemoveUntil(
                  destination,
                  (route) => route.settings.name == '/home' || route.isFirst,
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(items[i].$1, size: 22, color: color),
                  const SizedBox(height: 3),
                  Text(
                    items[i].$2,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
