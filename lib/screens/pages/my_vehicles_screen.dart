import 'package:material_ui/material_ui.dart';
import 'common_page_widgets.dart';

class MyVehiclesScreen extends StatefulWidget {
  const MyVehiclesScreen({super.key});

  @override
  State<MyVehiclesScreen> createState() => _MyVehiclesScreenState();
}

class _MyVehiclesScreenState extends State<MyVehiclesScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _green = Color(0xFF18B86B);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _border = Color(0xFFE4ECF2);

  int _selectedType = 0;
  final _plateController = TextEditingController();
  final _modelController = TextEditingController();

  @override
  void dispose() {
    _plateController.dispose();
    _modelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const types = ['Car', 'EV', 'SUV', 'Bike'];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SharedScreenHeader(
              title: 'My Vehicles',
              onBack: () => Navigator.maybePop(context),
            ),
            const SizedBox(height: 16),
            _VehicleItem(
              name: 'Hyundai Creta',
              plate: 'KL-08-BN-4021',
              badge: 'Default',
              highlighted: true,
            ),
            const SizedBox(height: 10),
            _VehicleItem(
              name: 'Tata Nexon EV',
              plate: 'KL-07-CX-9102',
              badge: 'EV',
              highlighted: false,
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Add Vehicle Quickly',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15.5, color: _navy),
                      ),
                      Text('ANPR Ready', style: TextStyle(color: _mintText, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: List.generate(types.length, (i) {
                      final active = i == _selectedType;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(right: i == types.length - 1 ? 0 : 8),
                          child: ChoiceChip(
                            label: Text(types[i]),
                            selected: active,
                            selectedColor: _navy,
                            labelStyle: TextStyle(
                              color: active ? Colors.white : _navy,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) => setState(() => _selectedType = i),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _plateController,
                    decoration: const InputDecoration(
                      hintText: 'Registration (e.g. KL-08-AB-1234)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _modelController,
                    decoration: const InputDecoration(
                      hintText: 'Model (e.g. Maruti Baleno)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Vehicle saved')),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Save Vehicle', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const AiFab(),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 3),
    );
  }
}

class _VehicleItem extends StatelessWidget {
  final String name;
  final String plate;
  final String badge;
  final bool highlighted;

  const _VehicleItem({
    required this.name,
    required this.plate,
    required this.badge,
    required this.highlighted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: highlighted ? const Color(0xFF18B86B) : const Color(0xFFE4ECF2),
          width: highlighted ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFE7F7EE),
            child: Icon(Icons.directions_car, color: Color(0xFF138A52)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF0E253D))),
                Text(plate, style: const TextStyle(fontSize: 12, color: Color(0xFF5A6B7C))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _MyVehiclesScreenState._mintBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              badge,
              style: const TextStyle(
                color: _MyVehiclesScreenState._mintText,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}