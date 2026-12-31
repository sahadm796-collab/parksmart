import 'package:material_ui/material_ui.dart';

typedef HomeTabChanged = void Function(int index);

class SmartParkingHomeScreen extends StatefulWidget {
  const SmartParkingHomeScreen({
    super.key,
    this.onTabChanged,
    this.onExplore,
    this.onBookings,
    this.onNotifications,
    this.onProfile,
    this.onFacilityDetails,
    this.onParkAi,
    this.onFindParking,
    this.onPetrolStations,
    this.onRoadAssistance,
    this.onRestaurants,
    this.onShopsDining,
    this.onNearbyServices,
    this.onCarAccessories,
    this.onFilters,
    this.onForecast,
  });

  final HomeTabChanged? onTabChanged;
  final VoidCallback? onExplore;
  final VoidCallback? onBookings;
  final VoidCallback? onNotifications;
  final VoidCallback? onProfile;
  final VoidCallback? onFacilityDetails;
  final VoidCallback? onParkAi;
  final VoidCallback? onFindParking;
  final VoidCallback? onPetrolStations;
  final VoidCallback? onRoadAssistance;
  final VoidCallback? onRestaurants;
  final VoidCallback? onShopsDining;
  final VoidCallback? onNearbyServices;
  final VoidCallback? onCarAccessories;
  final VoidCallback? onFilters;
  final VoidCallback? onForecast;

  @override
  State<SmartParkingHomeScreen> createState() => _SmartParkingHomeScreenState();
}

class _SmartParkingHomeScreenState extends State<SmartParkingHomeScreen> {
  static const _background = Color(0xFFF6F8FA);
  static const _navy = Color(0xFF10243E);
  static const _teal = Color(0xFF0E2F3D);
  static const _green = Color(0xFF16A34A);
  static const _muted = Color(0xFF64748B);

  int _selectedNav = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            _buildHeader(),
            const SizedBox(height: 14),
            _buildQuickStatus(),
            const SizedBox(height: 14),
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildHeroCard(),
            const SizedBox(height: 16),
            _buildServices(),
            const SizedBox(height: 16),
            _buildAssistRow(),
            const SizedBox(height: 22),
            _buildSectionHeader('Active & Upcoming', 'Manage'),
            const SizedBox(height: 10),
            _buildActiveBooking(),
            const SizedBox(height: 22),
            _buildSectionHeader('Nearby Hubs', 'See all'),
            const SizedBox(height: 10),
            _buildFeaturedHub(),
            const SizedBox(height: 12),
            _buildCompactHub(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onParkAi,
        backgroundColor: _teal,
        shape: const CircleBorder(),
        child: const Icon(Icons.auto_awesome, color: Color(0xFF34D399)),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 16, color: _green),
                  SizedBox(width: 4),
                  Text(
                    'Thrissur, Kerala, India',
                    style: TextStyle(color: _muted, fontSize: 13),
                  ),
                ],
              ),
              SizedBox(height: 4),
              Text(
                'Good Morning, Alex',
                style: TextStyle(
                  color: _navy,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'Notifications',
          onPressed: widget.onNotifications,
          icon: const Icon(Icons.notifications_none_rounded, color: _navy),
        ),
        const SizedBox(width: 4),
        IconButton(
          tooltip: 'Profile',
          onPressed: widget.onProfile,
          style: IconButton.styleFrom(
            backgroundColor: const Color(0xFFCBD5E1),
            foregroundColor: _navy,
            minimumSize: const Size(42, 42),
          ),
          icon: const Icon(Icons.person_outline),
        ),
      ],
    );
  }

  Widget _buildQuickStatus() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: _cardDecoration(),
            child: const Row(
              children: [
                CircleAvatar(radius: 4, backgroundColor: _green),
                SizedBox(width: 8),
                Text(
                  'KL-08-BN-4021',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFFE0ECFF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Pass',
            style: TextStyle(color: _navy, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFFDCFCE7),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '₹450',
            style: TextStyle(
              color: Color(0xFF166534),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return InkWell(
      onTap: widget.onFindParking,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: const Row(
          children: [
            Icon(Icons.search, color: _muted, size: 20),
            SizedBox(width: 10),
            Text(
              'Where are you parking today?',
              style: TextStyle(color: _muted, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      height: 215,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _navy,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              '84% Open • 42 spots',
              style: TextStyle(
                color: _navy,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const Spacer(),
          const Text(
            'Swaraj Round Hub',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            'Predict & reserve a bay in 10 seconds',
            style: TextStyle(color: Color(0xFFD1D5DB), fontSize: 12),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: widget.onExplore,
              child: const Text('Explore'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServices() {
    final items = [
      (Icons.local_parking, 'Parking', const Color(0xFFDCFCE7)),
      (
        Icons.local_gas_station_outlined,
        'Fuel & Care',
        const Color(0xFFE0ECFF),
      ),
      (Icons.build_outlined, 'Services', const Color(0xFFFEF3C7)),
      (Icons.storefront_outlined, 'Shops & Food', const Color(0xFFEDF2F7)),
      (Icons.shopping_bag_outlined, 'Online Shop', const Color(0xFFDCFCE7)),
      (Icons.call_outlined, 'Road Assist', const Color(0xFFE0ECFF)),
    ];
    final callbacks = [
      widget.onFacilityDetails,
      widget.onPetrolStations,
      widget.onNearbyServices,
      widget.onShopsDining,
      widget.onCarAccessories,
      widget.onRoadAssistance,
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.05,
      ),
      itemBuilder: (_, index) {
        final item = items[index];
        return InkWell(
          onTap: callbacks[index],
          borderRadius: BorderRadius.circular(18),
          child: Container(
            decoration: _cardDecoration(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: item.$3,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: Icon(item.$1, color: _navy, size: 22),
                ),
                const SizedBox(height: 8),
                Text(
                  item.$2,
                  style: const TextStyle(
                    color: Color(0xFF334155),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAssistRow() {
    return Row(
      children: [
        Expanded(
          child: _buildAssistCard(
            icon: Icons.auto_awesome,
            title: 'AI Chatbot',
            subtitle: 'Ask for slots',
            onTap: widget.onParkAi,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildAssistCard(
            icon: Icons.call_outlined,
            title: 'Helpline',
            subtitle: 'Breakdown call',
            onTap: widget.onRoadAssistance,
          ),
        ),
      ],
    );
  }

  Widget _buildAssistCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: _cardDecoration(),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: _teal,
              child: Icon(icon, color: const Color(0xFF34D399), size: 19),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: _navy,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: _muted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: _navy,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        TextButton(
          onPressed: title == 'Nearby Hubs'
              ? widget.onExplore
              : widget.onBookings,
          child: Text(action),
        ),
      ],
    );
  }

  Widget _buildActiveBooking() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          const Icon(Icons.receipt_long_outlined, color: _navy),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Swaraj Round Smart Hub',
                  style: TextStyle(color: _navy, fontWeight: FontWeight.w800),
                ),
                Text(
                  'Today • 2:00 PM – 5:00 PM',
                  style: TextStyle(color: _muted, fontSize: 12),
                ),
              ],
            ),
          ),
          FilledButton(
            onPressed: widget.onBookings,
            child: const Text('Manage'),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedHub() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Thrissur Round Smart Hub',
            style: TextStyle(
              color: _navy,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '18 Free • ₹30/hr • 320 m',
            style: TextStyle(color: _muted, fontSize: 12),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: widget.onFacilityDetails,
              child: const Text('View Details'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactHub() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: const Row(
        children: [
          Icon(Icons.ev_station_outlined, color: _navy),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MG Road Smart Plaza',
                  style: TextStyle(color: _navy, fontWeight: FontWeight.w800),
                ),
                Text(
                  '14 Free • EV Charging • 510 m',
                  style: TextStyle(color: _muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    final items = [
      (Icons.home_outlined, 'Home'),
      (Icons.explore_outlined, 'Explore'),
      (Icons.receipt_long_outlined, 'Bookings'),
      (Icons.person_outline, 'Profile'),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(items.length, (index) {
            final selected = index == _selectedNav;
            return Expanded(
              child: InkWell(
                onTap: () {
                  setState(() => _selectedNav = index);
                  widget.onTabChanged?.call(index);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(items[index].$1, color: selected ? _green : _muted),
                      const SizedBox(height: 2),
                      Text(
                        items[index].$2,
                        style: TextStyle(
                          color: selected ? _green : _muted,
                          fontSize: 11,
                          fontWeight: selected
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }
}
