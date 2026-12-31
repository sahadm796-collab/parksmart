import 'package:material_ui/material_ui.dart';

class ExtendTimeScreen extends StatefulWidget {
  const ExtendTimeScreen({super.key});

  @override
  State<ExtendTimeScreen> createState() => _ExtendTimeScreenState();
}

class _ExtendTimeScreenState extends State<ExtendTimeScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mint = Color(0xFF4BE39A);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _border = Color(0xFFE4ECF2);

  final List<_TimeOption> _options = const [
    _TimeOption(label: '+30 min', price: 15, minutes: 30),
    _TimeOption(label: '+1 hr', price: 30, minutes: 60),
    _TimeOption(label: '+2 hrs', price: 60, minutes: 120),
    _TimeOption(label: '+3 hrs', price: 90, minutes: 180),
  ];

  int _selectedOptionIndex = 1; // +1 hr (₹30)
  int _selectedPaymentIndex = 0; // 0: Wallet, 1: UPI

  @override
  Widget build(BuildContext context) {
    final selected = _options[_selectedOptionIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _RoundBackButton(onTap: () => Navigator.maybePop(context)),
                const Text(
                  'Extend Time',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: _mintBg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'A-04',
                    style: TextStyle(
                      color: Color(0xFF138A52),
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Summary Card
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
                      const CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.white12,
                        child: Icon(Icons.local_parking, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Thrissur Round Hub',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Swaraj Round East • Level P1',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Text(
                        '01:42:18',
                        style: TextStyle(
                          color: _mint,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ExitTimeCol(
                        label: 'Current Exit',
                        time: '5:00 PM',
                        color: Colors.white,
                      ),
                      _ExitTimeCol(
                        label: 'New Exit Time',
                        time: '6:00 PM',
                        color: _mint,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Add Extra Time Card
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
                        'Add Extra Time',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _navy,
                        ),
                      ),
                      Text(
                        '₹30 / hr',
                        style: TextStyle(fontSize: 12.5, color: _slate),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _options.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 2.35,
                        ),
                    itemBuilder: (context, index) {
                      final option = _options[index];
                      final isSelected = index == _selectedOptionIndex;
                      return InkWell(
                        onTap: () =>
                            setState(() => _selectedOptionIndex = index),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFF3F8FC)
                                : const Color(0xFFF9FBFD),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isSelected ? _navy : _border,
                              width: isSelected ? 1.8 : 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                option.label,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.5,
                                  color: _navy,
                                ),
                              ),
                              Text(
                                '₹${option.price}',
                                style: const TextStyle(
                                  color: _slate,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Pay With Card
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
                  const Text(
                    'Pay With',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _navy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _PaymentTile(
                    icon: Icons.account_balance_wallet_outlined,
                    title: 'ParkSmart Wallet (₹450)',
                    selected: _selectedPaymentIndex == 0,
                    onTap: () => setState(() => _selectedPaymentIndex = 0),
                  ),
                  const SizedBox(height: 10),
                  _PaymentTile(
                    icon: Icons.qr_code_2,
                    title: 'UPI (GPay / PhonePe)',
                    selected: _selectedPaymentIndex == 1,
                    onTap: () => setState(() => _selectedPaymentIndex = 1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Paid ₹${selected.price} & extended ${selected.label}',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.history),
              label: Text('Pay ₹${selected.price} & Extend ${selected.label}'),
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(54),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(27),
                ),
                textStyle: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeOption {
  final String label;
  final int price;
  final int minutes;
  const _TimeOption({
    required this.label,
    required this.price,
    required this.minutes,
  });
}

class _ExitTimeCol extends StatelessWidget {
  final String label;
  final String time;
  final Color color;

  const _ExitTimeCol({
    required this.label,
    required this.time,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _PaymentTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentTile({
    required this.icon,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? navy : const Color(0xFFE4ECF2),
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: navy, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: navy,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: navy, width: selected ? 6 : 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundBackButton extends StatelessWidget {
  final VoidCallback onTap;
  const _RoundBackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE4ECF2)),
        ),
        child: const Icon(Icons.chevron_left, color: Color(0xFF0E253D)),
      ),
    );
  }
}
