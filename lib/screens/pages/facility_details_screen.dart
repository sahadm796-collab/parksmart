import 'package:material_ui/material_ui.dart';

typedef TabChangedCallback = void Function(int index);

class FacilityDetailsScreen extends StatefulWidget {
  const FacilityDetailsScreen({super.key, this.onBookNow, this.onTabChanged});

  final VoidCallback? onBookNow;
  final TabChangedCallback? onTabChanged;

  @override
  State<FacilityDetailsScreen> createState() => _FacilityDetailsScreenState();
}

class _FacilityDetailsScreenState extends State<FacilityDetailsScreen> {
  static const _background = Color(0xFFF6F8FA);
  static const _navy = Color(0xFF10243E);
  static const _teal = Color(0xFF0E2F3D);
  static const _green = Color(0xFF16A34A);
  static const _muted = Color(0xFF64748B);

  int _selectedVehicle = 0;
  int _selectedFloor = 0;
  int _selectedDuration = 2;
  int _selectedSpot = 3;
  int _selectedTab = 1;

  final _vehicles = const [
    (label: 'Car', rate: 30, icon: Icons.directions_car_outlined),
    (label: 'Bike', rate: 10, icon: Icons.two_wheeler_outlined),
    (label: 'SUV', rate: 40, icon: Icons.airport_shuttle_outlined),
    (label: 'EV', rate: 35, icon: Icons.ev_station_outlined),
  ];

  final _durations = const [
    (label: '1h', hours: 1),
    (label: '2h', hours: 2),
    (label: '3h', hours: 3),
    (label: 'Day', hours: 8),
  ];

  final _spots = const [
    ('A-01', false),
    ('A-02', true),
    ('A-03', false),
    ('A-04', true),
    ('B-01', true),
    ('B-02', false),
    ('B-03', true),
    ('B-04', true),
  ];

  int get _total =>
      _vehicles[_selectedVehicle].rate * _durations[_selectedDuration].hours;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.chevron_left, color: _navy),
        ),
        title: const Text(
          'Facility Details',
          style: TextStyle(color: _navy, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            _facilityCard(),
            const SizedBox(height: 16),
            _spotFinderCard(),
          ],
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [_bookingBar(), _bottomNavigation()],
      ),
    );
  }

  Widget _facilityCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              height: 170,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1590674899484-d5640e854abe'
                    '?auto=format&fit=crop&w=900&q=80',
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        Container(color: const Color(0xFFCBD5E1)),
                  ),
                  Positioned(
                    left: 12,
                    top: 12,
                    child: _badge(
                      '18 / 60 Free',
                      const Color(0xFFDCFCE7),
                      const Color(0xFF166534),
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
              color: _navy,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Swaraj Round East, Thrissur, Kerala 680001, India\nOpen 24 Hours',
            style: TextStyle(color: _muted, fontSize: 12, height: 1.35),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Amenity(icon: Icons.ev_station_outlined, label: 'EV Charging'),
              _Amenity(icon: Icons.videocam_outlined, label: '24/7 CCTV'),
              _Amenity(icon: Icons.roofing_outlined, label: 'Covered'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _spotFinderCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Interactive Spot Finder',
            style: TextStyle(
              color: _navy,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          _vehicleSelector(),
          const SizedBox(height: 14),
          _floorSelector(),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: const [
              _Legend(color: _green, label: 'Available'),
              _Legend(color: Colors.red, label: 'Occupied'),
              _Legend(color: Color(0xFF93C5FD), label: 'Reserved'),
              _Legend(color: _navy, label: 'Picked'),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _spots.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.15,
            ),
            itemBuilder: (_, index) => _spotTile(index),
          ),
          const SizedBox(height: 16),
          const Text(
            'Duration',
            style: TextStyle(color: _navy, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(_durations.length, (index) {
              final selected = index == _selectedDuration;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: index == 3 ? 0 : 6),
                  child: ChoiceChip(
                    label: Text(_durations[index].label),
                    selected: selected,
                    onSelected: (_) =>
                        setState(() => _selectedDuration = index),
                    selectedColor: _navy,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : _navy,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _vehicleSelector() {
    return Row(
      children: List.generate(_vehicles.length, (index) {
        final selected = index == _selectedVehicle;
        final item = _vehicles[index];
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == 3 ? 0 : 6),
            child: InkWell(
              onTap: () => setState(() => _selectedVehicle = index),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: selected ? _navy : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: selected ? _navy : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      item.icon,
                      size: 18,
                      color: selected ? Colors.white : _navy,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${item.label} ₹${item.rate}',
                      style: TextStyle(
                        color: selected ? Colors.white : _navy,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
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

  Widget _floorSelector() {
    final floors = ['P1 Covered', 'P2 EV', 'Roof'];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: List.generate(floors.length, (index) {
          final selected = index == _selectedFloor;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _selectedFloor = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 9),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  floors[index],
                  style: TextStyle(
                    color: selected ? _navy : _muted,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _spotTile(int index) {
    final selected = index == _selectedSpot;
    final available = _spots[index].$2;
    final color = selected
        ? _navy
        : available
        ? _green
        : Colors.red;
    return InkWell(
      onTap: available ? () => setState(() => _selectedSpot = index) : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          _spots[index].$1,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  Widget _bookingBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Selected parking',
                  style: TextStyle(color: _muted, fontSize: 11),
                ),
                Text(
                  '${_spots[_selectedSpot].$1} • ₹$_total',
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: widget.onBookNow,
            style: ElevatedButton.styleFrom(
              backgroundColor: _teal,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
            child: const Text('Book Now'),
          ),
        ],
      ),
    );
  }

  Widget _bottomNavigation() {
    final labels = ['Home', 'Explore', 'Bookings', 'Profile'];
    final icons = [
      Icons.home_outlined,
      Icons.explore_outlined,
      Icons.calendar_month_outlined,
      Icons.person_outline,
    ];

    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
        ),
        child: Row(
          children: List.generate(labels.length, (index) {
            final selected = index == _selectedTab;
            return Expanded(
              child: InkWell(
                onTap: () {
                  setState(() => _selectedTab = index);
                  widget.onTabChanged?.call(index);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icons[index],
                        color: selected ? _green : _muted,
                        size: 22,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        labels[index],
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
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  Widget _badge(String text, Color background, Color foreground) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: foreground,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Amenity extends StatelessWidget {
  const _Amenity({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFF64748B)),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(color: Color(0xFF64748B), fontSize: 11),
        ),
      ],
    );
  }
}
