import 'package:material_ui/material_ui.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mint = Color(0xFF4BE39A);
  static const _border = Color(0xFFE4ECF2);
  static const _softBtn = Color(0xFFEDF3F8);

  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = const [
    'All',
    'Accessories',
    'Cleaning',
    'Safety',
    'Travel',
  ];

  int _selectedCategoryIndex = 0;
  final Map<String, int> _cartCounts = {
    'Ceramic Wash Kit': 1,
    'Digital Inflator': 1,
  };

  final List<_ProductItem> _products = const [
    _ProductItem(
      id: 'dashcam',
      name: '70mai Smart Dash Cam',
      category: 'Accessories',
      subtitle: '2K HDR • Parking Surveillance',
      price: 5499,
      icon: Icons.videocam_outlined,
      featured: true,
    ),
    _ProductItem(
      id: 'wash',
      name: 'Ceramic Wash Kit',
      category: 'Cleaning',
      subtitle: 'Foam + Microfiber + Sealant',
      price: 799,
      icon: Icons.cleaning_services_outlined,
    ),
    _ProductItem(
      id: 'inflator',
      name: 'Digital Inflator',
      category: 'Safety',
      subtitle: 'Auto-stop LED Compressor',
      price: 2199,
      icon: Icons.speed_outlined,
    ),
    _ProductItem(
      id: 'organizer',
      name: 'Seat Organizer',
      category: 'Travel',
      subtitle: 'Felt Multi-Pocket Caddy',
      price: 1249,
      icon: Icons.work_outline,
    ),
    _ProductItem(
      id: 'mount',
      name: 'MagSafe Car Mount',
      category: 'Accessories',
      subtitle: 'Vent Lock Magnetic Grip',
      price: 999,
      icon: Icons.smartphone_outlined,
    ),
  ];

  int get _totalCartItems =>
      _cartCounts.values.fold(0, (sum, count) => sum + count);

  void _addToCart(String name) {
    setState(() {
      _cartCounts[name] = (_cartCounts[name] ?? 0) + 1;
    });
  }

  String _formatPrice(int amount) {
    final s = amount.toString();
    if (s.length <= 3) return '₹$s';
    final last3 = s.substring(s.length - 3);
    final rest = s.substring(0, s.length - 3);
    return '₹$rest,$last3';
  }

  IconData _categoryIcon(String label) {
    switch (label) {
      case 'All':
        return Icons.grid_view_rounded;
      case 'Accessories':
        return Icons.directions_car_outlined;
      case 'Cleaning':
        return Icons.auto_awesome_outlined;
      case 'Safety':
        return Icons.verified_user_outlined;
      default:
        return Icons.luggage_outlined;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final activeCategory = _categories[_selectedCategoryIndex];

    final featured = _products.firstWhere((p) => p.featured);
    final gridItems = _products.where((p) {
      if (p.featured && query.isEmpty && activeCategory == 'All') return false;
      final matchesCat =
          activeCategory == 'All' || p.category == activeCategory;
      final matchesQuery =
          query.isEmpty ||
          p.name.toLowerCase().contains(query) ||
          p.category.toLowerCase().contains(query);
      return matchesCat && matchesQuery;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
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
                  'Marketplace',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: _border),
                      ),
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        color: _navy,
                        size: 21,
                      ),
                    ),
                    if (_totalCartItems > 0)
                      Positioned(
                        top: -3,
                        right: -3,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: _green,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '$_totalCartItems',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Search Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: _border),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: _slate, size: 22),
                  hintText: 'Search dash cams, car care, inflators...',
                  hintStyle: TextStyle(color: Color(0xFF9AA8B6), fontSize: 14),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Category Chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final label = _categories[index];
                  final selected = index == _selectedCategoryIndex;
                  return InkWell(
                    onTap: () => setState(() => _selectedCategoryIndex = index),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: selected ? _navy : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: selected ? _navy : _border),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _categoryIcon(label),
                            size: 16,
                            color: selected ? Colors.white : _navy,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            label,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: selected ? Colors.white : _navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Featured Essential Banner
            if (query.isEmpty && activeCategory == 'All') ...[
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: _navy,
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'FEATURED ESSENTIAL',
                            style: TextStyle(
                              color: _mint,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.7,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            featured.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            featured.subtitle,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12.5,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Text(
                                _formatPrice(featured.price),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(width: 12),
                              FilledButton(
                                onPressed: () => _addToCart(featured.name),
                                style: FilledButton.styleFrom(
                                  backgroundColor: _green,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                ),
                                child: Text(
                                  _cartCounts[featured.name] != null
                                      ? '+ Add (${_cartCounts[featured.name]})'
                                      : '+ Add',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 102,
                      height: 102,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(featured.icon, size: 46, color: _navy),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Product Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: gridItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.64,
              ),
              itemBuilder: (context, index) {
                final item = gridItems[index];
                final count = _cartCounts[item.name] ?? 0;

                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: _border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F6F9),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Icon(item.icon, size: 54, color: _navy),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item.category,
                        style: const TextStyle(
                          fontSize: 12,
                          color: _slate,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _navy,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatPrice(item.price),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: _navy,
                            ),
                          ),
                          InkWell(
                            onTap: () => _addToCart(item.name),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: _softBtn,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                count > 0 ? '+ Add ($count)' : '+ Add',
                                style: const TextStyle(
                                  color: _navy,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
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
      bottomNavigationBar: const _MarketplaceBottomNav(currentIndex: 1),
    );
  }
}

class _ProductItem {
  final String id;
  final String name;
  final String category;
  final String subtitle;
  final int price;
  final IconData icon;
  final bool featured;

  const _ProductItem({
    required this.id,
    required this.name,
    required this.category,
    required this.subtitle,
    required this.price,
    required this.icon,
    this.featured = false,
  });
}

class _MarketplaceBottomNav extends StatelessWidget {
  final int currentIndex;
  const _MarketplaceBottomNav({required this.currentIndex});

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
