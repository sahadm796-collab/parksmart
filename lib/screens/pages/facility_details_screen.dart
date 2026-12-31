// File: lib/screens/facility_details_screen.dart

import 'package:flutter/material.dart';

class FacilityDetailsScreen extends StatefulWidget {
  const FacilityDetailsScreen({super.key});

  @override
  State<FacilityDetailsScreen> createState() => _FacilityDetailsScreenState();
}

enum _SpotStatus { available, occupied, reserved, picked }

class _FacilityDetailsScreenState extends State<FacilityDetailsScreen> {
  int _selectedVehicleIndex = 0;
  int _selectedFloorIndex = 0;
  int _selectedDurationIndex = 2; // 3h
  int _selectedNavIndex = 1; // Explore
  String _selectedSlotId = 'A-04';

  // Palette (consistent with Home & Explore screens)
  static const Color _bgColor = Color(0xFFF6F8FA);
  static const Color _navyDark = Color(0xFF10243E);
  static const Color _tealDark = Color(0xFF0E2F3D);
  static const Color _greenPrimary = Color(0xFF16A34A);
  static const Color _greenLightBg = Color(0xFFDCFCE7);
  static const Color _redPrimary = Color(0xFFEF4444);
  static const Color _redLightBg = Color(0xFFFEE2E2);
  static const Color _reservedBlue = Color(0xFF93C5FD);
  static const Color _reservedBg = Color(0xFFEFF6FF);
  static const Color _textSecondary = Color(0xFF64748B);

  final List<_VehicleRate> _vehicleRates = const [
    _VehicleRate('Car', '₹30', 30, Icons.directions_car_outlined),
    _VehicleRate('Bike', '₹10', 10, Icons.two_wheeler_outlined),
    _VehicleRate('SUV', '₹40', 40, Icons.airport_shuttle_outlined),
    _VehicleRate('EV', '₹35', 35, Icons.ev_station_outlined),
  ];

  final List<String> _floors = const [
    'P1 Covered (10)',
    'P2 EV (6)',
    'Roof (2)',
  ];

  final List<_DurationOption> _durations = const [
    _DurationOption('1h', 1),
    _DurationOption('2h', 2),
    _DurationOption('3h', 3),
    _DurationOption('Day', 8),
  ];

  final List<_ParkingSpot> _spots = const [
    // Row A
    _ParkingSpot('A-01', '', _SpotStatus.occupied, showCarIcon: true),
    _ParkingSpot('A-02', 'Free', _SpotStatus.available),
    _ParkingSpot('A-03', 'Rsrv', _SpotStatus.reserved),
    _ParkingSpot('A-04', 'Picked', _SpotStatus.picked),
    // Row B
    _ParkingSpot('B-01', 'EV', _SpotStatus.available),
    _ParkingSpot('B-02', '', _SpotStatus.occupied, showCarIcon: true),
    _ParkingSpot('B-03', 'EV', _SpotStatus.available),
    _ParkingSpot('B-04', 'Wide', _SpotStatus.available),
    // Row C
    _ParkingSpot('C-01', 'Rsrv', _SpotStatus.reserved),
    _ParkingSpot('C-02', 'Free', _SpotStatus.available),
    _ParkingSpot('C-03', '', _SpotStatus.occupied, showCarIcon: true),
    _ParkingSpot('C-04', 'Free', _SpotStatus.available),
  ];

  int get _totalPrice {
    final rate = _vehicleRates[_selectedVehicleIndex].hourlyRate;
    final multiplier = _durations[_selectedDurationIndex].multiplier;
    return rate * multiplier;
  }

  String get _floorSummaryLabel {
    switch (_selectedFloorIndex) {
      case 1:
        return 'Level P2';
      case 2:
        return 'Roof Deck';
      default:
        return 'Level P1';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              const SizedBox(height: 14),
              _buildFacilityHeaderCard(),
              const SizedBox(height: 16),
              _buildSpotFinderCard(),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 74),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: _tealDark,
          shape: const CircleBorder(),
          elevation: 4,
          child: const Icon(Icons.auto_awesome, color: Color(0xFF34D399), size: 22),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildBookingBar(),
          _buildBottomNavBar(),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Container(
            width: 40,
            height: 40,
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
            child: const Icon(Icons.chevron_left, color: _navyDark, size: 24),
          ),
        ),
        const Spacer(),
        const Text(
          'Facility Details',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: _navyDark,
          ),
        ),
      ],
    );
  }

  Widget _buildFacilityHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              height: 175,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1590674899484-d5640e854abe?auto=format&fit=crop&w=900&q=80',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: const Color(0xFFCBD5E1)),
                  ),
                  Positioned(
                    left: 12,
                    top: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: _greenLightBg.withOpacity(0.96),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Text(
                        '18 / 60 Free',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF166534),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 12,
                    top: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: _navyDark.withOpacity(0.86),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        '${_vehicleRates[_selectedVehicleIndex].priceLabel}/hr',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Thrissur Round Smart Hub',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: _navyDark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Swaraj Round East, Thrissur, Kerala 680001 • Open\n24 Hours',
            style: TextStyle(
              fontSize: 12,
              color: _textSecondary,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _AmenityChip(icon: Icons.ev_station_outlined, label: 'EV Charging'),
              _AmenityChip(icon: Icons.videocam_outlined, label: '24/7 CCTV'),
              _AmenityChip(icon: Icons.roofing_outlined, label: 'Covered'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpotFinderCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Interactive Spot Finder',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: _navyDark,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _greenLightBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Live',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF166534),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          const Text(
            'AI Forecast: 84% open now • Fills by 5:30 PM',
            style: TextStyle(fontSize: 11.5, color: _textSecondary),
          ),
          const SizedBox(height: 14),
          _buildVehicleRateSelector(),
          const SizedBox(height: 14),
          _buildFloorTabs(),
          const SizedBox(height: 14),
          _buildLegendRow(),
          const SizedBox(height: 12),
          _buildSpotGridContainer(),
          const SizedBox(height: 16),
          _buildDurationRow(),
        ],
      ),
    );
  }

  Widget _buildVehicleRateSelector() {
    return Row(
      children: List.generate(_vehicleRates.length, (index) {
        final item = _vehicleRates[index];
        final isSelected = _selectedVehicleIndex == index;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == _vehicleRates.length - 1 ? 0 : 6),
            child: GestureDetector(
              onTap: () => setState(() => _selectedVehicleIndex = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? _navyDark : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? _navyDark : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      item.icon,
                      size: 18,
                      color: isSelected ? Colors.white : _navyDark,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${item.label} •${item.priceLabel}',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : _navyDark,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildFloorTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: List.generate(_floors.length, (index) {
          final isSelected = _selectedFloorIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedFloorIndex = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  _floors[index],
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? _navyDark : _textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildLegendRow() {
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      children: const [
        _LegendItem(color: Color(0xFF22C55E), label: 'Available'),
        _LegendItem(color: _redPrimary, label: 'Occupied'),
        _LegendItem(color: _reservedBlue, label: 'Reserved'),
        _LegendItem(color: _navyDark, label: 'Picked'),
      ],
    );
  }

  Widget _buildSpotGridContainer() {
    final rowA = _spots.sublist(0, 4);
    final rowB = _spots.sublist(4, 8);
    final rowC = _spots.sublist(8, 12);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.elevator_outlined, size: 13, color: _textSecondary),
                    SizedBox(width: 4),
                    Text(
                      'Lift Lobby',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: _textSecondary),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _greenLightBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.bolt, size: 12, color: _greenPrimary),
                    SizedBox(width: 2),
                    Text(
                      'EV Zone B',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF166534)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildSpotRow(rowA),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('GATE IN', style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: _textSecondary, letterSpacing: 0.5)),
              Icon(Icons.arrow_forward, size: 12, color: _textSecondary),
              Text('MAIN LANE', style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: _textSecondary, letterSpacing: 0.5)),
              Icon(Icons.arrow_forward, size: 12, color: _textSecondary),