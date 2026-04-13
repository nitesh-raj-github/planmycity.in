import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/app_data.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();
  String _query = '';
  String _filter = 'All';

  final _filters = ['All', 'Houses', 'Events', 'Market', 'Places', 'Restaurants', 'Venues'];

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  List<_SearchResult> get _results {
    if (_query.isEmpty) return [];
    final q = _query.toLowerCase();
    final List<_SearchResult> out = [];

    if (_filter == 'All' || _filter == 'Houses') {
      for (final h in AppData.houseListings.where((h) => h.city == AppData.selectedCity)) {
        if (h.name.toLowerCase().contains(q) || h.location.toLowerCase().contains(q) || h.bhk.toLowerCase().contains(q)) {
          out.add(_SearchResult(id: h.id, title: h.name, subtitle: h.location, trailing: h.price, type: 'House', icon: CupertinoIcons.house_fill, color: AppTheme.primaryBlue, onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => HouseDetailScreen(house: h)))));
        }
      }
    }
    if (_filter == 'All' || _filter == 'Events') {
      for (final e in AppData.events.where((e) => e.city == AppData.selectedCity)) {
        if (e.name.toLowerCase().contains(q) || e.venue.toLowerCase().contains(q) || e.category.toLowerCase().contains(q)) {
          out.add(_SearchResult(id: e.id, title: e.name, subtitle: e.date, trailing: e.price, type: 'Event', icon: CupertinoIcons.calendar_today, color: AppTheme.accentPink, onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => EventDetailScreen(event: e)))));
        }
      }
    }
    if (_filter == 'All' || _filter == 'Market') {
      for (final m in AppData.marketItems.where((m) => m.city == AppData.selectedCity)) {
        if (m.name.toLowerCase().contains(q) || m.category.toLowerCase().contains(q)) {
          out.add(_SearchResult(id: m.id, title: m.name, subtitle: m.category, trailing: m.price, type: 'Market', icon: CupertinoIcons.bag_fill, color: AppTheme.accentGreen, onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => MarketDetailScreen(item: m)))));
        }
      }
    }
    if (_filter == 'All' || _filter == 'Places') {
      for (final p in AppData.places.where((p) => p.city == AppData.selectedCity)) {
        if (p.name.toLowerCase().contains(q) || p.type.toLowerCase().contains(q)) {
          out.add(_SearchResult(id: p.id, title: p.name, subtitle: p.type, trailing: p.distance, type: 'Place', icon: CupertinoIcons.map_pin_ellipse, color: AppTheme.accentTeal, onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => PlaceDetailScreen(place: p)))));
        }
      }
    }
    if (_filter == 'All' || _filter == 'Restaurants') {
      for (final r in AppData.restaurants.where((r) => r.city == AppData.selectedCity)) {
        if (r.name.toLowerCase().contains(q) || r.cuisine.toLowerCase().contains(q)) {
          out.add(_SearchResult(id: r.id, title: r.name, subtitle: r.cuisine, trailing: r.rating, type: 'Restaurant', icon: CupertinoIcons.flame_fill, color: AppTheme.accentOrange, onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => RestaurantDetailScreen(restaurant: r)))));
        }
      }
    }
    if (_filter == 'All' || _filter == 'Venues') {
      for (final v in AppData.venues.where((v) => v.city == AppData.selectedCity)) {
        if (v.name.toLowerCase().contains(q) || v.type.toLowerCase().contains(q)) {
          out.add(_SearchResult(id: v.id, title: v.name, subtitle: v.type, trailing: v.price, type: 'Venue', icon: CupertinoIcons.building_2_fill, color: AppTheme.accentPurple, onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => VenueDetailScreen(venue: v)))));
        }
      }
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Search in ${AppData.selectedCity}', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.pop(context),
          child: const Icon(CupertinoIcons.back, color: AppTheme.primaryBlue),
        ),
      ),
      child: SafeArea(
        child: Column(children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: CupertinoSearchTextField(
              controller: _ctrl,
              placeholder: 'Search houses, events, places...',
              style: GoogleFonts.poppins(fontSize: 15, color: AppTheme.textPrimary),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          // Filter chips
          Container(
            color: Colors.white,
            child: SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                itemCount: _filters.length,
                itemBuilder: (_, i) {
                  final selected = _filter == _filters[i];
                  return GestureDetector(
                    onTap: () => setState(() => _filter = _filters[i]),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: selected ? AppTheme.primaryBlue : AppTheme.backgroundTertiary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(_filters[i], style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? Colors.white : AppTheme.textSecondary)),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 1),
          // Results
          Expanded(
            child: _query.isEmpty
              ? _suggestionsView()
              : results.isEmpty
                ? Center(
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(CupertinoIcons.search, size: 60, color: AppTheme.textTertiary),
                      const SizedBox(height: 16),
                      Text('No results for "$_query"', style: GoogleFonts.poppins(fontSize: 16, color: AppTheme.textSecondary)),
                      const SizedBox(height: 8),
                      Text('Try a different keyword', style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textTertiary)),
                    ]),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: results.length,
                    itemBuilder: (_, i) {
                      final r = results[i];
                      return GestureDetector(
                        onTap: r.onTap,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
                          child: Row(children: [
                            Container(
                              margin: const EdgeInsets.all(12),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(color: r.color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                              child: Icon(r.icon, color: r.color, size: 20),
                            ),
                            Expanded(child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(r.title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                                Text(r.subtitle, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
                              ]),
                            )),
                            Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(color: r.color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                                  child: Text(r.type, style: GoogleFonts.poppins(fontSize: 10, color: r.color, fontWeight: FontWeight.w600)),
                                ),
                                const SizedBox(height: 4),
                                Text(r.trailing, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
                              ]),
                            ),
                          ]),
                        ),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }

  Widget _suggestionsView() {
    final suggestions = ['Vesu', '3 BHK', 'Navratri', 'Marathon', 'iPhone', 'Beach', 'Temple', 'Restaurant'];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Popular Searches', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: suggestions.map((s) =>
          GestureDetector(
            onTap: () { _ctrl.text = s; setState(() => _query = s); },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.separator.withValues(alpha: 0.5))),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(CupertinoIcons.search, size: 14, color: AppTheme.textSecondary),
                const SizedBox(width: 6),
                Text(s, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textPrimary)),
              ]),
            ),
          )).toList()),
      ]),
    );
  }
}

class _SearchResult {
  final String id, title, subtitle, trailing, type;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  _SearchResult({required this.id, required this.title, required this.subtitle, required this.trailing, required this.type, required this.icon, required this.color, required this.onTap});
}
