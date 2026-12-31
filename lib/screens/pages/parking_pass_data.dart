import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const SmartParkingApp());
}

class SmartParkingApp extends StatelessWidget {
  const SmartParkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Parking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F9FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF18B86B),
          primary: const Color(0xFF18B86B),
          surface: Colors.white,
        ),
      ),
      home: const ParkingShellScreen(),
    );
  }
}

class ParkingPalette {
  static const navy = Color(0xFF0E253D);
  static const slate = Color(0xFF5A6B7C);
  static const mintBg = Color(0xFFE7F7EE);
  static const mintText = Color(0xFF138A52);
  static const green = Color(0xFF18B86B);
  static const border = Color(0xFFE4ECF2);
  static const softBlue = Color(0xFFEFF5FA);
}

class ParkingPassData {
  final String passId;
  final String hubName;
  final String hubSubtitle;
  final String bay;
  final String vehicle;
  final String dateTime;
  final String entryGate;
  final String totalPaid;
  final String remaining;
  final String etaText;

  const ParkingPassData({
    required this.passId,
    required this.hubName,
    required this.hubSubtitle,
    required this.bay,
    required this.vehicle,
    required this.dateTime,
    required this.entryGate,
    required this.totalPaid,
    required this.remaining,
    required this.etaText,
  });
}

const samplePass = ParkingPassData(
  passId: 'PASS #PS-8841',
  hubName: 'Thrissur Round Hub',
  hubSubtitle: 'Swaraj Round East • Level P1',
  bay: 'A-04',
  vehicle: 'KL-08-BN-4021',
  dateTime: 'Today, 2:00 - 5:00 PM',
  entryGate: 'Gate B (ANPR Auto)',
  totalPaid: '₹112.00 • UPI',
  remaining: '01:42:18',
  etaText: '3 min • 420 m',
);

class ParkingShellScreen extends StatefulWidget {
  const ParkingShellScreen({super.key});

  @override
  State<ParkingShellScreen> createState() => _ParkingShellScreenState();
}

class _ParkingShellScreenState extends State<ParkingShellScreen> {
  int _navIndex = 2; // Activity
  int _screenIndex = 0; // 0: Confirmation, 1: Route, 2: Pass, 3: Compact Pass

  void _openScreen(int screenIndex, {int? navIndex}) {
    setState(() {
      _screenIndex = screenIndex;
      if (navIndex != null) _navIndex = navIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    switch (_screenIndex) {
      case 0:
        body = ConfirmationScreen(
          data: samplePass,
          onOpenPass: () => _openScreen(2, navIndex: 2),
          onNavigate: () => _openScreen(1, navIndex: 1),
        );
        break;
      case 1:
        body = RouteNavigationScreen(
          data: samplePass,
          onBack: () => _openScreen(0, navIndex: 2),
          onShowQr: () => _openScreen(2, navIndex: 2),
        );
        break;
      case 2:
        body = SmartParkingPassScreen(
          data: samplePass,
          compact: false,
          onBack: () => _openScreen(0, navIndex: 2),
          onToggleCompact: () => _openScreen(3, navIndex: 2),
          onNavigate: () => _openScreen(1, navIndex: 1),
        );
        break;
      default:
        body = SmartParkingPassScreen(
          data: samplePass,
          compact: true,
          onBack: () => _openScreen(2, navIndex: 2),
          onToggleCompact: () => _openScreen(2, navIndex: 2),
          onNavigate: () => _openScreen(1, navIndex: 1),
        );
    }

    return Scaffold(
      body: SafeArea(child: body),
      floatingActionButton: _screenIndex == 1
          ? null
          : FloatingActionButton(
              onPressed: () {
                final next = (_screenIndex + 1) % 4;
                _openScreen(next, navIndex: next == 1 ? 1 : 2);
              },
              backgroundColor: ParkingPalette.navy,
              foregroundColor: Colors.white,
              shape: const CircleBorder(),
              child: const Icon(Icons.auto_awesome),
            ),
      bottomNavigationBar: _ParkingBottomNav(
        currentIndex: _navIndex,
        onTap: (index) {
          setState(() {
            _navIndex = index;
            if (index == 1) {
              _screenIndex = 1;
            } else if (index == 2 && _screenIndex == 1) {
              _screenIndex = 2;
            }
          });
        },
      ),
    );
  }
}

class _ParkingBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _ParkingBottomNav({required this.currentIndex, required this.onTap});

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
        border: Border(top: BorderSide(color: ParkingPalette.border)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final active = i == currentIndex;
          final color = active ? ParkingPalette.navy : ParkingPalette.slate;
          return InkWell(
            onTap: () => onTap(i),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              child: Column(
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
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Screen 1: Confirmation
class ConfirmationScreen extends StatelessWidget {
  final ParkingPassData data;
  final VoidCallback onOpenPass;
  final VoidCallback onNavigate;

  const ConfirmationScreen({
    super.key,
    required this.data,
    required this.onOpenPass,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const _CircleBackButton(),
              const Text(
                'Confirmation',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: ParkingPalette.navy,
                ),
              ),
              TextButton(
                onPressed: onOpenPass,
                style: TextButton.styleFrom(
                  backgroundColor: ParkingPalette.softBlue,
                  foregroundColor: ParkingPalette.navy,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: ParkingPalette.border),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: const BoxDecoration(
                        color: ParkingPalette.mintBg,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: ParkingPalette.green,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Booking Confirmed',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: ParkingPalette.navy,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Slot ${data.bay} is reserved and ready for your arrival.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: ParkingPalette.slate,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: ParkingPalette.softBlue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        data.passId,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: ParkingPalette.navy,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: ParkingPalette.border),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            width: 48,
                            height: 48,
                            color: ParkingPalette.softBlue,
                            child: const Icon(
                              Icons.local_parking,
                              color: ParkingPalette.navy,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.hubName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15.5,
                                  color: ParkingPalette.navy,
                                ),
                              ),
                              Text(
                                data.hubSubtitle,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: ParkingPalette.slate,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: ParkingPalette.mintBg,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            data.bay,
                            style: const TextStyle(
                              color: ParkingPalette.mintText,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Divider(height: 1, color: ParkingPalette.border),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _MetaItem(
                            label: 'Date & Time',
                            value: data.dateTime,
                          ),
                        ),
                        Expanded(
                          child: _MetaItem(
                            label: 'Vehicle',
                            value: data.vehicle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _MetaItem(
                            label: 'Entry Gate',
                            value: data.entryGate,
                          ),
                        ),
                        Expanded(
                          child: _MetaItem(
                            label: 'Total Paid',
                            value: data.totalPaid,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: onOpenPass,
                icon: const Icon(Icons.qr_code_2),
                label: const Text('View Parking QR Pass'),
                style: FilledButton.styleFrom(
                  backgroundColor: ParkingPalette.green,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: onNavigate,
                icon: const Icon(Icons.near_me_outlined, size: 18),
                label: const Text('Navigate to Gate B'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ParkingPalette.navy,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: ParkingPalette.border),
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Screen 2: Live Route / Navigation
class RouteNavigationScreen extends StatelessWidget {
  final ParkingPassData data;
  final VoidCallback onBack;
  final VoidCallback onShowQr;

  const RouteNavigationScreen({
    super.key,
    required this.data,
    required this.onBack,
    required this.onShowQr,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: _CircleBackButton(onTap: onBack),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: ParkingPalette.navy,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(Icons.turn_right, color: ParkingPalette.green, size: 28),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '180 m',
                      style: TextStyle(
                        color: Color(0xFF6CE5A8),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Turn right onto Swaraj Round East',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Gate B entry on your left',
                      style: TextStyle(color: Colors.white70, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          height: 300,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: ParkingPalette.border),
            gradient: const LinearGradient(
              colors: [Color(0xFFEAF2EC), Color(0xFFF3F6F9)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF9AC5A8),
                      width: 18,
                    ),
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                  child: const Center(
                    child: Text(
                      'Swaraj Round',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: ParkingPalette.navy,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 14,
                left: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 4,
                        backgroundColor: ParkingPalette.green,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Gate B • Live Route',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 14,
                right: 14,
                child: Column(
                  children: const [
                    _MapControlButton(icon: Icons.close),
                    SizedBox(height: 8),
                    _MapControlButton(icon: Icons.add),
                    SizedBox(height: 8),
                    _MapControlButton(icon: Icons.remove),
                    SizedBox(height: 8),
                    _MapControlButton(icon: Icons.my_location),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: ParkingPalette.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.etaText,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: ParkingPalette.navy,
                          ),
                        ),
                        Text(
                          '${data.hubName} • Slot ${data.bay}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: ParkingPalette.slate,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: ParkingPalette.mintBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'ANPR Ready',
                      style: TextStyle(
                        color: ParkingPalette.mintText,
                        fontWeight: FontWeight.w700,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: ParkingPalette.softBlue,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.sensors,
                      size: 18,
                      color: ParkingPalette.navy,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Gate B auto-verifies ${data.vehicle}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: ParkingPalette.navy,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onShowQr,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: ParkingPalette.navy,
                        side: const BorderSide(color: ParkingPalette.border),
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text('Show QR Pass'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: onShowQr,
                      style: FilledButton.styleFrom(
                        backgroundColor: ParkingPalette.green,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text('Check In at Gate'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Screens 3 & 4: Smart Parking Pass (Standard & Compact)
class SmartParkingPassScreen extends StatelessWidget {
  final ParkingPassData data;
  final bool compact;
  final VoidCallback onBack;
  final VoidCallback onToggleCompact;
  final VoidCallback onNavigate;

  const SmartParkingPassScreen({
    super.key,
    required this.data,
    required this.compact,
    required this.onBack,
    required this.onToggleCompact,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _CircleBackButton(onTap: onBack),
            const Text(
              'Smart Parking Pass',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: ParkingPalette.navy,
              ),
            ),
            if (!compact)
              IconButton(
                onPressed: onToggleCompact,
                icon: const Icon(
                  Icons.receipt_long_outlined,
                  color: ParkingPalette.navy,
                ),
                style: IconButton.styleFrom(backgroundColor: Colors.white),
              )
            else
              const SizedBox(width: 40),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: ParkingPalette.border),
            boxShadow: [
              BoxShadow(
                color: ParkingPalette.navy.withValues(alpha: 0.06),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Container(
                color: ParkingPalette.navy,
                padding: const EdgeInsets.all(18),
                child: Column(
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
                            color: ParkingPalette.mintBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'ACTIVE SESSION',
                            style: TextStyle(
                              color: ParkingPalette.mintText,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Text(
                          data.passId,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.white12,
                          child: const Icon(
                            Icons.local_parking,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.hubName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '${data.hubSubtitle} Covered',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _PassStat(label: 'Bay', value: data.bay),
                        _PassStat(label: 'Vehicle', value: data.vehicle),
                        _PassStat(
                          label: 'Remaining',
                          value: data.remaining,
                          valueColor: const Color(0xFF4BE39A),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 26, 24, 22),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: onToggleCompact,
                      child: Container(
                        width: 188,
                        height: 188,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7FAFC),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: ParkingPalette.border),
                        ),
                        child: const _StylizedQrPlaceholder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.wb_sunny_outlined,
                          size: 15,
                          color: Color(0xFFE09F1F),
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Hold near Smart Gate B scanner on entry & exit',
                          style: TextStyle(
                            fontSize: 12,
                            color: ParkingPalette.slate,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!compact) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.history, size: 18),
                  label: const Text('Extend Time'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ParkingPalette.navy,
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: ParkingPalette.border),
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.receipt_long, size: 18),
                  label: const Text('View Receipt'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ParkingPalette.navy,
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: ParkingPalette.border),
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: onNavigate,
            icon: const Icon(Icons.near_me_outlined, size: 18),
            label: const Text('Navigate to Gate'),
            style: FilledButton.styleFrom(
              backgroundColor: ParkingPalette.green,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _CircleBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  const _CircleBackButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () => Navigator.maybePop(context),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: ParkingPalette.border),
        ),
        child: const Icon(Icons.chevron_left, color: ParkingPalette.navy),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final String label;
  final String value;
  const _MetaItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11.5, color: ParkingPalette.slate),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: ParkingPalette.navy,
          ),
        ),
      ],
    );
  }
}

class _PassStat extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _PassStat({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 11.5),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 13.5,
          ),
        ),
      ],
    );
  }
}

class _MapControlButton extends StatelessWidget {
  final IconData icon;
  const _MapControlButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ParkingPalette.border),
      ),
      child: Icon(icon, size: 17, color: ParkingPalette.navy),
    );
  }
}

class _StylizedQrPlaceholder extends StatelessWidget {
  const _StylizedQrPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              const Expanded(child: _FinderBox()),
              const SizedBox(width: 14),
              const Expanded(child: _FinderBox()),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Expanded(
          child: Row(
            children: [
              const Expanded(child: _FinderBox()),
              const SizedBox(width: 14),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                  physics: const NeverScrollableScrollPhysics(),
                  children: List.generate(9, (i) {
                    return Container(
                      decoration: BoxDecoration(
                        color: i == 4
                            ? ParkingPalette.green
                            : ParkingPalette.navy,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FinderBox extends StatelessWidget {
  const _FinderBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: ParkingPalette.navy, width: 6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: ParkingPalette.navy,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }
}
