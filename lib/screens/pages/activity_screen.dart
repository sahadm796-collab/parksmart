import 'package:material_ui/material_ui.dart';

import 'common_page_widgets.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key, this.onTabChanged});

  final ValueChanged<int>? onTabChanged;

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _green = Color(0xFF18B86B);
  static const _mint = Color(0xFF4BE39A);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);

  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    const tabs = ['All', 'Active', 'Receipts'];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SharedScreenHeader(
              title: 'Activity',
              onBack: () => Navigator.maybePop(context),
              trailing: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.filter_list, color: _navy),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(tabs.length, (i) {
                final active = i == _tab;
                return Padding(
                  padding: EdgeInsets.only(right: i == tabs.length - 1 ? 0 : 8),
                  child: ChoiceChip(
                    label: Text(tabs[i]),
                    selected: active,
                    selectedColor: _navy,
                    labelStyle: TextStyle(color: active ? Colors.white : _navy),
                    onSelected: (_) => setState(() => _tab = i),
                  ),
                );
              }),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _navy,
                borderRadius: BorderRadius.circular(24),
              ),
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
                          color: _mintBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'ACTIVE SESSION',
                          style: TextStyle(
                            color: _mintText,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const Text(
                        '01:42:18',
                        style: TextStyle(
                          color: _mint,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Thrissur Round Hub • Bay A-04',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () {},
                          style: FilledButton.styleFrom(
                            backgroundColor: _green,
                          ),
                          child: const Text('QR Pass'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white30),
                          ),
                          child: const Text('Extend Time'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const _HistoryRow(
              title: 'Lulu Mall Kochi — P2',
              subtitle: '02 Dec • ₹120.00 • UPI',
              badge: 'Receipt',
            ),
            const SizedBox(height: 10),
            const _HistoryRow(
              title: 'KSEB HyperCharge',
              subtitle: '28 Nov • ₹511.20 • EV',
              badge: 'Paid',
            ),
          ],
        ),
      ),
      floatingActionButton: const AiFab(),
      bottomNavigationBar: SharedBottomNav(
        currentIndex: 2,
        onTap: widget.onTabChanged,
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badge;

  const _HistoryRow({
    required this.title,
    required this.subtitle,
    required this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE4ECF2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0E253D),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Color(0xFF5A6B7C)),
              ),
            ],
          ),
          Chip(label: Text(badge)),
        ],
      ),
    );
  }
}
