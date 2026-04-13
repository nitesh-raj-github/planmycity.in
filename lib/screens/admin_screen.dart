import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/app_data.dart';
import '../widgets/image_helper.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> with SingleTickerProviderStateMixin {
  int _selectedTab = 0;
  final _tabs = ['Houses', 'Market', 'Events', 'Places', 'Restaurants', 'Venues'];
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.chevron_left, color: AppTheme.primaryBlue),
          onPressed: () => Navigator.pop(context),
        ),
        middle: Text('Admin Panel', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: AppTheme.accentRed.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
          child: Text('ADMIN', style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.accentRed)),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Stats bar
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStat('${AppData.houseListings.length}', 'Houses', AppTheme.primaryBlue),
                  _buildStat('${AppData.marketItems.length}', 'Products', AppTheme.accentGreen),
                  _buildStat('${AppData.events.length}', 'Events', AppTheme.accentPink),
                  _buildStat('${AppData.places.length}', 'Places', AppTheme.accentOrange),
                  _buildStat('${AppData.restaurants.length}', 'Restaurants', AppTheme.accentRed),
                  _buildStat('${AppData.venues.length}', 'Venues', AppTheme.accentPurple),
                ],
              ),
            ),

            // Tab bar
            Container(
              color: Colors.white,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: List.generate(_tabs.length, (i) {
                    final selected = _selectedTab == i;
                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedTab = i);
                        _pageController.jumpToPage(i);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: selected ? AppTheme.primaryBlue : AppTheme.backgroundTertiary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(_tabs[i],
                            style: GoogleFonts.poppins(
                                fontSize: 13, fontWeight: FontWeight.w500,
                                color: selected ? Colors.white : AppTheme.textSecondary)),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // Content
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _selectedTab = i),
                children: [
                  _buildHouseAdmin(),
                  _buildMarketAdmin(),
                  _buildEventAdmin(),
                  _buildPlaceAdmin(),
                  _buildRestaurantAdmin(),
                  _buildVenueAdmin(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: color)),
        Text(label, style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.textSecondary)),
      ],
    );
  }

  // ── City filter pill ──────────────────────────────────────────────────────
  Widget _buildCityFilter(String selectedCity, Function(String) onChanged) {
    return Container(
      height: 36,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: ['All', ...AppData.cities].map((city) {
          final selected = selectedCity == city;
          return GestureDetector(
            onTap: () => onChanged(city),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: selected ? AppTheme.accentRed : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: selected ? AppTheme.accentRed : AppTheme.separator.withValues(alpha: 0.5)),
              ),
              child: Text(city, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? Colors.white : AppTheme.textSecondary)),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ── HOUSE ADMIN ───────────────────────────────────────────────────────────
  String _houseCity = 'All';
  Widget _buildHouseAdmin() {
    final list = _houseCity == 'All'
        ? AppData.houseListings
        : AppData.houseListings.where((h) => h.city == _houseCity).toList();

    return StatefulBuilder(builder: (context, setState) {
      final filtered = _houseCity == 'All' ? AppData.houseListings : AppData.houseListings.where((h) => h.city == _houseCity).toList();
      return Column(
        children: [
          _buildCityFilter(_houseCity, (c) => setState(() => _houseCity = c)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 16, bottom: 8),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: Row(children: [
                    const Icon(CupertinoIcons.add_circled_solid, color: AppTheme.primaryBlue, size: 20),
                    const SizedBox(width: 4),
                    Text('Add House', style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.primaryBlue, fontWeight: FontWeight.w500)),
                  ]),
                  onPressed: () => _showAddHouseDialog(setState),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final h = filtered[i];
                return _adminCard(
                  title: h.name,
                  subtitle: '${h.location} · ${h.price}',
                  badge: h.city,
                  isActive: h.isActive,
                  color: AppTheme.primaryBlue,
                  icon: CupertinoIcons.house_fill,
                  onToggle: () => setState(() => h.isActive = !h.isActive),
                  onDelete: () => setState(() => AppData.houseListings.remove(h)),
                );
              },
            ),
          ),
        ],
      );
    });
  }

void _showAddHouseDialog(StateSetter setState) {
    final nameCtrl = TextEditingController();
    final locationCtrl = TextEditingController();
    final priceCtrl = TextEditingController();
    String city = 'Surat';
    String pickedImage = '';

    showCupertinoDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, dlgState) => CupertinoAlertDialog(
          title: const Text('Add House Listing'),
          content: Column(
            children: [
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () async {
                  final path = await ImagePickerHelper.pickImage(ctx);
                  if (path != null) dlgState(() => pickedImage = path);
                },
                child: Container(
                  height: 80, width: double.infinity,
                  decoration: BoxDecoration(color: AppTheme.primaryBlue.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)),
                  child: pickedImage.isEmpty
                    ? const Center(child: Icon(CupertinoIcons.camera_fill, color: AppTheme.primaryBlue, size: 28))
                    : ClipRRect(borderRadius: BorderRadius.circular(10), child: AppImage(imageUrl: pickedImage, height: 80, fit: BoxFit.cover)),
                ),
              ),
              const SizedBox(height: 8),
              CupertinoTextField(controller: nameCtrl, placeholder: 'Name (e.g. 2 BHK Flat)'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: locationCtrl, placeholder: 'Location'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: priceCtrl, placeholder: 'Price (e.g. ₹15,000/mo)'),
              const SizedBox(height: 8),
              CupertinoSegmentedControl<String>(
                children: {for (var c in AppData.cities) c: Text(c, style: const TextStyle(fontSize: 12))},
                groupValue: city,
                onValueChanged: (v) => dlgState(() => city = v),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            CupertinoDialogAction(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  setState(() {
                    AppData.houseListings.add(HouseItem(
                      id: 'h_\${DateTime.now().millisecondsSinceEpoch}',
                      city: city, name: nameCtrl.text, location: locationCtrl.text,
                      price: priceCtrl.text, tag: 'New', rating: '4.0', bhk: '2 BHK',
                      area: '1000 sq ft', contact: '+91 99999 00000',
                      description: '', imageUrl: pickedImage,
                    ));
                  });
                }
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  // ── MARKET ADMIN ──────────────────────────────────────────────────────────
  String _marketCity = 'All';
  Widget _buildMarketAdmin() {
    return StatefulBuilder(builder: (context, setState) {
      final filtered = _marketCity == 'All' ? AppData.marketItems : AppData.marketItems.where((m) => m.city == _marketCity).toList();
      return Column(
        children: [
          _buildCityFilter(_marketCity, (c) => setState(() => _marketCity = c)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 16, bottom: 8),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: Row(children: [
                    const Icon(CupertinoIcons.add_circled_solid, color: AppTheme.accentGreen, size: 20),
                    const SizedBox(width: 4),
                    Text('Add Product', style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.accentGreen, fontWeight: FontWeight.w500)),
                  ]),
                  onPressed: () => _showAddMarketDialog(setState),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final m = filtered[i];
                return _adminCard(
                  title: m.name,
                  subtitle: '${m.category} · ${m.price} · ${m.city}',
                  badge: m.condition,
                  isActive: m.isActive,
                  color: AppTheme.accentGreen,
                  icon: CupertinoIcons.bag_fill,
                  onToggle: () => setState(() => m.isActive = !m.isActive),
                  onDelete: () => setState(() => AppData.marketItems.remove(m)),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  void _showAddMarketDialog(StateSetter setState) {
    final nameCtrl = TextEditingController();
    final priceCtrl = TextEditingController();
    String city = 'Surat';
    String category = 'Electronics';

    showCupertinoDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, dlgState) => CupertinoAlertDialog(
          title: const Text('Add Market Item'),
          content: Column(
            children: [
              const SizedBox(height: 12),
              CupertinoTextField(controller: nameCtrl, placeholder: 'Product Name'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: priceCtrl, placeholder: 'Price (e.g. ₹25,000)'),
              const SizedBox(height: 8),
              CupertinoSegmentedControl<String>(
                children: {'Electronics': const Text('Electronics', style: TextStyle(fontSize: 10)), 'Furniture': const Text('Furniture', style: TextStyle(fontSize: 10)), 'Vehicles': const Text('Vehicles', style: TextStyle(fontSize: 10))},
                groupValue: category,
                onValueChanged: (v) => dlgState(() => category = v),
              ),
              const SizedBox(height: 8),
              CupertinoSegmentedControl<String>(
                children: {for (var c in AppData.cities) c: Text(c, style: const TextStyle(fontSize: 12))},
                groupValue: city,
                onValueChanged: (v) => dlgState(() => city = v),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            CupertinoDialogAction(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  setState(() {
                    AppData.marketItems.add(MarketItem(
                      id: 'm_${DateTime.now().millisecondsSinceEpoch}',
                      city: city,
                      name: nameCtrl.text,
                      category: category,
                      price: priceCtrl.text,
                      condition: 'Good',
                      seller: AppData.currentUser?.name ?? 'Admin',
                      contact: '+91 99999 00000',
                      description: '',
                    ));
                  });
                }
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  // ── EVENT ADMIN ───────────────────────────────────────────────────────────
  String _eventCity = 'All';
  Widget _buildEventAdmin() {
    return StatefulBuilder(builder: (context, setState) {
      final filtered = _eventCity == 'All' ? AppData.events : AppData.events.where((e) => e.city == _eventCity).toList();
      return Column(
        children: [
          _buildCityFilter(_eventCity, (c) => setState(() => _eventCity = c)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 16, bottom: 8),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: Row(children: [
                    const Icon(CupertinoIcons.add_circled_solid, color: AppTheme.accentPink, size: 20),
                    const SizedBox(width: 4),
                    Text('Add Event', style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.accentPink, fontWeight: FontWeight.w500)),
                  ]),
                  onPressed: () => _showAddEventDialog(setState),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final e = filtered[i];
                return _adminCard(
                  title: e.name,
                  subtitle: '${e.date} · ${e.venue}',
                  badge: e.city,
                  isActive: e.isActive,
                  color: AppTheme.accentPink,
                  icon: CupertinoIcons.sparkles,
                  onToggle: () => setState(() => e.isActive = !e.isActive),
                  onDelete: () => setState(() => AppData.events.remove(e)),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  void _showAddEventDialog(StateSetter setState) {
    final nameCtrl = TextEditingController();
    final dateCtrl = TextEditingController();
    final venueCtrl = TextEditingController();
    final priceCtrl = TextEditingController();
    String city = 'Surat';

    showCupertinoDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, dlgState) => CupertinoAlertDialog(
          title: const Text('Add Event'),
          content: Column(
            children: [
              const SizedBox(height: 12),
              CupertinoTextField(controller: nameCtrl, placeholder: 'Event Name'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: dateCtrl, placeholder: 'Date (e.g. Oct 12, 2025)'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: venueCtrl, placeholder: 'Venue'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: priceCtrl, placeholder: 'Price (e.g. Free or ₹200)'),
              const SizedBox(height: 8),
              CupertinoSegmentedControl<String>(
                children: {for (var c in AppData.cities) c: Text(c, style: const TextStyle(fontSize: 12))},
                groupValue: city,
                onValueChanged: (v) => dlgState(() => city = v),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            CupertinoDialogAction(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  setState(() {
                    AppData.events.add(EventItem(
                      id: 'e_${DateTime.now().millisecondsSinceEpoch}',
                      city: city,
                      name: nameCtrl.text,
                      date: dateCtrl.text,
                      venue: venueCtrl.text,
                      price: priceCtrl.text.isEmpty ? 'Free' : priceCtrl.text,
                      category: 'Cultural',
                      attendees: '100+',
                      description: '',
                    ));
                  });
                }
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  // ── PLACE ADMIN ───────────────────────────────────────────────────────────
  String _placeCity = 'All';
  Widget _buildPlaceAdmin() {
    return StatefulBuilder(builder: (context, setState) {
      final filtered = _placeCity == 'All' ? AppData.places : AppData.places.where((p) => p.city == _placeCity).toList();
      return Column(
        children: [
          _buildCityFilter(_placeCity, (c) => setState(() => _placeCity = c)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 16, bottom: 8),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: Row(children: [
                    const Icon(CupertinoIcons.add_circled_solid, color: AppTheme.accentOrange, size: 20),
                    const SizedBox(width: 4),
                    Text('Add Place', style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.accentOrange, fontWeight: FontWeight.w500)),
                  ]),
                  onPressed: () => _showAddPlaceDialog(setState),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final p = filtered[i];
                return _adminCard(
                  title: p.name,
                  subtitle: '${p.type} · ${p.distance} · ★${p.rating}',
                  badge: p.city,
                  isActive: p.isActive,
                  color: AppTheme.accentOrange,
                  icon: CupertinoIcons.map_pin_ellipse,
                  onToggle: () => setState(() => p.isActive = !p.isActive),
                  onDelete: () => setState(() => AppData.places.remove(p)),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  void _showAddPlaceDialog(StateSetter setState) {
    final nameCtrl = TextEditingController();
    final typeCtrl = TextEditingController();
    final distCtrl = TextEditingController();
    String city = 'Surat';

    showCupertinoDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, dlgState) => CupertinoAlertDialog(
          title: const Text('Add Place'),
          content: Column(
            children: [
              const SizedBox(height: 12),
              CupertinoTextField(controller: nameCtrl, placeholder: 'Place Name'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: typeCtrl, placeholder: 'Type (Beach / Museum / Temple...)'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: distCtrl, placeholder: 'Distance (e.g. 5 km)'),
              const SizedBox(height: 8),
              CupertinoSegmentedControl<String>(
                children: {for (var c in AppData.cities) c: Text(c, style: const TextStyle(fontSize: 12))},
                groupValue: city,
                onValueChanged: (v) => dlgState(() => city = v),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            CupertinoDialogAction(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  setState(() {
                    AppData.places.add(PlaceItem(
                      id: 'p_${DateTime.now().millisecondsSinceEpoch}',
                      city: city,
                      name: nameCtrl.text,
                      type: typeCtrl.text,
                      distance: distCtrl.text,
                      rating: '4.0',
                      timing: '9AM–6PM',
                      description: '',
                    ));
                  });
                }
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  // ── RESTAURANT ADMIN ──────────────────────────────────────────────────────
  String _restCity = 'All';
  Widget _buildRestaurantAdmin() {
    return StatefulBuilder(builder: (context, setState) {
      final filtered = _restCity == 'All' ? AppData.restaurants : AppData.restaurants.where((r) => r.city == _restCity).toList();
      return Column(
        children: [
          _buildCityFilter(_restCity, (c) => setState(() => _restCity = c)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 16, bottom: 8),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: Row(children: [
                    const Icon(CupertinoIcons.add_circled_solid, color: AppTheme.accentRed, size: 20),
                    const SizedBox(width: 4),
                    Text('Add Restaurant', style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.accentRed, fontWeight: FontWeight.w500)),
                  ]),
                  onPressed: () => _showAddRestDialog(setState),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final r = filtered[i];
                return _adminCard(
                  title: r.name,
                  subtitle: '${r.cuisine} · ★${r.rating} · ${r.city}',
                  badge: r.priceRange,
                  isActive: r.isActive,
                  color: AppTheme.accentRed,
                  icon: CupertinoIcons.flame_fill,
                  onToggle: () => setState(() => r.isActive = !r.isActive),
                  onDelete: () => setState(() => AppData.restaurants.remove(r)),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  void _showAddRestDialog(StateSetter setState) {
    final nameCtrl = TextEditingController();
    final cuisineCtrl = TextEditingController();
    final addrCtrl = TextEditingController();
    String city = 'Surat';

    showCupertinoDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, dlgState) => CupertinoAlertDialog(
          title: const Text('Add Restaurant'),
          content: Column(
            children: [
              const SizedBox(height: 12),
              CupertinoTextField(controller: nameCtrl, placeholder: 'Restaurant Name'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: cuisineCtrl, placeholder: 'Cuisine Type'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: addrCtrl, placeholder: 'Address'),
              const SizedBox(height: 8),
              CupertinoSegmentedControl<String>(
                children: {for (var c in AppData.cities) c: Text(c, style: const TextStyle(fontSize: 12))},
                groupValue: city,
                onValueChanged: (v) => dlgState(() => city = v),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            CupertinoDialogAction(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  setState(() {
                    AppData.restaurants.add(RestaurantItem(
                      id: 'r_${DateTime.now().millisecondsSinceEpoch}',
                      city: city,
                      name: nameCtrl.text,
                      cuisine: cuisineCtrl.text,
                      rating: '4.0',
                      time: '20 min',
                      priceRange: '₹₹',
                      address: addrCtrl.text,
                      description: '',
                    ));
                  });
                }
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  // ── VENUE ADMIN ───────────────────────────────────────────────────────────
  String _venueCity = 'All';
  Widget _buildVenueAdmin() {
    return StatefulBuilder(builder: (context, setState) {
      final filtered = _venueCity == 'All' ? AppData.venues : AppData.venues.where((v) => v.city == _venueCity).toList();
      return Column(
        children: [
          _buildCityFilter(_venueCity, (c) => setState(() => _venueCity = c)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 16, bottom: 8),
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  child: Row(children: [
                    const Icon(CupertinoIcons.add_circled_solid, color: AppTheme.accentPurple, size: 20),
                    const SizedBox(width: 4),
                    Text('Add Venue', style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.accentPurple, fontWeight: FontWeight.w500)),
                  ]),
                  onPressed: () => _showAddVenueDialog(setState),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final v = filtered[i];
                return _adminCard(
                  title: v.name,
                  subtitle: '${v.type} · ${v.capacity} · ${v.price}',
                  badge: v.city,
                  isActive: v.isActive,
                  color: AppTheme.accentPurple,
                  icon: CupertinoIcons.building_2_fill,
                  onToggle: () => setState(() => v.isActive = !v.isActive),
                  onDelete: () => setState(() => AppData.venues.remove(v)),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  void _showAddVenueDialog(StateSetter setState) {
    final nameCtrl = TextEditingController();
    final typeCtrl = TextEditingController();
    final capCtrl = TextEditingController();
    final priceCtrl = TextEditingController();
    String city = 'Surat';

    showCupertinoDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, dlgState) => CupertinoAlertDialog(
          title: const Text('Add Venue'),
          content: Column(
            children: [
              const SizedBox(height: 12),
              CupertinoTextField(controller: nameCtrl, placeholder: 'Venue Name'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: typeCtrl, placeholder: 'Type (Banquet / Farmhouse...)'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: capCtrl, placeholder: 'Capacity (e.g. 500 guests)'),
              const SizedBox(height: 8),
              CupertinoTextField(controller: priceCtrl, placeholder: 'Price per day'),
              const SizedBox(height: 8),
              CupertinoSegmentedControl<String>(
                children: {for (var c in AppData.cities) c: Text(c, style: const TextStyle(fontSize: 12))},
                groupValue: city,
                onValueChanged: (v) => dlgState(() => city = v),
              ),
            ],
          ),
          actions: [
            CupertinoDialogAction(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            CupertinoDialogAction(
              onPressed: () {
                if (nameCtrl.text.isNotEmpty) {
                  setState(() {
                    AppData.venues.add(VenueItem(
                      id: 'v_${DateTime.now().millisecondsSinceEpoch}',
                      city: city,
                      name: nameCtrl.text,
                      type: typeCtrl.text,
                      capacity: capCtrl.text,
                      price: priceCtrl.text,
                      address: '',
                      description: '',
                    ));
                  });
                }
                Navigator.pop(ctx);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  // ── Shared admin card ─────────────────────────────────────────────────────
  Widget _adminCard({
    required String title,
    required String subtitle,
    required String badge,
    required bool isActive,
    required Color color,
    required IconData icon,
    required VoidCallback onToggle,
    required VoidCallback onDelete,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isActive ? color.withValues(alpha: 0.2) : AppTheme.separator.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 70,
            decoration: BoxDecoration(
              color: isActive ? color : AppTheme.textTertiary,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(14), bottomLeft: Radius.circular(14)),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: isActive ? color : AppTheme.textTertiary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: isActive ? AppTheme.textPrimary : AppTheme.textTertiary), maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(subtitle, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 4),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
            child: Text(badge, style: GoogleFonts.poppins(fontSize: 10, color: color, fontWeight: FontWeight.w500)),
          ),
          CupertinoSwitch(value: isActive, onChanged: (_) => onToggle(), activeColor: color),
          CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.trash, color: AppTheme.accentRed, size: 18),
            onPressed: () {
              showCupertinoDialog(
                context: context,
                builder: (_) => CupertinoAlertDialog(
                  title: const Text('Delete?'),
                  content: Text('Remove "$title" permanently?'),
                  actions: [
                    CupertinoDialogAction(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                    CupertinoDialogAction(isDestructiveAction: true, onPressed: () { Navigator.pop(context); onDelete(); }, child: const Text('Delete')),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
