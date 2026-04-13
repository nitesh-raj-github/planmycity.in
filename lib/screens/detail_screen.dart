import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/image_helper.dart';

// ─── House Detail ─────────────────────────────────────────────────────────────

class HouseDetailScreen extends StatefulWidget {
  final HouseItem house;
  const HouseDetailScreen({super.key, required this.house});
  @override State<HouseDetailScreen> createState() => _HouseDetailScreenState();
}

class _HouseDetailScreenState extends State<HouseDetailScreen> {
  bool _saved = false;
  @override void initState() {
    super.initState();
    _saved = AppData.isSaved(widget.house.id);
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.house;
    final colorMap = {'New': AppTheme.accentGreen, 'Hot': AppTheme.accentRed, 'Premium': AppTheme.accentPurple};
    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: Colors.white,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
                ),
                child: const Icon(CupertinoIcons.back, color: AppTheme.textPrimary, size: 20),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () { setState(() { _saved = !_saved; AppData.toggleSave(h.id); }); },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
                  ),
                  child: Icon(_saved ? CupertinoIcons.heart_fill : CupertinoIcons.heart, color: _saved ? AppTheme.accentRed : AppTheme.textPrimary, size: 20),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppTheme.primaryBlue.withValues(alpha: 0.1),
                child: Stack(
                  children: [
                    Center(child: Icon(CupertinoIcons.house_fill, size: 100, color: AppTheme.primaryBlue.withValues(alpha: 0.4))),
                    if (h.tag.isNotEmpty)
                      Positioned(
                        bottom: 16,
                        left: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: colorMap[h.tag] ?? AppTheme.accentOrange, borderRadius: BorderRadius.circular(20)),
                          child: Text(h.tag, style: GoogleFonts.poppins(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(h.name, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.textPrimary))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppTheme.primaryBlue.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      const Icon(CupertinoIcons.star_fill, size: 14, color: AppTheme.accentYellow),
                      const SizedBox(width: 4),
                      Text(h.rating, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                    ]),
                  ),
                ]),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(CupertinoIcons.location_fill, size: 14, color: AppTheme.primaryBlue),
                  const SizedBox(width: 4),
                  Text(h.location, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary)),
                ]),
                const SizedBox(height: 16),
                Text(h.price, style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.primaryBlue)),
                const SizedBox(height: 20),
                Wrap(spacing: 10, runSpacing: 8, children: [
                  _specChip(CupertinoIcons.bed_double_fill, h.bhk, AppTheme.primaryBlue),
                  _specChip(CupertinoIcons.resize, h.area, AppTheme.accentGreen),
                ]),
                const SizedBox(height: 20),
                Text('About', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(h.description, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary, height: 1.6)),
                if (h.amenities.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text('Amenities', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, runSpacing: 8, children: h.amenities.map((a) =>
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(color: AppTheme.backgroundTertiary, borderRadius: BorderRadius.circular(20)),
                        child: Text(a, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500)),
                      )).toList()),
                ],
                const SizedBox(height: 20),
                _reviewSection(h.id),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _contactBar(h.contact, 'Schedule Visit'),
    );
  }

  Widget _specChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 6),
        Text(label, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: color)),
      ]),
    );
  }

  Widget _reviewSection(String itemId) {
    final list = AppData.reviews.where((r) => r.itemId == itemId).toList();
    if (list.isEmpty) return const SizedBox();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Reviews', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
      const SizedBox(height: 10),
      ...list.map((r) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppTheme.backgroundPrimary, borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(r.userName, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
            const Spacer(),
            Row(children: List.generate(5, (i) => Icon(CupertinoIcons.star_fill, size: 12, color: i < r.rating ? AppTheme.accentYellow : AppTheme.textTertiary))),
          ]),
          const SizedBox(height: 4),
          Text(r.comment, style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textSecondary)),
          const SizedBox(height: 2),
          Text(r.date, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textTertiary)),
        ]),
      )),
    ]);
  }

  Widget _contactBar(String phone, String label) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 12, offset: const Offset(0, -3))]),
      child: Row(children: [
        Expanded(child: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: Container(
            height: 50, alignment: Alignment.center,
            decoration: BoxDecoration(border: Border.all(color: AppTheme.primaryBlue), borderRadius: BorderRadius.circular(14)),
            child: Text('Call', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.primaryBlue)),
          ),
        )),
        const SizedBox(width: 12),
        Expanded(flex: 2, child: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: Container(
            height: 50, alignment: Alignment.center,
            decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF007AFF), Color(0xFF0040DD)]), borderRadius: BorderRadius.circular(14)),
            child: Text(label, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
          ),
        )),
      ]),
    );
  }
}

// ─── Event Detail ─────────────────────────────────────────────────────────────
class EventDetailScreen extends StatefulWidget {
  final EventItem event;
  const EventDetailScreen({super.key, required this.event});
  @override State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  bool _saved = false;
  @override void initState() { super.initState(); _saved = AppData.isSaved(widget.event.id); }

  @override
  Widget build(BuildContext context) {
    final e = widget.event;
    final catColors = {'Cultural': AppTheme.accentPink, 'Food': AppTheme.accentOrange, 'Sports': AppTheme.accentGreen, 'Business': AppTheme.primaryBlue};
    final color = catColors[e.category] ?? AppTheme.accentPurple;

    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: color,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                child: const Icon(CupertinoIcons.back, color: Colors.white),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () { setState(() { _saved = !_saved; AppData.toggleSave(e.id); }); },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                  child: Icon(_saved ? CupertinoIcons.heart_fill : CupertinoIcons.heart, color: Colors.white),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  AppImage(
                    imageUrl: e.imageUrl,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                    placeholderIcon: CupertinoIcons.sparkles,
                    placeholderColor: color,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withValues(alpha: 0.5)],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                        child: Text(e.category, style: GoogleFonts.poppins(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 8),
                      Text(e.name, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                    ]),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  _infoTile(CupertinoIcons.calendar, e.date, color),
                  const SizedBox(width: 12),
                  _infoTile(CupertinoIcons.person_2_fill, e.attendees, AppTheme.accentPurple),
                ]),
                const SizedBox(height: 12),
                Row(children: [
                  _infoTile(CupertinoIcons.location_fill, e.venue, AppTheme.accentTeal),
                  const SizedBox(width: 12),
                  _infoTile(CupertinoIcons.tag_fill, e.price, e.price == 'Free' ? AppTheme.accentGreen : AppTheme.accentOrange),
                ]),
                const SizedBox(height: 20),
                Text('About', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(e.description, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary, height: 1.6)),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 12, offset: const Offset(0, -3))]),
        child: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: Container(
            height: 52, alignment: Alignment.center,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
            child: Text(e.price == 'Free' ? 'Register for Free' : 'Buy Tickets – ${e.price}', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String text, Color color) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500, color: AppTheme.textPrimary), maxLines: 2, overflow: TextOverflow.ellipsis)),
      ]),
    ));
  }
}

// ─── Market Detail ────────────────────────────────────────────────────────────
class MarketDetailScreen extends StatefulWidget {
  final MarketItem item;
  const MarketDetailScreen({super.key, required this.item});
  @override State<MarketDetailScreen> createState() => _MarketDetailScreenState();
}

class _MarketDetailScreenState extends State<MarketDetailScreen> {
  bool _saved = false;
  @override void initState() { super.initState(); _saved = AppData.isSaved(widget.item.id); }

  @override
  Widget build(BuildContext context) {
    final m = widget.item;
    final catColors = {'Electronics': AppTheme.primaryBlue, 'Furniture': AppTheme.accentOrange, 'Vehicles': AppTheme.accentGreen, 'Sports': AppTheme.accentPink};
    final catIcons = {'Electronics': CupertinoIcons.device_phone_portrait, 'Furniture': CupertinoIcons.bed_double_fill, 'Vehicles': CupertinoIcons.car_fill, 'Sports': CupertinoIcons.sportscourt_fill};
    final color = catColors[m.category] ?? AppTheme.accentPurple;
    final icon = catIcons[m.category] ?? CupertinoIcons.tag_fill;

    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: Colors.white,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)]),
                child: const Icon(CupertinoIcons.back, color: AppTheme.textPrimary),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () { setState(() { _saved = !_saved; AppData.toggleSave(m.id); }); },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)]),
                  child: Icon(_saved ? CupertinoIcons.heart_fill : CupertinoIcons.heart, color: _saved ? AppTheme.accentRed : AppTheme.textPrimary),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: color.withValues(alpha: 0.1),
                child: Center(child: Icon(icon, size: 100, color: color.withValues(alpha: 0.4))),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(m.name, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(m.price, style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.accentGreen)),
                const SizedBox(height: 16),
                Row(children: [
                  _chip(m.category, color),
                  const SizedBox(width: 8),
                  _chip(m.condition, m.condition == 'Like New' ? AppTheme.accentGreen : AppTheme.accentOrange),
                ]),
                const SizedBox(height: 20),
                Row(children: [
                  const Icon(CupertinoIcons.person_fill, size: 14, color: AppTheme.textSecondary),
                  const SizedBox(width: 6),
                  Text('Seller: ', style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary)),
                  Text(m.seller, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                ]),
                const SizedBox(height: 20),
                Text('Description', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(m.description, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary, height: 1.6)),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 12, offset: const Offset(0, -3))]),
        child: Row(children: [
          Expanded(child: CupertinoButton(
            padding: EdgeInsets.zero, onPressed: () {},
            child: Container(
              height: 50, alignment: Alignment.center,
              decoration: BoxDecoration(border: Border.all(color: AppTheme.primaryBlue), borderRadius: BorderRadius.circular(14)),
              child: Text('Chat', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.primaryBlue)),
            ),
          )),
          const SizedBox(width: 12),
          Expanded(flex: 2, child: CupertinoButton(
            padding: EdgeInsets.zero, onPressed: () {},
            child: Container(
              height: 50, alignment: Alignment.center,
              decoration: BoxDecoration(color: AppTheme.accentGreen, borderRadius: BorderRadius.circular(14)),
              child: Text('Call Seller', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
            ),
          )),
        ]),
      ),
    );
  }

  Widget _chip(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
    child: Text(label, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: color)),
  );
}

// ─── Place Detail ─────────────────────────────────────────────────────────────
class PlaceDetailScreen extends StatefulWidget {
  final PlaceItem place;
  const PlaceDetailScreen({super.key, required this.place});
  @override State<PlaceDetailScreen> createState() => _PlaceDetailScreenState();
}

class _PlaceDetailScreenState extends State<PlaceDetailScreen> {
  bool _saved = false;
  @override void initState() { super.initState(); _saved = AppData.isSaved(widget.place.id); }

  @override
  Widget build(BuildContext context) {
    final p = widget.place;
    final typeColors = {'Beach': AppTheme.accentTeal, 'Museum': AppTheme.accentIndigo, 'Temple': AppTheme.accentOrange, 'Shopping': AppTheme.accentPink, 'Park': AppTheme.accentGreen, 'Heritage': AppTheme.accentPurple};
    final color = typeColors[p.type] ?? AppTheme.primaryBlue;

    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: color,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                child: const Icon(CupertinoIcons.back, color: Colors.white),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () { setState(() { _saved = !_saved; AppData.toggleSave(p.id); }); },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                  child: Icon(_saved ? CupertinoIcons.heart_fill : CupertinoIcons.heart, color: Colors.white),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  AppImage(
                    imageUrl: p.imageUrl,
                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.cover,
                    placeholderIcon: CupertinoIcons.map_pin_ellipse,
                    placeholderColor: color,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withValues(alpha: 0.5)],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                        child: Text(p.type, style: GoogleFonts.poppins(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 6),
                      Text(p.name, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                    ]),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: _infoCard(CupertinoIcons.location_fill, 'Distance', p.distance, color)),
                  const SizedBox(width: 12),
                  Expanded(child: _infoCard(CupertinoIcons.star_fill, 'Rating', p.rating, AppTheme.accentYellow)),
                  const SizedBox(width: 12),
                  Expanded(child: _infoCard(CupertinoIcons.clock_fill, 'Timing', p.timing, AppTheme.accentGreen)),
                ]),
                const SizedBox(height: 20),
                Text('About', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(p.description, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary, height: 1.6)),
                const SizedBox(height: 20),
                _reviewSection(p.id),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 12, offset: const Offset(0, -3))]),
        child: CupertinoButton(
          padding: EdgeInsets.zero, onPressed: () {},
          child: Container(
            height: 52, alignment: Alignment.center,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(CupertinoIcons.map_fill, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text('Get Directions', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _infoCard(IconData icon, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
      child: Column(children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(height: 6),
        Text(label, style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.textSecondary)),
        const SizedBox(height: 2),
        Text(value, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.textPrimary), textAlign: TextAlign.center, maxLines: 2),
      ]),
    );
  }

  Widget _reviewSection(String itemId) {
    final list = AppData.reviews.where((r) => r.itemId == itemId).toList();
    if (list.isEmpty) return const SizedBox();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Reviews', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
      const SizedBox(height: 10),
      ...list.map((r) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppTheme.backgroundPrimary, borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(r.userName, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
            const Spacer(),
            Row(children: List.generate(5, (i) => Icon(CupertinoIcons.star_fill, size: 12, color: i < r.rating ? AppTheme.accentYellow : AppTheme.textTertiary))),
          ]),
          const SizedBox(height: 4),
          Text(r.comment, style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textSecondary)),
        ]),
      )),
    ]);
  }
}

// ─── Restaurant Detail ────────────────────────────────────────────────────────
class RestaurantDetailScreen extends StatefulWidget {
  final RestaurantItem restaurant;
  const RestaurantDetailScreen({super.key, required this.restaurant});
  @override State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen> {
  bool _saved = false;
  @override void initState() { super.initState(); _saved = AppData.isSaved(widget.restaurant.id); }

  @override
  Widget build(BuildContext context) {
    final r = widget.restaurant;
    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: Colors.white,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)]),
                child: const Icon(CupertinoIcons.back, color: AppTheme.textPrimary),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () { setState(() { _saved = !_saved; AppData.toggleSave(r.id); }); },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)]),
                  child: Icon(_saved ? CupertinoIcons.heart_fill : CupertinoIcons.heart, color: _saved ? AppTheme.accentRed : AppTheme.textPrimary),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  AppImage(
                    imageUrl: r.imageUrl,
                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.cover,
                    placeholderIcon: CupertinoIcons.flame_fill,
                    placeholderColor: AppTheme.accentOrange,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withValues(alpha: 0.3)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r.name, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(r.cuisine, style: GoogleFonts.poppins(fontSize: 15, color: AppTheme.textSecondary)),
                const SizedBox(height: 16),
                Row(children: [
                  _chip(r.priceRange, AppTheme.accentGreen),
                  const SizedBox(width: 8),
                  Row(children: [
                    const Icon(CupertinoIcons.star_fill, size: 14, color: AppTheme.accentYellow),
                    const SizedBox(width: 4),
                    Text(r.rating, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
                  ]),
                  const SizedBox(width: 8),
                  Row(children: [
                    const Icon(CupertinoIcons.clock, size: 14, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(r.time, style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textSecondary)),
                  ]),
                ]),
                const SizedBox(height: 16),
                Row(children: [
                  const Icon(CupertinoIcons.location_fill, size: 14, color: AppTheme.primaryBlue),
                  const SizedBox(width: 6),
                  Text(r.address, style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textSecondary)),
                ]),
                const SizedBox(height: 20),
                Text('About', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(r.description, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary, height: 1.6)),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 12, offset: const Offset(0, -3))]),
        child: Row(children: [
          Expanded(child: CupertinoButton(
            padding: EdgeInsets.zero, onPressed: () {},
            child: Container(
              height: 50, alignment: Alignment.center,
              decoration: BoxDecoration(border: Border.all(color: AppTheme.accentOrange), borderRadius: BorderRadius.circular(14)),
              child: Text('Directions', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.accentOrange)),
            ),
          )),
          const SizedBox(width: 12),
          Expanded(flex: 2, child: CupertinoButton(
            padding: EdgeInsets.zero, onPressed: () {},
            child: Container(
              height: 50, alignment: Alignment.center,
              decoration: BoxDecoration(color: AppTheme.accentOrange, borderRadius: BorderRadius.circular(14)),
              child: Text('Reserve Table', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
            ),
          )),
        ]),
      ),
    );
  }

  Widget _chip(String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
    child: Text(label, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: color)),
  );
}

// ─── Venue Detail ─────────────────────────────────────────────────────────────
class VenueDetailScreen extends StatefulWidget {
  final VenueItem venue;
  const VenueDetailScreen({super.key, required this.venue});
  @override State<VenueDetailScreen> createState() => _VenueDetailScreenState();
}

class _VenueDetailScreenState extends State<VenueDetailScreen> {
  bool _saved = false;
  @override void initState() { super.initState(); _saved = AppData.isSaved(widget.venue.id); }

  @override
  Widget build(BuildContext context) {
    final v = widget.venue;
    return Scaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: AppTheme.accentPurple,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                child: const Icon(CupertinoIcons.back, color: Colors.white),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () { setState(() { _saved = !_saved; AppData.toggleSave(v.id); }); },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                  child: Icon(_saved ? CupertinoIcons.heart_fill : CupertinoIcons.heart, color: Colors.white),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  AppImage(
                    imageUrl: v.imageUrl,
                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.cover,
                    placeholderIcon: CupertinoIcons.building_2_fill,
                    placeholderColor: AppTheme.accentPurple,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0x88000000)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Expanded(child: Text(v.name, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppTheme.accentPurple.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                    child: Text(v.type, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.accentPurple, fontWeight: FontWeight.w500)),
                  ),
                ]),
                const SizedBox(height: 8),
                Text(v.price, style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.w800, color: AppTheme.accentGreen)),
                const SizedBox(height: 16),
                Row(children: [
                  const Icon(CupertinoIcons.person_2_fill, size: 14, color: AppTheme.textSecondary),
                  const SizedBox(width: 6),
                  Text(v.capacity, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary)),
                ]),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(CupertinoIcons.location_fill, size: 14, color: AppTheme.primaryBlue),
                  const SizedBox(width: 6),
                  Text(v.address, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary)),
                ]),
                if (v.amenities.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text('Amenities', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Wrap(spacing: 8, runSpacing: 8, children: v.amenities.map((a) =>
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(color: AppTheme.backgroundTertiary, borderRadius: BorderRadius.circular(20)),
                        child: Text(a, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500)),
                      )).toList()),
                ],
                const SizedBox(height: 20),
                Text('About', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(v.description, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary, height: 1.6)),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.07), blurRadius: 12, offset: const Offset(0, -3))]),
        child: CupertinoButton(
          padding: EdgeInsets.zero, onPressed: () {},
          child: Container(
            height: 52, alignment: Alignment.center,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFFAF52DE), Color(0xFF6B2F8A)]),
              borderRadius: BorderRadius.all(Radius.circular(14)),
            ),
            child: Text('Book This Venue', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
          ),
        ),
      ),
    );
  }
}