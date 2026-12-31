import 'package:material_ui/material_ui.dart';

class ParkingReceiptScreen extends StatelessWidget {
  final String receiptId;
  final String hubName;
  final String locationSubtitle;
  final String dateTime;
  final String vehicle;
  final String paymentMethod;
  final String transactionId;
  final String parkingFeeLabel;
  final String parkingFee;
  final String platformFee;
  final String gstLabel;
  final String gstAmount;
  final String totalPaid;
  final VoidCallback? onOpenQrPass;
  final VoidCallback? onNavigate;
  final VoidCallback? onBookAgain;
  final VoidCallback? onAiTap;

  const ParkingReceiptScreen({
    super.key,
    this.receiptId = '#PS-RCP-8841',
    this.hubName = 'Lulu Mall Kochi — P2',
    this.locationSubtitle = 'Edappally, Kochi, Kerala, India • Slot B-12',
    this.dateTime = 'Today, 2:00 – 5:00 PM',
    this.vehicle = 'KL-08-BN-4021',
    this.paymentMethod = 'UPI • Google Pay',
    this.transactionId = 'TXN40928174',
    this.parkingFeeLabel = 'Parking Fee (3 hrs × ₹32)',
    this.parkingFee = '₹96.00',
    this.platformFee = '₹8.00',
    this.gstLabel = 'GST (18% Included)',
    this.gstAmount = '₹16.00',
    this.totalPaid = '₹120.00',
    this.onOpenQrPass,
    this.onNavigate,
    this.onBookAgain,
    this.onAiTap,
  });

  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _border = Color(0xFFE4ECF2);
  static const _softBtn = Color(0xFFEDF3F8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            // Top Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _CircleHeaderButton(
                  icon: Icons.chevron_left,
                  onTap: () => Navigator.maybePop(context),
                ),
                const Text(
                  'Parking Receipt',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                _CircleHeaderButton(
                  icon: Icons.qr_code_2,
                  onTap:
                      onOpenQrPass ??
                      () => _showSnack(context, 'Opening QR Pass...'),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Receipt Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: _border),
                boxShadow: [
                  BoxShadow(
                    color: _navy.withValues(alpha: 0.04),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status & Receipt ID
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _mintBg,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'PAID • CONFIRMED',
                          style: TextStyle(
                            color: _mintText,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ),
                      Text(
                        receiptId,
                        style: const TextStyle(
                          color: _slate,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Hub Header
                  Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF1F7),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.local_parking,
                          color: _navy,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              hubName,
                              style: const TextStyle(
                                fontSize: 17.5,
                                fontWeight: FontWeight.w800,
                                color: _navy,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              locationSubtitle,
                              style: const TextStyle(
                                fontSize: 13,
                                color: _slate,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1, color: _border),
                  ),

                  // Metadata Grid
                  Row(
                    children: [
                      Expanded(
                        child: _ReceiptMetaItem(
                          label: 'Date & Time',
                          value: dateTime,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ReceiptMetaItem(
                          label: 'Vehicle',
                          value: vehicle,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _ReceiptMetaItem(
                          label: 'Payment Method',
                          value: paymentMethod,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ReceiptMetaItem(
                          label: 'Transaction ID',
                          value: transactionId,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1, color: _border),
                  ),

                  // Fare Breakdown
                  _FareRow(label: parkingFeeLabel, amount: parkingFee),
                  const SizedBox(height: 12),
                  _FareRow(
                    label: 'Smart Gate & Platform Fee',
                    amount: platformFee,
                  ),
                  const SizedBox(height: 12),
                  _FareRow(label: gstLabel, amount: gstAmount),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1, color: _border),
                  ),

                  // Total Paid
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Paid',
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: _navy,
                        ),
                      ),
                      Text(
                        totalPaid,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: _navy,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Primary Action
            FilledButton.icon(
              onPressed:
                  onOpenQrPass ??
                  () => _showSnack(context, 'Opening QR Pass...'),
              icon: const Icon(Icons.qr_code_2, size: 20),
              label: const Text('Open QR Pass'),
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Secondary Actions
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed:
                        onNavigate ??
                        () => _showSnack(context, 'Navigating to $hubName...'),
                    icon: const Icon(Icons.near_me_outlined, size: 18),
                    label: const Text('Navigate'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _softBtn,
                      foregroundColor: _navy,
                      elevation: 0,
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed:
                        onBookAgain ??
                        () =>
                            _showSnack(context, 'Booking again at $hubName...'),
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Book Again'),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _navy,
                      side: const BorderSide(color: _border),
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:
            onAiTap ?? () => _showSnack(context, 'Opening ParkSmart AI...'),
        backgroundColor: _navy,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.auto_awesome),
      ),
      bottomNavigationBar: const _ReceiptBottomNav(currentIndex: 2),
    );
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}

class _CircleHeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleHeaderButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE4ECF2)),
        ),
        child: Icon(icon, color: const Color(0xFF0E253D), size: 22),
      ),
    );
  }
}

class _ReceiptMetaItem extends StatelessWidget {
  final String label;
  final String value;

  const _ReceiptMetaItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF5A6B7C),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0E253D),
          ),
        ),
      ],
    );
  }
}

class _FareRow extends StatelessWidget {
  final String label;
  final String amount;

  const _FareRow({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF5A6B7C),
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          amount,
          style: const TextStyle(
            fontSize: 14.5,
            color: Color(0xFF0E253D),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ReceiptBottomNav extends StatelessWidget {
  final int currentIndex;
  const _ReceiptBottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.home_outlined, 'Home'),
      (Icons.explore_outlined, 'Explore'),
      (Icons.receipt_long, 'Activity'),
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
