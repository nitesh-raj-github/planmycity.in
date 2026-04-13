import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _selectedType = 0;
  final List<String> _types = ['All', 'Rent', 'Buy/Sell', 'Events', 'Places', 'Food', 'Venues'];

  final List<Map<String, dynamic>> _allItems = [
    {'title': '3 BHK in Vesu', 'subtitle': 'House Rent · ₹18,000/mo', 'type': 'Rent', 'icon': CupertinoIcons.house_fill, 'color': AppTheme.primaryBlue, 'distance': '2.1 km'},
    {'title': 'iPhone 13 for Sale', 'subtitle': 'Buy/Sell · ₹52,000', 'type': 'Buy/Sell', 'icon': CupertinoIcons.device_phone_portrait, 'color': AppTheme.textSecondary, 'distance': '0.8 km'},
    {'title': 'Navratri Garba', 'subtitle': 'Event · Oct 12 · Free', 'type': 'Events', 'icon': CupertinoIcons.sparkles, 'color': AppTheme.accentPink, 'distance': '5.3 km'},
    {'title': 'Dumas Beach', 'subtitle': 'Place · 4.5★', 'type': 'Places', 'icon': CupertinoIcons.map_pin_ellipse, 'color': AppTheme.accentTeal, 'distance': '12 km'},
    {'title': 'Honest Restaurant', 'subtitle': 'Food · 4.7★ · 20 min', 'type': 'Food', 'icon': CupertinoIcons.flame_fill, 'color': AppTheme.accentOrange, 'distance': '1.5 km'},
    {'title': 'Royal Garden Farmhouse', 'subtitle': 'Venue · 500 guests', 'type': 'Venues', 'icon': CupertinoIcons.building_2_fill, 'color': AppTheme.accentPurple, 'distance': '8 km'},
    {'title': 'Studio Flat Athwa', 'subtitle': 'House Rent · ₹7,500/mo', 'type': 'Rent', 'icon': CupertinoIcons.house_fill, 'color': AppTheme.primaryBlue, 'distance': '3.0 km'},
    {'title': 'Wooden Sofa Set', 'subtitle': 'Buy/Sell · ₹18,000', 'type': 'Buy/Sell', 'icon': CupertinoIcons.bag_fill, 'color': AppTheme.accentGreen, 'distance': '1.2 km'},
    {'title': 'Surat Food Festival', 'subtitle': 'Event · Oct 15-18 · ₹200', 'type': 'Events', 'icon': CupertinoIcons.flame_fill, 'color': AppTheme.accentOrange, 'distance': '4.0 km'},
  ];

  List<Map<String, dynamic>> get _filteredItems {
    if (_selectedType == 0) return _allItems;
    return _allItems.where((i) => i['type'] == _types[_selectedType]).toList();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        border: Border(bottom: BorderSide(color: AppTheme.separator.withValues(alpha: 0.3), width: 0.5)),
        middle: Text('Explore', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.map, color: AppTheme.primaryBlue),
          onPressed: () {},
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Search
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: CupertinoSearchTextField(
                placeholder: 'Search everything in Surat...',
                backgroundColor: AppTheme.backgroundTertiary,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            // Type filter
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: SizedBox(
                height: 36,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _types.length,
                  itemBuilder: (context, index) {
                    final selected = _selectedType == index;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedType = index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: selected ? AppTheme.primaryBlue : AppTheme.backgroundTertiary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _types[index],
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: selected ? Colors.white : AppTheme.textPrimary,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Map placeholder
            Container(
              height: 180,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0FE),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.primaryBlue.withValues(alpha: 0.2)),
              ),
              child: Stack(
                children: [
                  // Fake map grid
                  CustomPaint(
                    size: const Size(double.infinity, 180),
                    painter: _MapGridPainter(),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [BoxShadow(color: AppTheme.primaryBlue.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 4))],
                          ),
                          child: const Icon(CupertinoIcons.map_fill, color: Colors.white, size: 28),
                        ),
                        const SizedBox(height: 10),
                        Text('Map View - Surat, Gujarat', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.primaryBlue)),
                        Text('Tap to open interactive map', style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
                      ],
                    ),
                  ),
                  // Location pins
                  Positioned(top: 30, left: 60, child: _mapPin(AppTheme.accentRed)),
                  Positioned(top: 80, right: 80, child: _mapPin(AppTheme.accentGreen)),
                  Positioned(bottom: 40, left: 120, child: _mapPin(AppTheme.primaryBlue)),
                  Positioned(top: 50, right: 30, child: _mapPin(AppTheme.accentOrange)),
                ],
              ),
            ),

            // Results
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text('${_filteredItems.length} results', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                  const Spacer(),
                  const Icon(CupertinoIcons.slider_horizontal_3, size: 18, color: AppTheme.primaryBlue),
                  const SizedBox(width: 4),
                  Text('Filter', style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.primaryBlue, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                itemCount: _filteredItems.length,
                itemBuilder: (context, index) {
                  final item = _filteredItems[index];
                  final color = item['color'] as Color;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 3))],
                    ),
                    child: CupertinoListTile(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                        child: Icon(item['icon'] as IconData, color: color, size: 22),
                      ),
                      title: Text(item['title'], style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                      subtitle: Text(item['subtitle'], style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textSecondary)),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Icon(CupertinoIcons.location_fill, size: 11, color: AppTheme.textTertiary),
                          Text(item['distance'], style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textTertiary)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mapPin(Color color) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 6)],
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primaryBlue.withValues(alpha: 0.08)
      ..strokeWidth = 1;

    // Horizontal lines
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    // Vertical lines
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Draw some road-like lines
    final roadPaint = Paint()
      ..color = AppTheme.primaryBlue.withValues(alpha: 0.15)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(0, size.height * 0.4), Offset(size.width, size.height * 0.4), roadPaint);
    canvas.drawLine(Offset(size.width * 0.35, 0), Offset(size.width * 0.35, size.height), roadPaint);
    canvas.drawLine(Offset(size.width * 0.7, 0), Offset(size.width * 0.7, size.height), roadPaint);
    canvas.drawLine(Offset(0, size.height * 0.7), Offset(size.width, size.height * 0.7), roadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
