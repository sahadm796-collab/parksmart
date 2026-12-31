// File: lib/screens/explore_parking_screen.dart

import 'package:flutter/material.dart';

class ExploreParkingScreen extends StatefulWidget {
  const ExploreParkingScreen({super.key});

  @override
  State<ExploreParkingScreen> createState() => _ExploreParkingScreenState();
}

class _ExploreParkingScreenState extends State<ExploreParkingScreen> {
  int _selectedVehicleIndex = 0;
  bool _isMapView = true;
  int _selectedNavIndex = 1; // Explore tab active

  // Color Palette (matching Home Screen)
  static const Color _bgColor = Color(0xFFF6F8FA);
  static const Color _navyDark = Color(0xFF10243E);
  static const Color _tealDark = Color(0xFF0E2F3D);
  static const Color _greenPrimary = Color(0xFF16A34A);
  static const Color _greenBright = Color(0xFF22C55E);
  static const Color _greenLightBg = Color(0xFFDCFCE7);
  static const Color _blueLightBg = Color(0xFFE0ECFF);
  static const Color _amberLightBg = Color(0xFFFEF3C7);
  static const Color _amberAccent = Color(0xFFF59E0B);
  static const Color _redLightBg = Color(0xFFFEE2E2);
  static const Color _redPrimary = Color(0xFFDC2626);
  static const Color _textSecondary = Color(0xFF64748B);

  final List<_VehicleFilter> _vehicleFilters = const [
    _VehicleFilter('Car', Icons.directions_car_outlined),
    _VehicleFilter('Bike', Icons.two_wheeler_outlined),
    _VehicleFilter('SUV', Icons.airport_shuttle_outlined),
    _VehicleFilter('EV', Icons.ev_station_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchHeader(),
              const SizedBox(height: 14),
              _buildVehicleFilters(),
              const SizedBox(height: 14),
              _buildMapToggleRow(),
              const SizedBox(height: 14),
              if (_isMapView) _buildMapPreview() else const SizedBox.shrink(),
              if (_isMapView) const SizedBox(height: 16),
              _buildFeaturedHubCard(),
              const SizedBox(height: 22),
              _buildSectionHeader('More Spots Around Swaraj Round', 'See all 6'),
              const SizedBox(height: 12),
              _buildMoreSpotCard(
                leadingWidget: const Text(
                  'P',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: _navyDark,
                  ),
                ),
                leadingBg: _greenLightBg,
                title: 'Vadakkunnathan North L...',
                badgeText: '9 Free',
                badgeBg: _greenLightBg,
                badgeTextColor: const Color(0xFF166534),
                subtitle: '240 m • Covered • 4.7 ★',
                price: '₹25/hr',
              ),
              const SizedBox(height: 10),
              _buildMoreSpotCard(
                leadingWidget: const Icon(
                  Icons.ev_station_outlined,
                  color: _navyDark,
                  size: 20,
                ),
                leadingBg: _blueLightBg,
                title: 'MG Road Smart Plaza',
                badgeText: '14 Free',
                badgeBg: _greenLightBg,
                badgeTextColor: const Color(0xFF166534),
                subtitle: '310 m • EV Fast • 4.8 ★',
                price: '₹30/hr',
              ),
              const SizedBox(height: 10),
              _buildMoreSpotCard(
                leadingWidget: const Icon(
                  Icons.directions_car_outlined,
                  color: _navyDark,
                  size: 20,
                ),
                leadingBg: _amberLightBg,
                title: 'Shoranur Rd Valet Bay',
                badgeText: '7 Left',
                badgeBg: _amberLightBg,
                badgeTextColor: const Color(0xFF92400E),
                subtitle: '520 m • 24/7 CCTV • 4.6 ★',
                price: '₹25/hr',
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: _tealDark,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.auto_awesome, color: Color(0xFF34D399), size: 24),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildSearchHeader() {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back, color: _navyDark, size: 20),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: const [
                Icon(Icons.search, color: _navyDark, size: 20),
                SizedBox(width: 10),
                Text(
                  'Thrissur Round',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: _navyDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVehicleFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_vehicleFilters.length, (index) {
          final filter = _vehicleFilters[index];
          final isSelected = _selectedVehicleIndex == index;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedVehicleIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                decoration: BoxDecoration(
                  color: isSelected ? _navyDark : Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: isSelected ? _navyDark : const Color(0xFFE2E8F0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      filter.icon,
                      size: 16,
                      color: isSelected ? Colors.white : _navyDark,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      filter.label,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : _navyDark,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildMapToggleRow() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: const Color(0xFFEDF2F7),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              _buildToggleChip('Map', _isMapView, () => setState(() => _isMapView = true)),
              _buildToggleChip('List', !_isMapView, () => setState(() => _isMapView = false)),
            ],
          ),
        ),
        const Spacer(),
        const Text(
          'Swaraj Round • 6 hubs',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF475569),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleChip(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: _navyDark,
          ),
        ),
      ),
    );
  }

  Widget _buildMapPreview() {
    return Container(
      height: 310,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFEEF2F6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Custom painted schematic map (Swaraj Round style)
          Positioned.fill(
            child: CustomPaint(
              painter: _SwarajRoundMapPainter(),
            ),
          ),

          // Live status badge (Top Left)
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: const [
                  CircleAvatar(radius: 4, backgroundColor: _greenPrimary),
                  SizedBox(width: 6),
                  Text(
                    'Operator Live • 6 hubs',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: _navyDark,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Map controls (Top Right)
          Positioned(
            right: 12,
            top: 12,
            child: Column(
              children: [
                _buildMapControlButton(Icons.add),
                const SizedBox(height: 6),
                _buildMapControlButton(Icons.remove),
                const SizedBox(height: 10),
                _buildMapControlButton(Icons.near_me_outlined),
              ],
            ),
          ),

          // Map Markers
          Positioned(
            left: 72,
            top: 66,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _redLightBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _redPrimary.withOpacity(0.6)),
              ),
              child: const Text(
                'Full',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: _redPrimary,
                ),
              ),
            ),
          ),
          Positioned(
            right: 54,
            top: 90,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: _greenBright,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _navyDark, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: _navyDark.withOpacity(0.18),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Text(
                'P  ₹30',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: _navyDark,
                ),
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 150,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: _greenBright,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.bolt, size: 14, color: _navyDark),
                  Text(
                    '₹35',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: _navyDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 44,
            bottom: 58,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFFCD34D),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _amberAccent, width: 1),
              ),
              child: const Text(
                'P  ₹20',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: _navyDark,
                ),
              ),
            ),
          ),

          // Center Labels
          const Positioned.fill(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Vadakkunnathan',
                    style: TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF166534),
                    ),
                  ),
                  SizedBox(height: 28),
                  Text(
                    'Swaraj Round',
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: _navyDark,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Blue user location dot
          Positioned(
            left: MediaQuery.of(context).size.width * 0.31,
            bottom: 102,
            child: Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.25),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapControlButton(IconData icon) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, size: 18, color: _navyDark),
    );
  }

  Widget _buildFeaturedHubCard() {
    return Container(