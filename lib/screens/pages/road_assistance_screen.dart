import 'package:material_ui/material_ui.dart';

class RoadAssistanceScreen extends StatefulWidget {
  const RoadAssistanceScreen({super.key});

  @override
  State<RoadAssistanceScreen> createState() => _RoadAssistanceScreenState();
}

class _RoadAssistanceScreenState extends State<RoadAssistanceScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _border = Color(0xFFE4ECF2);

  final List<_AssistanceOption> _options = const [
    _AssistanceOption(
      title: 'Battery Jump',
      price: 349,
      icon: Icons.battery_charging_full,
    ),
    _AssistanceOption(title: 'Flat Tyre', price: 399, icon: Icons.tire_repair),
    _AssistanceOption(
      title: 'Flatbed Tow',
      price: 1199,
      icon: Icons.car_crash_outlined,
    ),
    _AssistanceOption(
      title: 'Fuel / EV Boost',
      price: 299,
      icon: Icons.ev_station_outlined,
    ),
  ];

  int _selectedIndex = 0;
  String? _otherIssueNote;

  Future<void> _openDescribeDialog() async {
    final controller = TextEditingController(text: _otherIssueNote ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Describe Other Issue'),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'e.g., Locked keys inside, overheating, starter issue...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            style: FilledButton.styleFrom(backgroundColor: _navy),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result != null && result.isNotEmpty) {
      setState(() => _otherIssueNote = result);
    }
  }

  String _formatPrice(int amount) {
    final s = amount.toString();
    if (s.length <= 3) return '₹$s';
    final last3 = s.substring(s.length - 3);
    final rest = s.substring(0, s.length - 3);
    return '₹$rest,$last3';
  }

  @override
  Widget build(BuildContext context) {
    final selected = _options[_selectedIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => Navigator.maybePop(context),
                  borderRadius: BorderRadius.circular(22),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: _border),
                    ),
                    child: const Icon(Icons.chevron_left, color: _navy),
                  ),
                ),
                const Text(
                  'Road Assistance',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _mintBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '24/7 Live',
                    style: TextStyle(
                      color: _mintText,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Nearest Patrol Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _navy,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'NEAREST PATROL • 8 MIN AWAY',
                              style: TextStyle(
                                color: Color(0xFF4BE39A),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.6,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Swaraj Round East, Thrissur, Kerala, India',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.gps_fixed,
                          color: Color(0xFF4BE39A),
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Divider(height: 1, color: Colors.white12),
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.directions_car_outlined,
                            color: Colors.white70,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Hyundai Creta',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13.5,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'KL-08-BN-4021',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Assistance Options Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: _border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'What do you need help with?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _navy,
                    ),
                  ),
                  const SizedBox(height: 14),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _options.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.02,
                        ),
                    itemBuilder: (context, index) {
                      final item = _options[index];
                      final isSelected = index == _selectedIndex;
                      return InkWell(
                        onTap: () => setState(() => _selectedIndex = index),
                        borderRadius: BorderRadius.circular(22),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFF3F8FC)
                                : const Color(0xFFFAFBFD),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: isSelected ? _navy : _border,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(item.icon, color: _navy, size: 26),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: _navy,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _formatPrice(item.price),
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      color: _slate,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  InkWell(
                    onTap: _openDescribeDialog,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAFBFD),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: _border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.build_outlined,
                            color: _navy,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _otherIssueNote ?? 'Other Issue',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                                color: _navy,
                              ),
                            ),
                          ),
                          const Text(
                            'Describe',
                            style: TextStyle(color: _slate, fontSize: 13.5),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // SOS CTA
            FilledButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'SOS requested: ${selected.title} (${_formatPrice(selected.price)})',
                    ),
                  ),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 1.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'SOS',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Request ${selected.title} • ${_formatPrice(selected.price)}',
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Helpline CTA
            OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Dialing 24/7 Road Assistance Helpline...'),
                  ),
                );
              },
              icon: const Icon(Icons.phone_outlined, size: 19),
              label: const Text('Call 24/7 Helpline'),
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: _navy,
                side: const BorderSide(color: _border),
                minimumSize: const Size.fromHeight(54),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(27),
                ),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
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
      bottomNavigationBar: const _RoadBottomNav(currentIndex: 1),
    );
  }
}

class _AssistanceOption {
  final String title;
  final int price;
  final IconData icon;

  const _AssistanceOption({
    required this.title,
    required this.price,
    required this.icon,
  });
}

class _RoadBottomNav extends StatelessWidget {
  final int currentIndex;
  const _RoadBottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.home_outlined, 'Home'),
      (Icons.explore_outlined, 'Explore'),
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
