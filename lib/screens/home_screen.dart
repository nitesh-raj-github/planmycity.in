import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/section_header.dart';
import '../widgets/image_helper.dart';
import 'list_screens.dart';
import 'detail_screen.dart';
import 'auth_screen.dart';
import 'notifications_screen.dart';
import 'search_screen.dart';
import 'saved_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onCityChanged;
  const HomeScreen({super.key, this.onCityChanged});
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  bool _showBlurBar = false;
  int _bannerIndex = 0;
  final _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final show = _scrollController.offset > 10;
      if (show != _showBlurBar) setState(() => _showBlurBar = show);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _push(Widget screen) => Navigator.push(context, CupertinoPageRoute(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    final city = AppData.selectedCity;
    final user = AppData.currentUser;
    final unreadCount = AppData.notifications.where((n) => !n.isRead).length;

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          CupertinoSliverNavigationBar(
            backgroundColor: AppTheme.backgroundPrimary.withValues(alpha: 0.95),
            border: Border.all(color: Colors.transparent),
            largeTitle: Row(children: [
              _buildLogo(),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('PlanMyCity', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700, color: AppTheme.textPrimary, letterSpacing: -0.3)),
                GestureDetector(
                  onTap: _showCityPicker,
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(CupertinoIcons.location_fill, size: 12, color: AppTheme.primaryBlue),
                    const SizedBox(width: 3),
                    Text(city, style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.primaryBlue, fontWeight: FontWeight.w500)),
                    const Icon(CupertinoIcons.chevron_down, size: 10, color: AppTheme.primaryBlue),
                  ]),
                ),
              ])),
            ]),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              // Saved
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => _push(const SavedScreen()),
                child: const Icon(CupertinoIcons.heart, color: AppTheme.primaryBlue, size: 22),
              ),
              const SizedBox(width: 2),
              // Notifications
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => _push(const NotificationsScreen()),
                child: Stack(children: [
                  const Icon(CupertinoIcons.bell, color: AppTheme.primaryBlue, size: 22),
                  if (unreadCount > 0)
                    Positioned(top: 0, right: 0, child: Container(
                      width: 8, height: 8,
                      decoration: const BoxDecoration(color: AppTheme.accentRed, shape: BoxShape.circle),
                    )),
                ]),
              ),
              const SizedBox(width: 4),
              // Avatar
              GestureDetector(
                onTap: user == null ? () => _push(const AuthScreen()) : null,
                child: Container(
                  width: 34, height: 34,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF007AFF), Color(0xFF0040DD)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Center(child: Text(user != null ? user.avatar : '?', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600))),
                ),
              ),
            ]),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                // Search Bar (tappable → goes to SearchScreen)
                GestureDetector(
                  onTap: () => _push(const SearchScreen()),
                  child: Container(
                    height: 46,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.separator.withValues(alpha: 0.5)), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))]),
                    child: Row(children: [
                      const SizedBox(width: 14),
                      const Icon(CupertinoIcons.search, color: AppTheme.textTertiary, size: 18),
                      const SizedBox(width: 10),
                      Text('Search places, homes, events...', style: GoogleFonts.poppins(fontSize: 15, color: AppTheme.textTertiary)),
                    ]),
                  ),
                ),
                const SizedBox(height: 20),

                // Quick Access Grid
                _buildQuickGrid(),
                const SizedBox(height: 24),

                // Featured Banners
                _buildFeaturedBanner(),
                const SizedBox(height: 24),

                // House Rent
                SectionHeader(title: 'House Rent Nearby', actionLabel: 'View All', onAction: () => _push(const HouseRentScreen())),
                const SizedBox(height: 12),
                _buildHouseRentList(),
                const SizedBox(height: 24),

                // Places
                SectionHeader(title: 'Best Places to Visit', actionLabel: 'View All', onAction: () => _push(const PlacesScreen())),
                const SizedBox(height: 12),
                _buildPlacesList(),
                const SizedBox(height: 24),

                // Restaurants
                SectionHeader(title: 'Top Restaurants', actionLabel: 'View All', onAction: () => _push(const RestaurantsScreen())),
                const SizedBox(height: 12),
                _buildRestaurantsList(),
                const SizedBox(height: 24),

                // Marketplace
                SectionHeader(title: 'Buy & Sell', actionLabel: 'View All', onAction: () => _push(const MarketplaceScreen())),
                const SizedBox(height: 12),
                _buildMarketList(),
                const SizedBox(height: 24),

                // Events
                SectionHeader(title: 'Upcoming Events', actionLabel: 'View All', onAction: () => _push(const EventsScreen())),
                const SizedBox(height: 12),
                _buildEventsList(),
                const SizedBox(height: 24),

                // Venues
                SectionHeader(title: 'Event Venues', actionLabel: 'View All', onAction: () => _push(const VenuesScreen())),
                const SizedBox(height: 12),
                _buildVenuesList(),
                const SizedBox(height: 24),

                // Nearby Grid
                _buildNearbyGrid(),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ── City Picker ───────────────────────────────────────────────────────────
  void _showCityPicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (_) => CupertinoActionSheet(
        title: Text('Select Your City', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
        actions: AppData.cities.map((city) => CupertinoActionSheetAction(
          isDefaultAction: city == AppData.selectedCity,
          onPressed: () {
            AppData.selectedCity = city;
            widget.onCityChanged?.call();
            setState(() {});
            Navigator.pop(context);
          },
          child: Text(city, style: GoogleFonts.poppins(fontSize: 17)),
        )).toList(),
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel', style: GoogleFonts.poppins(fontSize: 17)),
        ),
      ),
    );
  }

  // ── Logo ──────────────────────────────────────────────────────────────────
  Widget _buildLogo() => Container(
    width: 38, height: 38,
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFF007AFF), Color(0xFF0040DD)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      borderRadius: BorderRadius.circular(10),
    ),
    child: const Icon(CupertinoIcons.map_fill, color: Colors.white, size: 20),
  );

  // ── Quick Grid ────────────────────────────────────────────────────────────
  Widget _buildQuickGrid() {
    final items = [
      {'label': 'House Rent', 'icon': CupertinoIcons.house_fill, 'color': AppTheme.primaryBlue, 'screen': const HouseRentScreen()},
      {'label': 'Buy & Sell', 'icon': CupertinoIcons.bag_fill, 'color': AppTheme.accentGreen, 'screen': const MarketplaceScreen()},
      {'label': 'Events', 'icon': CupertinoIcons.calendar_today, 'color': AppTheme.accentPink, 'screen': const EventsScreen()},
      {'label': 'Places', 'icon': CupertinoIcons.map_pin_ellipse, 'color': AppTheme.accentOrange, 'screen': const PlacesScreen()},
      {'label': 'Restaurants', 'icon': CupertinoIcons.flame_fill, 'color': AppTheme.accentRed, 'screen': const RestaurantsScreen()},
      {'label': 'Venues', 'icon': CupertinoIcons.building_2_fill, 'color': AppTheme.accentPurple, 'screen': const VenuesScreen()},
      {'label': 'Saved', 'icon': CupertinoIcons.heart_fill, 'color': AppTheme.accentTeal, 'screen': const SavedScreen()},
      {'label': 'Search', 'icon': CupertinoIcons.search, 'color': AppTheme.textSecondary, 'screen': const SearchScreen()},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 12, crossAxisSpacing: 0, childAspectRatio: 0.85),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        final color = item['color'] as Color;
        final icon = item['icon'] as IconData;
        final screen = item['screen'] as Widget;
        return GestureDetector(
          onTap: () => _push(screen),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              width: 62, height: 62,
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(18)),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 6),
            Text(item['label'] as String, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500, color: AppTheme.textPrimary), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
          ]),
        );
      },
    );
  }

  // ── Featured Banner ───────────────────────────────────────────────────────
  Widget _buildFeaturedBanner() {
    final banners = [
      {'title': 'Find Your Dream Home', 'sub': 'Verified listings in ${AppData.selectedCity}', 'c1': const Color(0xFF007AFF), 'c2': const Color(0xFF0040DD), 'icon': CupertinoIcons.house_fill, 'screen': const HouseRentScreen()},
      {'title': 'Events Near You', 'sub': 'Don\'t miss local events', 'c1': const Color(0xFFFF2D55), 'c2': const Color(0xFFAF0033), 'icon': CupertinoIcons.sparkles, 'screen': const EventsScreen()},
      {'title': 'Buy & Sell Locally', 'sub': 'Trusted marketplace', 'c1': const Color(0xFF34C759), 'c2': const Color(0xFF248A3D), 'icon': CupertinoIcons.bag_fill, 'screen': const MarketplaceScreen()},
      {'title': 'Best Places to Visit', 'sub': 'Explore ${AppData.selectedCity}', 'c1': const Color(0xFFFF9500), 'c2': const Color(0xFFBF5400), 'icon': CupertinoIcons.map_pin_ellipse, 'screen': const PlacesScreen()},
    ];

    return Column(children: [
      SizedBox(
        height: 160,
        child: PageView.builder(
          controller: _pageController,
          itemCount: banners.length,
          onPageChanged: (i) => setState(() => _bannerIndex = i),
          itemBuilder: (context, idx) {
            final b = banners[idx];
            return GestureDetector(
              onTap: () => _push(b['screen'] as Widget),
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [b['c1'] as Color, b['c2'] as Color], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(24),
                child: Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text(b['title'] as String, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                    const SizedBox(height: 6),
                    Text(b['sub'] as String, style: GoogleFonts.poppins(fontSize: 13, color: Colors.white.withValues(alpha: 0.85))),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.25), borderRadius: BorderRadius.circular(20)),
                      child: Text('Explore Now', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                  ])),
                  Icon(b['icon'] as IconData, size: 70, color: Colors.white.withValues(alpha: 0.3)),
                ]),
              ),
            );
          },
        ),
      ),
      const SizedBox(height: 10),
      // Page dots
      Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(banners.length, (i) =>
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: _bannerIndex == i ? 20 : 6, height: 6,
          decoration: BoxDecoration(
            color: _bannerIndex == i ? AppTheme.primaryBlue : AppTheme.textTertiary,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      )),
    ]);
  }

  // ── House Rent List ───────────────────────────────────────────────────────
  Widget _buildHouseRentList() {
    final houses = AppData.houseListings.where((h) => h.city == AppData.selectedCity && h.isActive).take(4).toList();
    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: houses.length,
        itemBuilder: (_, i) {
          final h = houses[i];
          return GestureDetector(
            onTap: () => _push(HouseDetailScreen(house: h)),
            child: Container(
              width: 200, margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 4))]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Stack(children: [
                  AppImage(imageUrl: h.imageUrl, width: 200, height: 110, fit: BoxFit.cover, borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), placeholderIcon: CupertinoIcons.house_fill, placeholderColor: AppTheme.primaryBlue),
                  if (h.tag.isNotEmpty)
                    Positioned(top: 10, left: 10, child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: h.tag == 'New' ? AppTheme.accentGreen : h.tag == 'Premium' ? AppTheme.accentPurple : AppTheme.accentRed, borderRadius: BorderRadius.circular(8)),
                      child: Text(h.tag, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                    )),
                ]),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(h.name, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                    Row(children: [
                      const Icon(CupertinoIcons.location_fill, size: 11, color: AppTheme.textSecondary),
                      const SizedBox(width: 2),
                      Expanded(child: Text(h.location, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textSecondary), overflow: TextOverflow.ellipsis)),
                    ]),
                    const SizedBox(height: 6),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(h.price, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.primaryBlue)),
                      Row(children: [
                        const Icon(CupertinoIcons.star_fill, size: 11, color: AppTheme.accentYellow),
                        const SizedBox(width: 2),
                        Text(h.rating, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500)),
                      ]),
                    ]),
                  ]),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ── Places List ───────────────────────────────────────────────────────────
  Widget _buildPlacesList() {
    final places = AppData.places.where((p) => p.city == AppData.selectedCity && p.isActive).take(5).toList();
    final colors = [AppTheme.accentTeal, AppTheme.accentOrange, AppTheme.accentGreen, AppTheme.accentPink, AppTheme.primaryBlue];
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: places.length,
        itemBuilder: (_, i) {
          final p = places[i];
          final color = colors[i % colors.length];
          return GestureDetector(
            onTap: () => _push(PlaceDetailScreen(place: p)),
            child: Container(
              width: 130, margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withValues(alpha: 0.2))),
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(10)), child: Icon(CupertinoIcons.map_pin_ellipse, color: color, size: 20)),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.name, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600), maxLines: 2, overflow: TextOverflow.ellipsis),
                  Text('${p.type} · ${p.distance}', style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.textSecondary)),
                ]),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ── Restaurants List ──────────────────────────────────────────────────────
  Widget _buildRestaurantsList() {
    final list = AppData.restaurants.where((r) => r.city == AppData.selectedCity && r.isActive).take(4).toList();
    return SizedBox(
      height: 165,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (_, i) {
          final r = list[i];
          return GestureDetector(
            onTap: () => _push(RestaurantDetailScreen(restaurant: r)),
            child: Container(
              width: 200, margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 4))]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                AppImage(imageUrl: r.imageUrl, width: 200, height: 90, fit: BoxFit.cover, borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), placeholderIcon: CupertinoIcons.flame_fill, placeholderColor: AppTheme.accentOrange),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(r.name, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
                    Text(r.cuisine, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textSecondary)),
                    const SizedBox(height: 4),
                    Row(children: [
                      const Icon(CupertinoIcons.star_fill, size: 11, color: AppTheme.accentYellow),
                      const SizedBox(width: 3),
                      Text(r.rating, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500)),
                      const SizedBox(width: 8),
                      const Icon(CupertinoIcons.clock, size: 11, color: AppTheme.textSecondary),
                      const SizedBox(width: 3),
                      Text(r.time, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textSecondary)),
                      const Spacer(),
                      Text(r.priceRange, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.accentGreen, fontWeight: FontWeight.w600)),
                    ]),
                  ]),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ── Market List ───────────────────────────────────────────────────────────
  Widget _buildMarketList() {
    final list = AppData.marketItems.where((m) => m.city == AppData.selectedCity && m.isActive).take(4).toList();
    final catIcons = {'Electronics': CupertinoIcons.device_phone_portrait, 'Furniture': CupertinoIcons.bed_double_fill, 'Vehicles': CupertinoIcons.car_fill};
    final catColors = {'Electronics': AppTheme.primaryBlue, 'Furniture': AppTheme.accentOrange, 'Vehicles': AppTheme.accentGreen};
    return SizedBox(
      height: 155,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (_, i) {
          final m = list[i];
          final color = catColors[m.category] ?? AppTheme.textSecondary;
          final icon = catIcons[m.category] ?? CupertinoIcons.tag_fill;
          return GestureDetector(
            onTap: () => _push(MarketDetailScreen(item: m)),
            child: Container(
              width: 180, margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 4))]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                AppImage(imageUrl: m.imageUrl, width: 180, height: 80, fit: BoxFit.cover, borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), placeholderIcon: icon, placeholderColor: color),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(m.name, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(m.condition, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textSecondary)),
                    const SizedBox(height: 4),
                    Text(m.price, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.accentGreen)),
                  ]),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ── Events List ───────────────────────────────────────────────────────────
  Widget _buildEventsList() {
    final list = AppData.events.where((e) => e.city == AppData.selectedCity && e.isActive).take(3).toList();
    final catColors = {'Cultural': AppTheme.accentPink, 'Food': AppTheme.accentOrange, 'Sports': AppTheme.accentGreen, 'Business': AppTheme.primaryBlue};
    return Column(children: list.map((e) {
      final color = catColors[e.category] ?? AppTheme.accentPurple;
      return GestureDetector(
        onTap: () => _push(EventDetailScreen(event: e)),
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 3))]),
          child: Row(children: [
            Container(width: 6, height: 72, decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.only(topLeft: Radius.circular(14), bottomLeft: Radius.circular(14)))),
            const SizedBox(width: 12),
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Icon(CupertinoIcons.sparkles, color: color, size: 22)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(e.name, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
              Text(e.date, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary)),
              Text(e.venue, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textTertiary)),
            ])),
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Column(children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: e.price == 'Free' ? AppTheme.accentGreen.withValues(alpha: 0.12) : AppTheme.accentOrange.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                  child: Text(e.price, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: e.price == 'Free' ? AppTheme.accentGreen : AppTheme.accentOrange)),
                ),
              ]),
            ),
          ]),
        ),
      );
    }).toList());
  }

  // ── Venues List ───────────────────────────────────────────────────────────
  Widget _buildVenuesList() {
    final list = AppData.venues.where((v) => v.city == AppData.selectedCity && v.isActive).toList();
    return SizedBox(
      height: 170,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (_, i) {
          final v = list[i];
          return GestureDetector(
            onTap: () => _push(VenueDetailScreen(venue: v)),
            child: Container(
              width: 210, margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 4))]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                AppImage(imageUrl: v.imageUrl, width: 210, height: 100, fit: BoxFit.cover, borderRadius: const BorderRadius.vertical(top: Radius.circular(16)), placeholderIcon: CupertinoIcons.building_2_fill, placeholderColor: AppTheme.accentPurple),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Expanded(child: Text(v.name, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis)),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: AppTheme.accentPurple.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(6)), child: Text(v.type, style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.accentPurple, fontWeight: FontWeight.w500))),
                    ]),
                    Text(v.capacity, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textSecondary)),
                    Text(v.price, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.accentGreen)),
                  ]),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ── Nearby Grid ───────────────────────────────────────────────────────────
  Widget _buildNearbyGrid() {
    final items = [
      {'name': 'Hospitals', 'icon': CupertinoIcons.heart_circle_fill, 'color': AppTheme.accentRed, 'count': '12'},
      {'name': 'Schools', 'icon': CupertinoIcons.book_fill, 'color': AppTheme.primaryBlue, 'count': '8'},
      {'name': 'ATM', 'icon': CupertinoIcons.creditcard_fill, 'color': AppTheme.accentGreen, 'count': '24'},
      {'name': 'Pharmacy', 'icon': CupertinoIcons.bandage_fill, 'color': AppTheme.accentOrange, 'count': '15'},
      {'name': 'Parks', 'icon': CupertinoIcons.tree, 'color': AppTheme.accentGreen, 'count': '6'},
      {'name': 'Petrol Pump', 'icon': CupertinoIcons.car_fill, 'color': AppTheme.accentPurple, 'count': '9'},
    ];

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Nearby Important', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
      const SizedBox(height: 12),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.1),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final item = items[i];
          final color = item['color'] as Color;
          return GestureDetector(
            onTap: () => _push(const PlacesScreen()),
            child: Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 3))]),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Icon(item['icon'] as IconData, color: color, size: 26)),
                const SizedBox(height: 8),
                Text(item['name'].toString(), style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500)),
                Text('${item['count']} nearby', style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.textSecondary)),
              ]),
            ),
          );
        },
      ),
    ]);
  }
}
