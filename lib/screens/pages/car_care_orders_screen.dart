import 'package:material_ui/material_ui.dart';
import 'common_page_widgets.dart';

class CarCareOrdersScreen extends StatefulWidget {
  const CarCareOrdersScreen({super.key});

  @override
  State<CarCareOrdersScreen> createState() => _CarCareOrdersScreenState();
}

class _CarCareOrdersScreenState extends State<CarCareOrdersScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _border = Color(0xFFE4ECF2);

  int _filter = 0;

  @override
  Widget build(BuildContext context) {
    const filters = ['All', 'Active', 'Completed'];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SharedScreenHeader(
              title: 'Car Care Orders',
              onBack: () => Navigator.maybePop(context),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _border),
              ),
              child: const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: Color(0xFFE7F7EE),
                  child: Icon(Icons.local_car_wash, color: Color(0xFF138A52)),
                ),
                title: Text('3M Car Care — MG Road', style: TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text('Ceramic Foam Wash • Slot 2:30 PM'),
                trailing: Text('₹499', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _border),
              ),
              child: const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: Color(0xFFEFF4FA),
                  child: Icon(Icons.build_outlined, color: _navy),
                ),
                title: Text('Bosch Car Service', style: TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text('Wheel Alignment & AC Check'),
                trailing: Text('₹1,250', style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: List.generate(filters.length, (i) {
                final active = i == _filter;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i == filters.length - 1 ? 0 : 8),
                    child: ChoiceChip(
                      label: Text(filters[i]),
                      selected: active,
                      selectedColor: _navy,
                      labelStyle: TextStyle(color: active ? Colors.white : _navy),
                      onSelected: (_) => setState(() => _filter = i),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: _navy,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                child: const Text('Book New Car Care'),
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