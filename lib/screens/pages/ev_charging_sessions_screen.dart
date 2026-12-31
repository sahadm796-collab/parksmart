import 'package:material_ui/material_ui.dart';
import 'common_page_widgets.dart';

class EvChargingSessionsScreen extends StatelessWidget {
  const EvChargingSessionsScreen({super.key});

  static const _navy = Color(0xFF0E253D);
  static const _green = Color(0xFF18B86B);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _border = Color(0xFFE4ECF2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SharedScreenHeader(
              title: 'EV Charging Sessions',
              onBack: () => Navigator.maybePop(context),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _green, width: 1.4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _mintBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'CHARGING • 74%',
                          style: TextStyle(color: _mintText, fontWeight: FontWeight.w800, fontSize: 11),
                        ),
                      ),
                      const Icon(Icons.bolt, color: _green),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'KSEB HyperCharge — Punkunnam',
                    style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, color: _navy),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'CCS2 120 kW • 28.4 kWh delivered • Est. 18 min left',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF5A6B7C)),
                  ),
                  const SizedBox(height: 14),
                  const LinearProgressIndicator(
                    value: 0.74,
                    color: _green,
                    backgroundColor: _mintBg,
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '₹511.20',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: _navy),
                      ),
                      FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(backgroundColor: _green),
                        child: const Text('Stop Session'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(
                  child: _MetricBox(title: 'Total Energy', value: '142.8 kWh'),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _MetricBox(title: 'Avg. Tariff', value: '₹18/kWh'),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _border),
              ),
              child: const ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Lulu Mall Kochi — Fast DC', style: TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text('02 Dec • 19.2 kWh'),
                trailing: Text('₹345.60', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const AiFab(),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 1),
    );
  }
}

class _MetricBox extends StatelessWidget {
  final String title;
  final String value;
  const _MetricBox({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE4ECF2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12, color: Color(0xFF5A6B7C))),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF0E253D))),
        ],
      ),
    );
  }
}