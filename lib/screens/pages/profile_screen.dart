import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    this.onTabChanged,
    this.onNotifications,
    this.onSupport,
    this.onWallet,
    this.onSavedCards,
    this.onPasses,
    this.onVehicles,
    this.onCarCare,
    this.onSignOut,
  });

  final ValueChanged<int>? onTabChanged;
  final VoidCallback? onNotifications;
  final VoidCallback? onSupport;
  final VoidCallback? onWallet;
  final VoidCallback? onSavedCards;
  final VoidCallback? onPasses;
  final VoidCallback? onVehicles;
  final VoidCallback? onCarCare;
  final VoidCallback? onSignOut;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _border = Color(0xFFE4ECF2);
  static const _danger = Color(0xFFC62828);

  double _walletBalance = 450.00;
  int _defaultVehicleIndex = 0;

  void _topUpWallet(double amount) {
    setState(() => _walletBalance += amount);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Added ₹${amount.toStringAsFixed(0)} • Balance: ₹${_walletBalance.toStringAsFixed(2)}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Top Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _CircleActionButton(
                  icon: Icons.arrow_back,
                  onTap: () => Navigator.maybePop(context),
                ),
                const Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                _CircleActionButton(
                  icon: Icons.notifications_none_rounded,
                  onTap:
                      widget.onNotifications ??
                      () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('No new notifications')),
                      ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // User Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _border),
                boxShadow: [
                  BoxShadow(
                    color: _navy.withValues(alpha: 0.04),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: InkWell(
                onTap: widget.onPasses ?? () {},
                borderRadius: BorderRadius.circular(18),
                child: Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE6EEF5),
                      ),
                      child: const Icon(Icons.person, size: 34, color: _navy),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alex Thomas',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: _navy,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '+91 98470 54321',
                            style: TextStyle(fontSize: 13.5, color: _slate),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Thrissur, Kerala, India • Verified',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: _mintText,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: _slate),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // ParkSmart Wallet Card
            InkWell(
              onTap: widget.onWallet,
              borderRadius: BorderRadius.circular(24),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  color: _navy,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'PARKSMART WALLET',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '₹${_walletBalance.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    FilledButton(
                      onPressed: () => _topUpWallet(200),
                      style: FilledButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text(
                        '+ ₹200',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // My Vehicles Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'My Vehicles',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                TextButton(
                  onPressed:
                      widget.onVehicles ??
                      () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Add Vehicle flow opened'),
                        ),
                      ),
                  child: const Text(
                    '+ Add Vehicle',
                    style: TextStyle(
                      color: _mintText,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),

            _VehicleCard(
              name: 'Hyundai Creta',
              plate: 'KL-08-BN-4021',
              icon: Icons.directions_car,
              badgeText: _defaultVehicleIndex == 0 ? 'Default' : 'Set Default',
              badgeBg: _defaultVehicleIndex == 0
                  ? _mintBg
                  : const Color(0xFFF0F4F8),
              badgeColor: _defaultVehicleIndex == 0 ? _mintText : _slate,
              onTap: () => setState(() => _defaultVehicleIndex = 0),
            ),
            const SizedBox(height: 10),
            _VehicleCard(
              name: 'Tata Nexon EV',
              plate: 'KL-07-CX-9102',
              icon: Icons.electric_car,
              badgeText: 'EV',
              badgeBg: const Color(0xFFEAF2FA),
              badgeColor: _navy,
              onTap: () => setState(() => _defaultVehicleIndex = 1),
            ),
            const SizedBox(height: 18),

            // Settings / Actions Group
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _border),
              ),
              child: Column(
                children: [
                  _ProfileRow(
                    icon: Icons.card_membership_outlined,
                    title: 'Commuter & EV Passes',
                    trailing: const Text(
                      'Active',
                      style: TextStyle(
                        color: _mintText,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    onTap: widget.onPasses ?? () {},
                  ),
                  const Divider(
                    height: 1,
                    indent: 56,
                    endIndent: 16,
                    color: _border,
                  ),
                  _ProfileRow(
                    icon: Icons.credit_card_outlined,
                    title: 'UPI & Saved Cards',
                    trailing: const Icon(Icons.chevron_right, color: _slate),
                    onTap: widget.onSavedCards ?? () {},
                  ),
                  const Divider(
                    height: 1,
                    indent: 56,
                    endIndent: 16,
                    color: _border,
                  ),
                  _ProfileRow(
                    icon: Icons.support_agent_outlined,
                    title: '24/7 Help & Roadside Support',
                    trailing: const Icon(Icons.chevron_right, color: _slate),
                    onTap: widget.onSupport ?? () {},
                  ),
                  const Divider(
                    height: 1,
                    indent: 56,
                    endIndent: 16,
                    color: _border,
                  ),
                  _ProfileRow(
                    icon: Icons.local_car_wash_outlined,
                    title: 'Car Care Orders',
                    trailing: const Icon(Icons.chevron_right, color: _slate),
                    onTap: widget.onCarCare ?? () {},
                  ),
                  const Divider(
                    height: 1,
                    indent: 56,
                    endIndent: 16,
                    color: _border,
                  ),
                  _ProfileRow(
                    icon: Icons.logout,
                    title: 'Sign Out',
                    iconColor: _danger,
                    titleColor: _danger,
                    trailing: const SizedBox.shrink(),
                    onTap:
                        widget.onSignOut ??
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Signed out')),
                          );
                        },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _ProfileBottomNav(
        currentIndex: 3,
        onTap: widget.onTabChanged,
      ),
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE4ECF2)),
        ),
        child: Icon(icon, color: const Color(0xFF0E253D), size: 20),
      ),
    );
  }
}

class _VehicleCard extends StatelessWidget {
  final String name;
  final String plate;
  final IconData icon;
  final String badgeText;
  final Color badgeBg;
  final Color badgeColor;
  final VoidCallback onTap;

  const _VehicleCard({
    required this.name,
    required this.plate,
    required this.icon,
    required this.badgeText,
    required this.badgeBg,
    required this.badgeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFE4ECF2)),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF2F6FA),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: navy, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: navy,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    plate,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF5A6B7C),
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                badgeText,
                style: TextStyle(
                  color: badgeColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget trailing;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? titleColor;

  const _ProfileRow({
    required this.icon,
    required this.title,
    required this.trailing,
    required this.onTap,
    this.iconColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? navy, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: titleColor ?? navy,
                ),
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}

class _ProfileBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const _ProfileBottomNav({required this.currentIndex, this.onTap});

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.home_outlined, 'Home'),
      (Icons.explore_outlined, 'Explore'),
      (Icons.receipt_long_outlined, 'Activity'),
      (Icons.person, 'Profile'),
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
              onTap: onTap == null ? null : () => onTap!(i),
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
