// list_screens.dart – All category list screens with full navigation to detail pages

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/image_helper.dart';
import 'detail_screen.dart';

// ═══════════════════════════════════════
// HOUSE RENT SCREEN
// ═══════════════════════════════════════
class HouseRentScreen extends StatefulWidget {
  const HouseRentScreen({super.key});
  @override State<HouseRentScreen> createState() => _HouseRentScreenState();
}

class _HouseRentScreenState extends State<HouseRentScreen> {
  String _bhkFilter = 'All';
  final _bhkOptions = ['All', '1 RK', '1 BHK', '2 BHK', '3 BHK', '4 BHK'];

  @override
  Widget build(BuildContext context) {
    final list = AppData.houseListings
        .where((h) => h.city == AppData.selectedCity && h.isActive)
        .where((h) => _bhkFilter == 'All' || h.bhk == _bhkFilter)
        .toList();

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('House Rent – ${AppData.selectedCity}', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      child: SafeArea(child: Column(children: [
        // Filter chips
        Container(
          color: Colors.white,
          child: SizedBox(height: 50, child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            itemCount: _bhkOptions.length,
            itemBuilder: (_, i) {
              final sel = _bhkFilter == _bhkOptions[i];
              return GestureDetector(
                onTap: () => setState(() => _bhkFilter = _bhkOptions[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: sel ? AppTheme.primaryBlue : AppTheme.backgroundTertiary,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(_bhkOptions[i], style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppTheme.textSecondary)),
                ),
              );
            },
          )),
        ),
        Expanded(child: list.isEmpty
            ? _empty('No houses found')
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final h = list[i];
            return GestureDetector(
              onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => HouseDetailScreen(house: h))),
              child: _HouseCard(house: h),
            );
          },
        )),
      ])),
    );
  }
}

class _HouseCard extends StatelessWidget {
  final HouseItem house;
  const _HouseCard({required this.house});

  @override
  Widget build(BuildContext context) {
    final h = house;
    final tagColors = {'New': AppTheme.accentGreen, 'Hot': AppTheme.accentRed, 'Premium': AppTheme.accentPurple};
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Stack(children: [
          Container(
            height: 170,
            child: AppImage(
              imageUrl: h.imageUrl,
              width: double.infinity,
              height: 170,
              fit: BoxFit.cover,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              placeholderIcon: CupertinoIcons.house_fill,
              placeholderColor: AppTheme.primaryBlue,
            ),
          ),
          if (h.tag.isNotEmpty)
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: tagColors[h.tag], borderRadius: BorderRadius.circular(20)),
                child: Text(h.tag, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ),
          Positioned(
            top: 12,
            right: 12,
            child: GestureDetector(
              onTap: () => AppData.toggleSave(h.id),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(20)),
                child: Icon(AppData.isSaved(h.id) ? CupertinoIcons.heart_fill : CupertinoIcons.heart, color: AppTheme.accentRed, size: 18),
              ),
            ),
          ),
        ]),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(h.name, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700))),
              Row(children: [
                const Icon(CupertinoIcons.star_fill, size: 13, color: AppTheme.accentYellow),
                const SizedBox(width: 3),
                Text(h.rating, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
              ]),
            ]),
            const SizedBox(height: 4),
            Row(children: [
              const Icon(CupertinoIcons.location_fill, size: 12, color: AppTheme.primaryBlue),
              const SizedBox(width: 4),
              Text(h.location, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              _specChip(h.bhk, AppTheme.primaryBlue),
              const SizedBox(width: 8),
              _specChip(h.area, AppTheme.accentGreen),
              const Spacer(),
              Text(h.price, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.primaryBlue)),
            ]),
          ]),
        ),
      ]),
    );
  }

  Widget _specChip(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
    child: Text(label, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
  );
}


// ═══════════════════════════════════════
// MARKETPLACE SCREEN
// ═══════════════════════════════════════
class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});
  @override State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  String _cat = 'All';
  final _cats = ['All', 'Electronics', 'Furniture', 'Vehicles', 'Sports'];

  @override
  Widget build(BuildContext context) {
    final list = AppData.marketItems
        .where((m) => m.city == AppData.selectedCity && m.isActive)
        .where((m) => _cat == 'All' || m.category == _cat)
        .toList();

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Marketplace – ${AppData.selectedCity}', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      child: SafeArea(child: Column(children: [
        Container(
          color: Colors.white,
          child: SizedBox(height: 50, child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            itemCount: _cats.length,
            itemBuilder: (_, i) {
              final sel = _cat == _cats[i];
              return GestureDetector(
                onTap: () => setState(() => _cat = _cats[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(color: sel ? AppTheme.accentGreen : AppTheme.backgroundTertiary, borderRadius: BorderRadius.circular(18)),
                  child: Text(_cats[i], style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppTheme.textSecondary)),
                ),
              );
            },
          )),
        ),
        Expanded(child: list.isEmpty ? _empty('No listings found') :
        GridView.builder(
          padding: const EdgeInsets.all(14),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.72),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final m = list[i];
            final catColors = {'Electronics': AppTheme.primaryBlue, 'Furniture': AppTheme.accentOrange, 'Vehicles': AppTheme.accentGreen, 'Sports': AppTheme.accentPink};
            final catIcons = {'Electronics': CupertinoIcons.device_phone_portrait, 'Furniture': CupertinoIcons.bed_double_fill, 'Vehicles': CupertinoIcons.car_fill, 'Sports': CupertinoIcons.sportscourt_fill};
            final color = catColors[m.category] ?? AppTheme.accentPurple;
            final icon = catIcons[m.category] ?? CupertinoIcons.tag_fill;
            return GestureDetector(
              onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => MarketDetailScreen(item: m))),
              child: Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 3))]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Stack(children: [
                    AppImage(imageUrl: m.imageUrl, width: double.infinity, height: 120, fit: BoxFit.cover, borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), placeholderIcon: icon, placeholderColor: color),
                    Positioned(top: 8, right: 8, child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: m.condition == 'Like New' ? AppTheme.accentGreen : AppTheme.accentOrange, borderRadius: BorderRadius.circular(8)),
                      child: Text(m.condition, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                    )),
                  ]),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(m.name, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(m.seller, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textSecondary)),
                      const SizedBox(height: 8),
                      Text(m.price, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.accentGreen)),
                    ]),
                  ),
                ]),
              ),
            );
          },
        )),
      ])),
    );
  }
}


// ═══════════════════════════════════════
// EVENTS SCREEN
// ═══════════════════════════════════════
class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});
  @override State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  String _cat = 'All';
  final _cats = ['All', 'Cultural', 'Food', 'Sports', 'Business'];

  @override
  Widget build(BuildContext context) {
    final list = AppData.events
        .where((e) => e.city == AppData.selectedCity && e.isActive)
        .where((e) => _cat == 'All' || e.category == _cat)
        .toList();

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Events – ${AppData.selectedCity}', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      child: SafeArea(child: Column(children: [
        Container(
          color: Colors.white,
          child: SizedBox(height: 50, child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            itemCount: _cats.length,
            itemBuilder: (_, i) {
              final sel = _cat == _cats[i];
              final catColors = {'Cultural': AppTheme.accentPink, 'Food': AppTheme.accentOrange, 'Sports': AppTheme.accentGreen, 'Business': AppTheme.primaryBlue, 'All': AppTheme.primaryBlue};
              final color = catColors[_cats[i]] ?? AppTheme.primaryBlue;
              return GestureDetector(
                onTap: () => setState(() => _cat = _cats[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(color: sel ? color : AppTheme.backgroundTertiary, borderRadius: BorderRadius.circular(18)),
                  child: Text(_cats[i], style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppTheme.textSecondary)),
                ),
              );
            },
          )),
        ),
        Expanded(child: list.isEmpty ? _empty('No events found') :
        ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final e = list[i];
            final catColors = {'Cultural': AppTheme.accentPink, 'Food': AppTheme.accentOrange, 'Sports': AppTheme.accentGreen, 'Business': AppTheme.primaryBlue};
            final color = catColors[e.category] ?? AppTheme.accentPurple;
            return GestureDetector(
              onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => EventDetailScreen(event: e))),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 3))]),
                child: Row(children: [
                  Container(width: 6, height: 90, decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)))),
                  const SizedBox(width: 14),
                  Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Icon(CupertinoIcons.sparkles, color: color, size: 22)),
                  const SizedBox(width: 12),
                  Expanded(child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(e.name, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 3),
                      Row(children: [
                        const Icon(CupertinoIcons.calendar, size: 12, color: AppTheme.textSecondary),
                        const SizedBox(width: 4),
                        Text(e.date, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
                      ]),
                      Row(children: [
                        const Icon(CupertinoIcons.location_fill, size: 12, color: AppTheme.textSecondary),
                        const SizedBox(width: 4),
                        Expanded(child: Text(e.venue, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textTertiary), overflow: TextOverflow.ellipsis)),
                      ]),
                    ]),
                  )),
                  Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: e.price == 'Free' ? AppTheme.accentGreen.withValues(alpha: 0.12) : AppTheme.accentOrange.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
                        child: Text(e.price, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700, color: e.price == 'Free' ? AppTheme.accentGreen : AppTheme.accentOrange)),
                      ),
                      const SizedBox(height: 6),
                      const Icon(CupertinoIcons.chevron_right, size: 14, color: AppTheme.textTertiary),
                    ]),
                  ),
                ]),
              ),
            );
          },
        )),
      ])),
    );
  }
}


// ═══════════════════════════════════════
// PLACES SCREEN
// ═══════════════════════════════════════
class PlacesScreen extends StatefulWidget {
  const PlacesScreen({super.key});
  @override State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  String _type = 'All';
  final _types = ['All', 'Beach', 'Museum', 'Temple', 'Shopping', 'Park', 'Heritage'];

  @override
  Widget build(BuildContext context) {
    final list = AppData.places
        .where((p) => p.city == AppData.selectedCity && p.isActive)
        .where((p) => _type == 'All' || p.type == _type)
        .toList();

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Places – ${AppData.selectedCity}', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      child: SafeArea(child: Column(children: [
        Container(
          color: Colors.white,
          child: SizedBox(height: 50, child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            itemCount: _types.length,
            itemBuilder: (_, i) {
              final sel = _type == _types[i];
              return GestureDetector(
                onTap: () => setState(() => _type = _types[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(color: sel ? AppTheme.accentTeal : AppTheme.backgroundTertiary, borderRadius: BorderRadius.circular(18)),
                  child: Text(_types[i], style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppTheme.textSecondary)),
                ),
              );
            },
          )),
        ),
        Expanded(child: list.isEmpty ? _empty('No places found') :
        GridView.builder(
          padding: const EdgeInsets.all(14),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.88),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final p = list[i];
            final typeColors = {'Beach': AppTheme.accentTeal, 'Museum': AppTheme.accentIndigo, 'Temple': AppTheme.accentOrange, 'Shopping': AppTheme.accentPink, 'Park': AppTheme.accentGreen, 'Heritage': AppTheme.accentPurple};
            final color = typeColors[p.type] ?? AppTheme.primaryBlue;
            return GestureDetector(
              onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => PlaceDetailScreen(place: p))),
              child: Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 3))]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  AppImage(imageUrl: p.imageUrl, width: double.infinity, height: 110, fit: BoxFit.cover, borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), placeholderIcon: CupertinoIcons.map_pin_ellipse, placeholderColor: color),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(p.name, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700), maxLines: 2, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Row(children: [
                        Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(6)), child: Text(p.type, style: GoogleFonts.poppins(fontSize: 10, color: color, fontWeight: FontWeight.w600))),
                        const Spacer(),
                        const Icon(CupertinoIcons.star_fill, size: 11, color: AppTheme.accentYellow),
                        const SizedBox(width: 2),
                        Text(p.rating, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600)),
                      ]),
                      const SizedBox(height: 4),
                      Text(p.distance, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textSecondary)),
                    ]),
                  ),
                ]),
              ),
            );
          },
        )),
      ])),
    );
  }
}


// ═══════════════════════════════════════
// RESTAURANTS SCREEN
// ═══════════════════════════════════════
class RestaurantsScreen extends StatefulWidget {
  const RestaurantsScreen({super.key});
  @override State<RestaurantsScreen> createState() => _RestaurantsScreenState();
}

class _RestaurantsScreenState extends State<RestaurantsScreen> {
  String _cuisine = 'All';
  final _cuisines = ['All', 'Gujarati', 'Multi-Cuisine', 'Street Food', 'South Indian', 'Kathiyawadi', 'Thai & Asian', 'Chinese'];

  @override
  Widget build(BuildContext context) {
    final list = AppData.restaurants
        .where((r) => r.city == AppData.selectedCity && r.isActive)
        .where((r) => _cuisine == 'All' || r.cuisine.contains(_cuisine))
        .toList();

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Restaurants – ${AppData.selectedCity}', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      child: SafeArea(child: Column(children: [
        Container(
          color: Colors.white,
          child: SizedBox(height: 50, child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            itemCount: _cuisines.length,
            itemBuilder: (_, i) {
              final sel = _cuisine == _cuisines[i];
              return GestureDetector(
                onTap: () => setState(() => _cuisine = _cuisines[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(color: sel ? AppTheme.accentRed : AppTheme.backgroundTertiary, borderRadius: BorderRadius.circular(18)),
                  child: Text(_cuisines[i], style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppTheme.textSecondary)),
                ),
              );
            },
          )),
        ),
        Expanded(child: list.isEmpty ? _empty('No restaurants found') :
        ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final r = list[i];
            return GestureDetector(
              onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => RestaurantDetailScreen(restaurant: r))),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 3))]),
                child: Row(children: [
                  AppImage(imageUrl: r.imageUrl, width: 90, height: 90, fit: BoxFit.cover, borderRadius: BorderRadius.circular(12), placeholderIcon: CupertinoIcons.flame_fill, placeholderColor: AppTheme.accentOrange),
                  Expanded(child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(r.name, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700)),
                      Text(r.cuisine, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
                      const SizedBox(height: 6),
                      Row(children: [
                        const Icon(CupertinoIcons.star_fill, size: 12, color: AppTheme.accentYellow),
                        const SizedBox(width: 3),
                        Text(r.rating, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
                        const SizedBox(width: 10),
                        const Icon(CupertinoIcons.clock, size: 12, color: AppTheme.textSecondary),
                        const SizedBox(width: 3),
                        Text(r.time, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
                      ]),
                    ]),
                  )),
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(r.priceRange, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.accentGreen)),
                      const SizedBox(height: 8),
                      const Icon(CupertinoIcons.chevron_right, size: 16, color: AppTheme.textTertiary),
                    ]),
                  ),
                ]),
              ),
            );
          },
        )),
      ])),
    );
  }
}


// ═══════════════════════════════════════
// VENUES SCREEN
// ═══════════════════════════════════════
class VenuesScreen extends StatefulWidget {
  const VenuesScreen({super.key});
  @override State<VenuesScreen> createState() => _VenuesScreenState();
}

class _VenuesScreenState extends State<VenuesScreen> {
  String _type = 'All';
  final _types = ['All', 'Farmhouse', 'Banquet', 'Open Ground'];

  @override
  Widget build(BuildContext context) {
    final list = AppData.venues
        .where((v) => v.city == AppData.selectedCity && v.isActive)
        .where((v) => _type == 'All' || v.type == _type)
        .toList();

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Venues – ${AppData.selectedCity}', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      child: SafeArea(child: Column(children: [
        Container(
          color: Colors.white,
          child: SizedBox(height: 50, child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            itemCount: _types.length,
            itemBuilder: (_, i) {
              final sel = _type == _types[i];
              return GestureDetector(
                onTap: () => setState(() => _type = _types[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(color: sel ? AppTheme.accentPurple : AppTheme.backgroundTertiary, borderRadius: BorderRadius.circular(18)),
                  child: Text(_types[i], style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppTheme.textSecondary)),
                ),
              );
            },
          )),
        ),
        Expanded(child: list.isEmpty ? _empty('No venues found') :
        ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final v = list[i];
            return GestureDetector(
              onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => VenueDetailScreen(venue: v))),
              child: Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 4))]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  AppImage(imageUrl: v.imageUrl, width: double.infinity, height: 130, fit: BoxFit.cover, borderRadius: const BorderRadius.vertical(top: Radius.circular(18)), placeholderIcon: CupertinoIcons.building_2_fill, placeholderColor: AppTheme.accentPurple),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Expanded(child: Text(v.name, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700))),
                        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: AppTheme.accentPurple.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)), child: Text(v.type, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.accentPurple, fontWeight: FontWeight.w600))),
                      ]),
                      const SizedBox(height: 6),
                      Row(children: [
                        const Icon(CupertinoIcons.person_2_fill, size: 12, color: AppTheme.textSecondary),
                        const SizedBox(width: 4),
                        Text(v.capacity, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
                        const Spacer(),
                        Text(v.price, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.accentGreen)),
                      ]),
                      if (v.amenities.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(spacing: 6, runSpacing: 4, children: v.amenities.take(4).map((a) =>
                            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: AppTheme.backgroundTertiary, borderRadius: BorderRadius.circular(6)), child: Text(a, style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.textSecondary)))).toList()),
                      ],
                    ]),
                  ),
                ]),
              ),
            );
          },
        )),
      ])),
    );
  }
}

// ─── Shared widgets ───────────────────────────────────────────────────────────
Widget _empty(String msg) => Center(
  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    const Icon(CupertinoIcons.search, size: 60, color: AppTheme.textTertiary),
    const SizedBox(height: 16),
    Text(msg, style: GoogleFonts.poppins(fontSize: 16, color: AppTheme.textSecondary)),
  ]),
);

// Stub screens for empty ones
class NearbyScreen extends StatelessWidget {
  const NearbyScreen({super.key});
  @override Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: CupertinoNavigationBar(middle: Text('Nearby', style: GoogleFonts.poppins(fontWeight: FontWeight.w600))),
    child: SafeArea(child: Center(child: Text('Nearby screen coming soon', style: GoogleFonts.poppins()))),
  );
}