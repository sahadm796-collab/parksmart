import 'package:material_ui/material_ui.dart';

class ParkSmartAiScreen extends StatefulWidget {
  const ParkSmartAiScreen({super.key});

  @override
  State<ParkSmartAiScreen> createState() => _ParkSmartAiScreenState();
}

class _ParkSmartAiScreenState extends State<ParkSmartAiScreen> {
  static const _navy = Color(0xFF0E253D);
  static const _mint = Color(0xFF138A52);
  static const _border = Color(0xFFE4ECF2);
  static const _softCard = Color(0xFFF0F4F8);

  final TextEditingController _controller = TextEditingController();
  final List<_ChatEntry> _messages = [
    const _ChatEntry.user(
      "I'm heading to Swaraj Round around 5:30 PM. Will I get covered parking or should I book a cheaper lot nearby?",
    ),
    const _ChatEntry.aiForecast(
      hubName: 'Thrissur Round Hub',
      baysText: '18 bays • ₹30/hr • EV Ready',
    ),
    const _ChatEntry.user(
      'Also find a fast EV charger and a good restaurant nearby.',
    ),
    const _ChatEntry.aiServices(),
  ];

  final List<String> _quickChips = const [
    'Cheaper parking',
    'Predict availability',
    'Petrol & EV',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    setState(() {
      _messages.add(_ChatEntry.user(trimmed));
      _messages.add(
        _ChatEntry.aiSimple(
          'Checking live bay occupancy and EV stations near Swaraj Round for your request: "$trimmed".',
        ),
      );
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAFC),
      body: SafeArea(
        child: Column(
          children: [
            // Top Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.maybePop(context),
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F7FA),
                        shape: BoxShape.circle,
                        border: Border.all(color: _border),
                      ),
                      child: const Icon(Icons.chevron_left, color: _navy),
                    ),
                  ),
                  const Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.auto_awesome, size: 16, color: _mint),
                            SizedBox(width: 6),
                            Text(
                              'ParkSmart AI',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: _navy,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Online • Thrissur, Kerala, India',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: _mint,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
            ),
            const Divider(height: 1, color: _border),

            // Chat Stream
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
                itemCount: _messages.length,
                separatorBuilder: (_, _) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final entry = _messages[index];
                  switch (entry.type) {
                    case _EntryType.user:
                      return _UserBubble(text: entry.text!);
                    case _EntryType.aiForecast:
                      return _ForecastBubble(
                        hubName: entry.hubName!,
                        baysText: entry.baysText!,
                        onBook: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Booking ${entry.hubName}...'),
                            ),
                          );
                        },
                      );
                    case _EntryType.aiServices:
                      return _ServicesBubble(
                        onOpenServices: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Opening Nearby Services...'),
                            ),
                          );
                        },
                      );
                    case _EntryType.aiSimple:
                      return _SimpleAiBubble(text: entry.text!);
                  }
                },
              ),
            ),

            // Quick Suggestion Chips
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _quickChips.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final label = _quickChips[index];
                  return OutlinedButton(
                    onPressed: () => _sendMessage(label),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _navy,
                      side: const BorderSide(color: _border),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),

            // Composer Bar
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F9FC),
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: _border),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        controller: _controller,
                        textInputAction: TextInputAction.send,
                        onSubmitted: _sendMessage,
                        decoration: const InputDecoration(
                          hintText: 'Ask about parking, EV, or routes...',
                          hintStyle: TextStyle(
                            color: Color(0xFF9AA8B6),
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () => _sendMessage(_controller.text),
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        color: _navy,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_upward,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _AiBottomNav(currentIndex: 0),
    );
  }
}

enum _EntryType { user, aiForecast, aiServices, aiSimple }

class _ChatEntry {
  final _EntryType type;
  final String? text;
  final String? hubName;
  final String? baysText;

  const _ChatEntry.user(this.text)
    : type = _EntryType.user,
      hubName = null,
      baysText = null;

  const _ChatEntry.aiForecast({required this.hubName, required this.baysText})
    : type = _EntryType.aiForecast,
      text = null;

  const _ChatEntry.aiServices()
    : type = _EntryType.aiServices,
      text = null,
      hubName = null,
      baysText = null;

  const _ChatEntry.aiSimple(this.text)
    : type = _EntryType.aiSimple,
      hubName = null,
      baysText = null;
}

class _UserBubble extends StatelessWidget {
  final String text;
  const _UserBubble({required this.text});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 300),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: const BoxDecoration(
          color: Color(0xFF0E253D),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
            bottomLeft: Radius.circular(22),
            bottomRight: Radius.circular(6),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            height: 1.38,
          ),
        ),
      ),
    );
  }
}

class _ForecastBubble extends StatelessWidget {
  final String hubName;
  final String baysText;
  final VoidCallback onBook;

  const _ForecastBubble({
    required this.hubName,
    required this.baysText,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 335),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFE4ECF2)),
          boxShadow: [
            BoxShadow(
              color: navy.withValues(alpha: 0.04),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: const TextSpan(
                style: TextStyle(color: navy, fontSize: 14.5, height: 1.4),
                children: [
                  TextSpan(
                    text: 'Thrissur Round Smart Hub ',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(
                    text: 'is 78% open right now, but our forecast predicts it will reach 95% capacity by 5:15 PM.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  color: Color(0xFF5A6B7C),
                  fontSize: 13,
                  height: 1.38,
                ),
                children: [
                  TextSpan(text: 'If you want a quieter, cheaper option, '),
                  TextSpan(
                    text: 'Sakthan Stand Plaza ',
                    style: TextStyle(fontWeight: FontWeight.w700, color: navy),
                  ),
                  TextSpan(
                    text:
                        'is ₹20/hr (saves ₹10/hr) and stays open all evening.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _ParkSmartAiScreenState._softCard,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 54,
                      height: 54,
                      color: const Color(0xFFD9E3EC),
                      child: const Icon(Icons.local_parking, color: navy),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hubName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: navy,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          baysText,
                          maxLines: 2,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF5A6B7C),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: onBook,
                    style: FilledButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Book'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServicesBubble extends StatelessWidget {
  final VoidCallback onOpenServices;
  const _ServicesBubble({required this.onOpenServices});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF0E253D);
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 270),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFE4ECF2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Here are two top-rated stops within 650 m:',
              style: TextStyle(color: navy, fontSize: 14, height: 1.35),
            ),
            const SizedBox(height: 12),
            const Text(
              '• KSEB Fast Charger (Punkunnam) — 60 kW, ₹18/kWh',
              style: TextStyle(color: navy, fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 10),
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: TextStyle(color: navy, fontSize: 13)),
                Expanded(
                  child: Text(
                    'Bharat Hotel & Cafe — 290 m walk, ★ 4.7',
                    style: TextStyle(color: navy, fontSize: 13, height: 1.4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            InkWell(
              onTap: onOpenServices,
              child: const Text(
                'Open Nearby Services →',
                style: TextStyle(
                  color: Color(0xFF138A52),
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SimpleAiBubble extends StatelessWidget {
  final String text;
  const _SimpleAiBubble({required this.text});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 300),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE4ECF2)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF0E253D),
            fontSize: 13.5,
            height: 1.38,
          ),
        ),
      ),
    );
  }
}

class _AiBottomNav extends StatelessWidget {
  final int currentIndex;
  const _AiBottomNav({required this.currentIndex});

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
