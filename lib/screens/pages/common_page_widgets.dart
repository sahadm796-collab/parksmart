import 'package:material_ui/material_ui.dart';

class SharedScreenHeader extends StatelessWidget {
  const SharedScreenHeader({
    super.key,
    required this.title,
    required this.onBack,
    this.trailing,
  });

  final String title;
  final VoidCallback onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          tooltip: 'Back',
          onPressed: onBack,
          style: IconButton.styleFrom(backgroundColor: Colors.white),
          icon: const Icon(Icons.chevron_left, color: Color(0xFF0E253D)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF0E253D),
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}

class AiFab extends StatelessWidget {
  const AiFab({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed ?? () => Navigator.of(context).pushNamed('/park-ai'),
      backgroundColor: const Color(0xFF0E253D),
      foregroundColor: Colors.white,
      shape: const CircleBorder(),
      child: const Icon(Icons.auto_awesome),
    );
  }
}

class SharedBottomNav extends StatelessWidget {
  const SharedBottomNav({super.key, required this.currentIndex, this.onTap});

  final int currentIndex;
  final ValueChanged<int>? onTap;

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
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(items.length, (index) {
            final active = index == currentIndex;
            final color = active
                ? const Color(0xFF0E253D)
                : const Color(0xFF5A6B7C);
            return Expanded(
              child: InkWell(
                onTap: () {
                  if (onTap != null) {
                    onTap!(index);
                    return;
                  }
                  const destinations = [
                    '/home',
                    '/explore',
                    '/activity',
                    '/profile',
                  ];
                  final destination = destinations[index];
                  final current = ModalRoute.of(context)?.settings.name;
                  if (destination == current) return;
                  if (destination == '/home') {
                    Navigator.of(context, rootNavigator: true).popUntil(
                      (route) =>
                          route.settings.name == '/home' || route.isFirst,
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
                    Icon(items[index].$1, size: 22, color: color),
                    const SizedBox(height: 3),
                    Text(
                      items[index].$2,
                      style: TextStyle(
                        color: color,
                        fontSize: 11.5,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
