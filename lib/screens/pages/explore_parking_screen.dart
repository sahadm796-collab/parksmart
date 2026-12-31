import 'package:material_ui/material_ui.dart';

typedef ExploreTabChanged = void Function(int index);

class ExploreParkingScreen extends StatefulWidget {
  const ExploreParkingScreen({
    super.key,
    this.onTabChanged,
    this.onFacilityDetails,
    this.onBookNow,
  });

  final ExploreTabChanged? onTabChanged;
  final VoidCallback? onFacilityDetails;
  final VoidCallback? onBookNow;

  @override
  State<ExploreParkingScreen> createState() => _ExploreParkingScreenState();
}

class _ExploreParkingScreenState extends State<ExploreParkingScreen> {
  static const _background = Color(0xFFF6F8FA);
  static const _navy = Color(0xFF10243E);
  static const _teal = Color(0xFF0E2F3D);
  static const _green = Color(0xFF16A34A);
  static const _muted = Color(0xFF64748B);

  int _selectedVehicle = 0;
  int _selectedNav = 1;
  bool _isMapView = true;

  final _vehicleFilters = const [
    (label: 'Car', icon: Icons.directions_car_outlined),
    (label: 'Bike', icon: Icons.two_wheeler_outlined),
    (label: 'SUV', icon: Icons.airport_shuttle_outlined),
    (label: 'EV', icon: Icons.ev_station_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            _buildSearchHeader(),
            const SizedBox(height: 14),
            _buildVehicleFilters(),
            const SizedBox(height: 14),
            _buildMapToggleRow(),
            const SizedBox(height: 14),
            if (_isMapView) ...[_buildMapPreview(), const SizedBox(height: 16)],
            _buildFeaturedHub(),
            const SizedBox(height: 22),
            const Text(
              'More Spots Around Swaraj Round',
              style: TextStyle(
                color: _navy,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            _buildSpotRow(
              icon: Icons.local_parking,
              title: 'Vadakkunnathan North',
              subtitle: '240 m • Covered • 4.7 ★',
              price: '₹25/hr',
              badge: '9 Free',
            ),
            const SizedBox(height: 10),
            _buildSpotRow(
              icon: Icons.ev_station_outlined,
              title: 'MG Road Smart Plaza',
              subtitle: '310 m • EV Fast • 4.8 ★',
              price: '₹30/hr',
              badge: '14 Free',
            ),
            const SizedBox(height: 10),
            _buildSpotRow(
              icon: Icons.directions_car_outlined,
              title: 'Shoranur Road Valet Bay',
              subtitle: '520 m • 24/7 CCTV • 4.6 ★',
              price: '₹25/hr',
              badge: '7 Left',
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: _teal,
        shape: const CircleBorder(),
        child: const Icon(Icons.auto_awesome, color: Color(0xFF34D399)),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildSearchHeader() {
    return Row(
      children: [
        IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          style: IconButton.styleFrom(backgroundColor: Colors.white),
          icon: const Icon(Icons.arrow_back, color: _navy),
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
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: _navy, size: 20),
                SizedBox(width: 10),
                Text(
                  'Thrissur Round',
                  style: TextStyle(color: _navy, fontWeight: FontWeight.w500),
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
          final selected = index == _selectedVehicle;
          final item = _vehicleFilters[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              selected: selected,
              onSelected: (_) => setState(() => _selectedVehicle = index),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.icon,
                    size: 16,
                    color: selected ? Colors.white : _navy,
                  ),
                  const SizedBox(width: 6),
                  Text(item.label),
                ],
              ),
              selectedColor: _navy,
              labelStyle: TextStyle(
                color: selected ? Colors.white : _navy,
                fontWeight: FontWeight.w600,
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
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: true, label: Text('Map')),
            ButtonSegment(value: false, label: Text('List')),
          ],
          selected: {_isMapView},
          onSelectionChanged: (selection) =>
              setState(() => _isMapView = selection.first),
        ),
        const Spacer(),
        const Text(
          'Swaraj Round • 6 hubs',
          style: TextStyle(
            color: _muted,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildMapPreview() {
    return Container(
      height: 310,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFEEF2F6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: CustomPaint(
        painter: _SwarajRoundMapPainter(),
        child: Stack(
          children: [
            Positioned(
              left: 12,
              top: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(radius: 4, backgroundColor: _green),
                    SizedBox(width: 6),
                    Text(
                      'Operator Live • 6 hubs',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(right: 54, top: 90, child: _mapMarker('P  ₹30', _green)),
            Positioned(
              left: 72,
              top: 66,
              child: _mapMarker('Full', const Color(0xFFFEE2E2)),
            ),
            Positioned(
              left: 24,
              top: 150,
              child: _mapMarker('EV ₹35', const Color(0xFFDCFCE7)),
            ),
            const Positioned(
              left: 44,
              bottom: 58,
              child: _MapMarker('P  ₹20', Color(0xFFFCD34D)),
            ),
            const Positioned.fill(
              child: Center(
                child: Text(
                  'Swaraj Round',
                  style: TextStyle(color: _navy, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mapMarker(String label, Color background) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _navy, width: 1.5),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: _navy,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _buildFeaturedHub() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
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
            'Swaraj Round • 18 Free • ₹30/hr',
            style: TextStyle(color: _muted, fontSize: 12),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: widget.onFacilityDetails,
                  child: const Text('View Details'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: widget.onBookNow,
                  child: const Text('Book Now'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpotRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required String price,
    required String badge,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFDCFCE7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: _navy),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _navy,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(color: _muted, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Color(0xFF166534),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                price,
                style: const TextStyle(
                  color: _navy,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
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
}

class _SwarajRoundMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 24
      ..style = PaintingStyle.stroke;
    final linePaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..addOval(
        Rect.fromCenter(
          center: Offset(size.width * 0.5, size.height * 0.52),
          width: size.width * 0.72,
          height: size.height * 0.58,
        ),
      );
    canvas.drawPath(path, roadPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MapMarker extends StatelessWidget {
  const _MapMarker(this.label, this.background);

  final String label;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF10243E), width: 1.5),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF10243E),
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
