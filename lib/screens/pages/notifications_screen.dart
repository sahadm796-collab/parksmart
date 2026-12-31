import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatefulWidget {
  final VoidCallback? onOpenQrPass;
  final VoidCallback? onExtendTime;
  final VoidCallback? onOpenEv;
  final VoidCallback? onOpenReceipt;
  final VoidCallback? onAiTap;

  const NotificationsScreen({
    super.key,
    this.onOpenQrPass,
    this.onExtendTime,
    this.onOpenEv,
    this.onOpenReceipt,
    this.onAiTap,
  });

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _slate = Color(0xFF5A6B7C);
  static const _green = Color(0xFF18B86B);
  static const _mintBg = Color(0xFFE7F7EE);
  static const _mintText = Color(0xFF138A52);
  static const _amberBg = Color(0xFFFCF4E6);
  static const _amberText = Color(0xFFB57A19);
  static const _softBlue = Color(0xFFEFF4FA);
  static const _border = Color(0xFFE4ECF2);

  final List<String> _filters = const ['All', 'Parking', 'Wallet & EV'];
  int _selectedFilter = 0;

  late List<_NotificationItem> _items;

  @override
  void initState() {
    super.initState();
    _items = [
      _NotificationItem(
        id: 'bay_active',
        section: 'TODAY',
        category: 'Parking',
        title: 'Bay A-04 Gate Active',
        body: 'Thrissur Round Hub • 1h 42m remaining on your pass.',
        actionLabel: 'Open QR Pass →',
        icon: Icons.qr_code_2,
        iconBg: _mintBg,
        iconColor: _mintText,
        unread: true,
      ),
      _NotificationItem(
        id: 'extend_reminder',
        section: 'TODAY',
        category: 'Parking',
        title: 'Extend Before 5:00 PM',
        body: 'Avoid peak-hour overstay fees at Swaraj Round East.',
        actionLabel: 'Extend Time →',
        icon: Icons.schedule,
        iconBg: _amberBg,
        iconColor: _amberText,
        unread: true,
      ),
      _NotificationItem(
        id: 'kseb_ev',
        section: 'TODAY',
        category: 'Wallet & EV',
        title: 'KSEB HyperCharge Available',
        body: '3 of 4 CCS2 120 kW guns free at Punkunnam (650 m).',
        trailingTime: '1h ago',
        icon: Icons.bolt,
        iconBg: _softBlue,
        iconColor: const Color(0xFF4A6FA5),
        unread: false,
      ),
      _NotificationItem(
        id: 'fastag',
        section: 'EARLIER',
        category: 'Wallet & EV',
        title: '₹340 Saved with FASTag',
        body: 'Monthly commuter summary for KL-08-BN-4021.',
        trailingTime: 'Yesterday',
        icon: Icons.account_balance_wallet_outlined,
        iconBg: _mintBg,
        iconColor: _mintText,
        unread: false,
      ),
      _NotificationItem(
        id: 'receipt_8841',
        section: 'EARLIER',
        category: 'Wallet & EV',
        title: 'Receipt #PS-RCP-8841',
        body: '₹120.00 paid via Google Pay • Lulu Mall Kochi P2.',
        trailingTime: '02 Dec',
        icon: Icons.receipt_long_outlined,
        iconBg: _softBlue,
        iconColor: _slate,
        unread: false,
      ),
    ];
  }

  void _markAllRead() {
    setState(() {
      for (final item in _items) {
        item.unread = false;
      }
    });
  }

  void _handleAction(_NotificationItem item) {
    setState(() => item.unread = false);

    switch (item.id) {
      case 'bay_active':
        if (widget.onOpenQrPass != null) {
          widget.onOpenQrPass!();
          return;
        }
        break;
      case 'extend_reminder':
        if (widget.onExtendTime != null) {
          widget.onExtendTime!();
          return;
        }
        break;
      case 'kseb_ev':
        if (widget.onOpenEv != null) {
          widget.onOpenEv!();
          return;
        }
        break;
      case 'receipt_8841':
        if (widget.onOpenReceipt != null) {
          widget.onOpenReceipt!();
          return;
        }
        break;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Opened: ${item.title}')));
  }

  @override
  Widget build(BuildContext context) {
    final activeFilter = _filters[_selectedFilter];
    final filtered = activeFilter == 'All'
        ? _items
        : _items.where((i) => i.category == activeFilter).toList();

    final todayItems = filtered.where((i) => i.section == 'TODAY').toList();
    final earlierItems = filtered.where((i) => i.section == 'EARLIER').toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => Navigator.maybePop(context),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: _border),
                    ),
                    child: const Icon(Icons.chevron_left, color: _navy),
                  ),
                ),
                const Text(
                  'Notifications',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),
                TextButton(
                  onPressed: _markAllRead,
                  style: TextButton.styleFrom(
                    foregroundColor: _mintText,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                  ),
                  child: const Text(
                    'Mark all read',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Filter Pills
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final selected = index == _selectedFilter;
                  return InkWell(
                    onTap: () => setState(() => _selectedFilter = index),
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected ? _navy : Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: selected ? _navy : _border),
                      ),
                      child: Text(
                        _filters[index],
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: selected ? Colors.white : _navy,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            if (todayItems.isNotEmpty) ...[
              const _SectionLabel(text: 'TODAY'),
              const SizedBox(height: 10),
              ...todayItems.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _NotificationCard(
                    item: item,
                    onTap: () => _handleAction(item),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],

            if (earlierItems.isNotEmpty) ...[
              const _SectionLabel(text: 'EARLIER'),
              const SizedBox(height: 10),
              ...earlierItems.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _NotificationCard(
                    item: item,
                    onTap: () => _handleAction(item),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:
            widget.onAiTap ??
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening ParkSmart AI...')),
              );
            },
        backgroundColor: _navy,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.auto_awesome),
      ),
      bottomNavigationBar: const _NotificationsBottomNav(currentIndex: 0),
    );
  }
}

class _NotificationItem {
  final String id;
  final String section;
  final String category;
  final String title;
  final String body;
  final String? actionLabel;
  final String? trailingTime;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  bool unread;

  _NotificationItem({
    required this.id,
    required this.section,
    required this.category,
    required this.title,
    required this.body,
    this.actionLabel,
    this.trailingTime,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.unread,
  });
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: Color(0xFF5A6B7C),
        letterSpacing: 0.9,
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final _NotificationItem item;
  final VoidCallback onTap;

  const _NotificationCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFE4ECF2)),
          boxShadow: [
            BoxShadow(
              color: navy.withValues(alpha: 0.03),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: item.iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(item.icon, color: item.iconColor, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: navy,
                          ),
                        ),
                      ),
                      if (item.unread)
                        Container(
                          margin: const EdgeInsets.only(top: 5, left: 8),
                          width: 9,
                          height: 9,
                          decoration: const BoxDecoration(
                            color: _NotificationsScreenState._green,
                            shape: BoxShape.circle,
                          ),
                        )
                      else if (item.trailingTime != null)
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Text(
                            item.trailingTime!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF7B8B9A),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.body,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF5A6B7C),
                      height: 1.35,
                    ),
                  ),
                  if (item.actionLabel != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      item.actionLabel!,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: _NotificationsScreenState._mintText,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationsBottomNav extends StatelessWidget {
  final int currentIndex;
  const _NotificationsBottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.home, 'Home'),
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
          return Expanded(
            child: InkWell(
              onTap: () {
                const destinations = [
                  '/home',
                  '/explore',
                  '/activity',
                  '/profile',
                ];
                final destination = destinations[i];
                if (destination == ModalRoute.of(context)?.settings.name) {
                  return;
                }
                if (destination == '/home') {
                  Navigator.of(context, rootNavigator: true).popUntil(
                    (route) => route.settings.name == '/home' || route.isFirst,
                  );
                  return;
                }
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamedAndRemoveUntil(
                  destination,
                  (route) => route.settings.name == '/home' || route.isFirst,
                );
              },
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
