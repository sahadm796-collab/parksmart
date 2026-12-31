import 'package:material_ui/material_ui.dart';
import 'common_page_widgets.dart';

class UpiSavedCardsScreen extends StatelessWidget {
  const UpiSavedCardsScreen({super.key});

  static const _navy = Color(0xFF0E253D);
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
              title: 'UPI & Saved Cards',
              onBack: () => Navigator.maybePop(context),
              trailing: TextButton(
                onPressed: () {},
                child: const Text('+ Add', style: TextStyle(color: _mintText, fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _border),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.qr_code_2, color: _navy),
                    title: const Text('Google Pay', style: TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: const Text('alex.thomas@okaxis'),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _mintBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Default',
                        style: TextStyle(color: _mintText, fontWeight: FontWeight.w700, fontSize: 12),
                      ),
                    ),
                  ),
                  const Divider(height: 1, color: _border),
                  const ListTile(
                    leading: Icon(Icons.credit_card, color: _navy),
                    title: Text('HDFC Bank Credit Card', style: TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('•••• 4821 • Exp 08/29'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _border),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('FASTag Linked', style: TextStyle(fontWeight: FontWeight.w700, color: _navy)),
                      Text('Active', style: TextStyle(color: _mintText, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Monthly Savings', style: TextStyle(color: Color(0xFF5A6B7C))),
                      Text('₹340.00', style: TextStyle(fontWeight: FontWeight.w800, color: _navy)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: _navy,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                child: const Text('Add New UPI or Card'),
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