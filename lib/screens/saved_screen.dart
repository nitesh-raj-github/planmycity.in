import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/app_data.dart';
import 'detail_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});
  @override State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Saved', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      child: SafeArea(
        child: Column(children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tab,
              isScrollable: true,
              indicatorColor: AppTheme.primaryBlue,
              labelColor: AppTheme.primaryBlue,
              unselectedLabelColor: AppTheme.textSecondary,
              labelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
              tabs: const [
                Tab(text: 'Houses'),
                Tab(text: 'Events'),
                Tab(text: 'Market'),
                Tab(text: 'Places'),
                Tab(text: 'Venues'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tab,
              children: [
                _buildHouseList(),
                _buildEventList(),
                _buildMarketList(),
                _buildPlaceList(),
                _buildVenueList(),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _emptyState(String label) => Center(
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(CupertinoIcons.heart, size: 60, color: AppTheme.textTertiary),
      const SizedBox(height: 16),
      Text('No saved $label yet', style: GoogleFonts.poppins(fontSize: 16, color: AppTheme.textSecondary)),
      const SizedBox(height: 8),
      Text('Tap ♥ on any listing to save it here', style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textTertiary)),
    ]),
  );

  Widget _buildHouseList() {
    final list = AppData.houseListings.where((h) => AppData.isSaved(h.id)).toList();
    if (list.isEmpty) return _emptyState('houses');
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (_, i) {
        final h = list[i];
        return GestureDetector(
          onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => HouseDetailScreen(house: h))),
          child: _savedCard(
            icon: CupertinoIcons.house_fill,
            color: AppTheme.primaryBlue,
            title: h.name,
            subtitle: h.location,
            trailing: h.price,
            trailingColor: AppTheme.primaryBlue,
            id: h.id,
            onRemove: () => setState(() => AppData.toggleSave(h.id)),
          ),
        );
      },
    );
  }

  Widget _buildEventList() {
    final list = AppData.events.where((e) => AppData.isSaved(e.id)).toList();
    if (list.isEmpty) return _emptyState('events');
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (_, i) {
        final e = list[i];
        return GestureDetector(
          onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => EventDetailScreen(event: e))),
          child: _savedCard(
            icon: CupertinoIcons.sparkles,
            color: AppTheme.accentPink,
            title: e.name,
            subtitle: e.date,
            trailing: e.price,
            trailingColor: e.price == 'Free' ? AppTheme.accentGreen : AppTheme.accentOrange,
            id: e.id,
            onRemove: () => setState(() => AppData.toggleSave(e.id)),
          ),
        );
      },
    );
  }

  Widget _buildMarketList() {
    final list = AppData.marketItems.where((m) => AppData.isSaved(m.id)).toList();
    if (list.isEmpty) return _emptyState('market items');
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (_, i) {
        final m = list[i];
        return GestureDetector(
          onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => MarketDetailScreen(item: m))),
          child: _savedCard(
            icon: CupertinoIcons.bag_fill,
            color: AppTheme.accentGreen,
            title: m.name,
            subtitle: m.condition,
            trailing: m.price,
            trailingColor: AppTheme.accentGreen,
            id: m.id,
            onRemove: () => setState(() => AppData.toggleSave(m.id)),
          ),
        );
      },
    );
  }

  Widget _buildPlaceList() {
    final list = AppData.places.where((p) => AppData.isSaved(p.id)).toList();
    if (list.isEmpty) return _emptyState('places');
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (_, i) {
        final p = list[i];
        return GestureDetector(
          onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => PlaceDetailScreen(place: p))),
          child: _savedCard(
            icon: CupertinoIcons.map_pin_ellipse,
            color: AppTheme.accentTeal,
            title: p.name,
            subtitle: p.type,
            trailing: p.distance,
            trailingColor: AppTheme.accentTeal,
            id: p.id,
            onRemove: () => setState(() => AppData.toggleSave(p.id)),
          ),
        );
      },
    );
  }

  Widget _buildVenueList() {
    final list = AppData.venues.where((v) => AppData.isSaved(v.id)).toList();
    if (list.isEmpty) return _emptyState('venues');
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (_, i) {
        final v = list[i];
        return GestureDetector(
          onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => VenueDetailScreen(venue: v))),
          child: _savedCard(
            icon: CupertinoIcons.building_2_fill,
            color: AppTheme.accentPurple,
            title: v.name,
            subtitle: v.type,
            trailing: v.price,
            trailingColor: AppTheme.accentGreen,
            id: v.id,
            onRemove: () => setState(() => AppData.toggleSave(v.id)),
          ),
        );
      },
    );
  }

  Widget _savedCard({
    required IconData icon, required Color color, required String title,
    required String subtitle, required String trailing, required Color trailingColor,
    required String id, required VoidCallback onRemove,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Row(children: [
        Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 22),
        ),
        Expanded(child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(subtitle, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
          ]),
        )),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(trailing, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: trailingColor)),
            const SizedBox(height: 4),
            GestureDetector(
              onTap: onRemove,
              child: const Icon(CupertinoIcons.heart_fill, color: AppTheme.accentRed, size: 18),
            ),
          ]),
        ),
      ]),
    );
  }
}
