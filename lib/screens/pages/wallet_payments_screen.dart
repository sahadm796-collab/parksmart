import 'package:material_ui/material_ui.dart';

import 'common_page_widgets.dart';

class WalletPaymentsScreen extends StatefulWidget {
  const WalletPaymentsScreen({super.key});

  @override
  State<WalletPaymentsScreen> createState() => _WalletPaymentsScreenState();
}

class _WalletPaymentsScreenState extends State<WalletPaymentsScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _border = Color(0xFFE4ECF2);

  double _balance = 450.00;

  void _addMoney(double amount) {
    setState(() => _balance += amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SharedScreenHeader(
              title: 'Wallet & Payments',
              onBack: () => Navigator.maybePop(context),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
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
                      const Text(
                        'PARKSMART WALLET',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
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
                          'AUTO-PAY ON',
                          style: TextStyle(
                            color: _mintText,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹${_balance.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _TopUpPill(
                          label: '+ ₹200',
                          onTap: () => _addMoney(200),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _TopUpPill(
                          label: '+ ₹500',
                          onTap: () => _addMoney(500),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: FilledButton(
                          onPressed: () => _addMoney(1000),
                          style: FilledButton.styleFrom(
                            backgroundColor: _green,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text('+ ₹1000'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'PAYMENT METHODS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: _slate,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: _border),
              ),
              child: const Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.qr_code_2, color: _navy),
                    title: Text(
                      'Google Pay UPI',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text('alex.thomas@okaxis'),
                    trailing: Chip(label: Text('Default')),
                  ),
                  Divider(height: 1, color: _border),
                  ListTile(
                    leading: Icon(Icons.credit_card, color: _navy),
                    title: Text(
                      'HDFC Visa •••• 4821',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text('Expires 08/29'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'RECENT TRANSACTIONS',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: _slate,
              ),
            ),
            const SizedBox(height: 10),
            const _TxnTile(
              title: 'Thrissur Round Hub',
              subtitle: 'Today, 2:00 PM • Slot A-04',
              amount: '-₹112.00',
              positive: false,
            ),
            const SizedBox(height: 10),
            const _TxnTile(
              title: 'Wallet Top-up',
              subtitle: '02 Dec • UPI',
              amount: '+₹500.00',
              positive: true,
            ),
          ],
        ),
      ),
      floatingActionButton: const AiFab(),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 3),
    );
  }
}

class _TopUpPill extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _TopUpPill({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(label),
    );
  }
}

class _TxnTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final bool positive;

  const _TxnTile({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.positive,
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
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: positive
                  ? const Color(0xFF138A52)
                  : const Color(0xFF0E253D),
            ),
          ),
        ],
      ),
    );
  }
}
