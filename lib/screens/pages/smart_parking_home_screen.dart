// File: lib/screens/smart_parking_home_screen.dart

import 'package:flutter/material.dart';

class SmartParkingHomeScreen extends StatefulWidget {
  const SmartParkingHomeScreen({super.key});

  @override
  State<SmartParkingHomeScreen> createState() => _SmartParkingHomeScreenState();
}

class _SmartParkingHomeScreenState extends State<SmartParkingHomeScreen> {
  int _selectedNavIndex = 0;

  // Color Palette
  static const Color _bgColor = Color(0xFFF6F8FA);
  static const Color _navyDark = Color(0xFF10243E);
  static const Color _tealDark = Color(0xFF0E2F3D);
  static const Color _greenPrimary = Color(0xFF16A34A);
  static const Color _greenBright = Color(0xFF34D399);
  static const Color _greenLightBg = Color(0xFFDCFCE7);
  static const Color _blueLightBg = Color(0xFFE0ECFF);
  static const Color _amberLightBg = Color(0xFFFEF3C7);
  static const Color _redLightBg = Color(0xFFFEE2E2);
  static const Color _textSecondary = Color(0xFF64748B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 14),
              _buildQuickStatusRow(),
              const SizedBox(height: 14),
              _buildSearchBar(),
              const SizedBox(height: 16),
              _buildHeroCard(),
              const SizedBox(height: 16),
              _buildServicesGrid(),
              const SizedBox(height: 16),
              _buildAssistRow(),
              const SizedBox(height: 22),
              _buildSectionHeader('Active & Upcoming', 'Manage'),
              const SizedBox(height: 10),
              _buildActiveBookingCard(),
              const SizedBox(height: 22),
              _buildSectionHeader('Nearby Hubs', 'See all'),
              const SizedBox(height: 10),
              _buildFeaturedHubCard(),
              const SizedBox(height: 12),
              _buildCompactHubCard(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: _tealDark,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.auto_awesome, color: _greenBright, size: 24),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.location_on_outlined, size: 16, color: _greenPrimary),
                  SizedBox(width: 4),
                  Text(
                    'Thrissur, Kerala',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF475569),
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(Icons.keyboard_arrow_down, size: 16, color: _textSecondary),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                'Good Morning, Alex',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: _navyDark,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),
        Stack(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.notifications_none_rounded, color: _navyDark, size: 22),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: _greenPrimary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 10),
        const CircleAvatar(
          radius: 21,
          backgroundColor: Color(0xFFCBD5E1),
          backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
        ),
      ],
    );
  }

  Widget _buildQuickStatusRow() {
    return Row(
      children: [
        // Vehicle Number Selector
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: const [
              CircleAvatar(radius: 4, backgroundColor: _greenPrimary),
              SizedBox(width: 8),
              Text(
                'KL-08-BN-4021',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _navyDark,
                  letterSpacing: 0.4,
                ),
              ),
              SizedBox(width: 6),
              Icon(Icons.keyboard_arrow_down, size: 16, color: _textSecondary),
            ],
          ),
        ),
        const Spacer(),
        // Pass Chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: _blueLightBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: const [
              Icon(Icons.workspace_premium_outlined, size: 15, color: Color(0xFF1D4ED8)),
              SizedBox(width: 5),
              Text(
                'Pass',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _navyDark,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Wallet Chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: _greenLightBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: const [
              Icon(Icons.account_balance_wallet_outlined, size: 15, color: _greenPrimary),
              SizedBox(width: 5),
              Text(
                '₹450',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF166534),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: const [
          Icon(Icons.search, color: _textSecondary, size: 20),
          SizedBox(width: 10),
          Text(
            'Where are you parking today?',
            style: TextStyle(fontSize: 14, color: _textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      height: 215,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: _navyDark,
        boxShadow: [
          BoxShadow(
            color: _navyDark.withOpacity(0.18),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1506521781263-d8422e82f27a?auto=format&fit=crop&w=900&q=80',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: _navyDark),
          ),
          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.18),
                  _navyDark.withOpacity(0.85),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.92),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: const [
                          CircleAvatar(radius: 3.5, backgroundColor: _greenPrimary),
                          SizedBox(width: 6),
                          Text(
                            '84% Open • 42 spots',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: _navyDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: _navyDark.withOpacity(0.75),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'Operator Live',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Swaraj Round Hub',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Predict & reserve a bay in 10\nseconds',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFFD1D5DB),
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: _navyDark,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            'Explore',
                            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.arrow_forward, size: 15),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesGrid() {
    final items = [
      _ServiceItem('Parking', _greenLightBg, _greenPrimary, isParking: true),
      _ServiceItem('Fuel & Care', _blueLightBg, const Color(0xFF1E3A8A), icon: Icons.local_car_wash_outlined),
      _ServiceItem('Services', _amberLightBg, const Color(0xFFB45309), icon: Icons.local_gas_station_outlined),
      _ServiceItem('Shops & Food', const Color(0xFFEDF2F7), _navyDark, icon: Icons.storefront_outlined),
      _ServiceItem('Online Shop', _greenLightBg, _greenPrimary, icon: Icons.shopping_bag_outlined),
      _ServiceItem('Road Assist', _blueLightBg, _navyDark, isSos: true),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.05,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: item.bgColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: item.isParking
                    ? const Text(
                        'P',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: _navyDark,
                        ),
                      )
                    : item.isSos
                        ? const Text(
                            'SOS',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              color: _navyDark,
                            ),
                          )
                        : Icon(item.icon, color: item.iconColor, size: 22),
              ),
              const SizedBox(height: 8),
              Text(
                item.label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAssistRow() {
    return Row(
      children: [
        Expanded(
          child: _buildAssistCard(
            iconBg: _tealDark,
            icon: Icons.auto_awesome,
            iconColor: _greenBright,
            title: 'AI Chatbot',
            subtitle: 'Ask for slots',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildAssistCard(
            iconBg: _redLightBg,
            icon: Icons.call_outlined,
            iconColor: const Color(0xFFDC2626),
            title: 'Helpline',
            subtitle: 'Breakdown call',
          ),
        ),
      ],
    );
  }

  Widget _buildAssistCard({
    required Color iconBg,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 19),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: