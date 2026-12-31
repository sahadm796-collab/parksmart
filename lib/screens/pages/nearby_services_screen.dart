import 'package:material_ui/material_ui.dart';

class NearbyServicesScreen extends StatefulWidget {
  const NearbyServicesScreen({super.key});

  @override
  State<NearbyServicesScreen> createState() => _NearbyServicesScreenState();
}

class _NearbyServicesScreenState extends State<NearbyServicesScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _border = Color(0xFFE4ECF2);

  int? _selectedCategoryIndex;

  final List<_CategoryTileData> _categories = const [
    _CategoryTileData(
      title: 'Petrol & EV',
      subtitle: 'Fuel & Chargers',
      icon: Icons.local_gas_station_outlined,
      iconBg: Color(0xFFEEF2F7),
      iconColor: Color(0xFF334E68),
    ),
    _CategoryTileData(
      title: 'Car Care',
      subtitle: 'Wash & Repair',
      icon: Icons.directions_car_outlined,
      iconBg: Color(0xFFE7F7EE),
      iconColor: Color(0xFF138A52),
    ),
    _CategoryTileData(
      title: 'Shops & Malls',
      subtitle: 'Malls & Stores',
      icon: Icons.storefront_outlined,
      iconBg: Color(0xFFF3F0FA),
      iconColor: Color(0xFF5C4B99),
    ),
    _CategoryTileData(
      title: 'Dining & Cafes',
      subtitle: 'Valet Dining',
      icon: Icons.restaurant,
      iconBg: Color(0xFFFCF4E6),
      iconColor: Color(0xFFB57A19),
    ),
  ];

  final List<_ServiceItemData> _services = const [
    _ServiceItemData(
      category: 'Petrol & EV',
      badge: 'EV Charging',
      badgeBg: Color(0xFFE7F7EE),
      badgeColor: Color(0xFF138A52),
      name: 'KSEB Fast Charger',
      meta: '650 m • ★ 4.8 • 60 kW CCS2',
      price: '₹18/kWh',
      icon: Icons.ev_station,
    ),
    _ServiceItemData(
      category: 'Petrol & EV',
      badge: 'Petrol Pump',
      badgeBg: Color(0xFFEFF4FA),
      badgeColor: Color(0xFF2B5B84),
      name: 'IndianOil — Swaraj Round',
      meta: '380 m • ★ 4.6 • Open 24h',
      price: '₹107.4/L',
      icon: Icons.local_gas_station,
    ),
    _ServiceItemData(
      category: 'Dining & Cafes',
      badge: 'Restaurant',
      badgeBg: Color(0xFFFCF4E6),
      badgeColor: Color(0xFFB57A19),
      name: 'Bharat Hotel & Cafe',
      meta: '290 m • ★ 4.7 • Valet Parking',
      price: '₹350 avg',
      icon: Icons.restaurant_menu,
    ),
    _ServiceItemData(
      category: 'Car Care',
      badge: 'Car Care',
      badgeBg: Color(0xFFEFF4FA),
      badgeColor: Color(0xFF2B5B84),
      name: '3M Car Care — MG Road',
      meta: '1.4 km • ★ 4.9 • Foam Wash',
      price: '₹499',
      icon: Icons.local_car_wash,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredServices = _selectedCategoryIndex == null
        ? _services
        : _services
              .where(
                (s) => s.category == _categories[_selectedCategoryIndex!].title,
              )
              .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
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
                  'Nearby Services',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                InkWell(
                  onTap: () => setState(() => _selectedCategoryIndex = null),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _mintBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on, size: 15, color: _mintText),
                        SizedBox(width: 4),
                        Text(
                          'Thrissur, Kerala',
                          style: TextStyle(
                            color: _mintText,
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Category 2x2 Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 2.05,
              ),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = _selectedCategoryIndex == index;

                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedCategoryIndex = isSelected ? null : index;
                    });
                  },
                  borderRadius: BorderRadius.circular(22),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isSelected ? _navy : _border,
                        width: isSelected ? 1.8 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: cat.iconBg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(cat.icon, color: cat.iconColor, size: 22),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cat.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: _navy,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                cat.subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: _slate,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),

            // 24/7 Road Assistance Banner
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _navy,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'SOS',
                          style: TextStyle(
                            color: Color(0xFF4BE39A),
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '24/7 Road Assistance',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Breakdown call, battery jump, flat tyre & towing',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Opening Road Assistance...'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.build_outlined, size: 17),
                          label: const Text('Request Help'),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF283F56),
                            foregroundColor: Colors.white,
                            minimumSize: const Size.fromHeight(46),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Calling 24/7 Helpline...'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.phone_outlined, size: 17),
                          label: const Text('Call Helpline'),
                          style: FilledButton.styleFrom(
                            backgroundColor: _green,
                            foregroundColor: Colors.white,
                            minimumSize: const Size.fromHeight(46),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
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

            // Online Car Accessories Tile
            InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Marketplace...')),
                );
              },
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: _border),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: _mintBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        color: _mintText,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Online Car Accessories',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: _navy,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Dashcams, tyre inflators & wash kits',
                            style: TextStyle(fontSize: 12.5, color: _slate),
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

            // Service Listings
            ...filteredServices.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: _border),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF1F7),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Icon(item.icon, color: _navy, size: 30),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: item.badgeBg,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    item.badge,
                                    style: TextStyle(
                                      color: item.badgeColor,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Text(
                                  item.price,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w800,
                                    color: _navy,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: _navy,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    item.meta,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: _slate,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                FilledButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Navigating to ${item.name}...',
                                        ),
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.near_me_outlined,
                                    size: 15,
                                  ),
                                  label: const Text('Go'),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFFEDF3F8),
                                    foregroundColor: _navy,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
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
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: _navy,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.auto_awesome),
      ),
      bottomNavigationBar: const _NearbyBottomNav(currentIndex: 1),
    );
  }
}

class _CategoryTileData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const _CategoryTileData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });
}

class _ServiceItemData {
  final String category;
  final String badge;
  final Color badgeBg;
  final Color badgeColor;
  final String name;
  final String meta;
  final String price;
  final IconData icon;

  const _ServiceItemData({
    required this.category,
    required this.badge,
    required this.badgeBg,
    required this.badgeColor,
    required this.name,
    required this.meta,
    required this.price,
    required this.icon,
  });
}

class _NearbyBottomNav extends StatelessWidget {
  final int currentIndex;
  const _NearbyBottomNav({required this.currentIndex});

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
          return Column(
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
          );
        }),
      ),
    );
  }
}
