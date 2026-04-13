// app_data.dart – Central data store for PlanMyCity Advanced
// Simulates a backend – in production, replace with Firebase/Supabase

class AppData {
  static String selectedCity = 'Surat';
  static bool isDarkMode = false;

  static const List<String> cities = ['Surat', 'Rajkot', 'Ahmedabad', 'Vadodara'];

  // ── AUTH ──────────────────────────────────────────────────────────────────
  static AppUser? currentUser;
  static bool get isLoggedIn  => currentUser != null;
  static bool get isAdmin     => currentUser?.isAdmin ?? false;

  static final List<AppUser> users = [
    AppUser(
      id: 'admin_001', name: 'Admin', email: 'admin@planmycity.com',
      password: 'admin123', city: 'Surat', isAdmin: true, avatar: 'A',
      phone: '+91 98765 00000',
    ),
  ];

  static AppUser? login(String email, String password) {
    try {
      final user = users.firstWhere(
        (u) => u.email == email && u.password == password,
      );
      currentUser = user;
      return user;
    } catch (_) { return null; }
  }

  static AppUser signup({
    required String name, required String email,
    required String password, required String city, required String phone,
  }) {
    final user = AppUser(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name, email: email, password: password,
      city: city, isAdmin: false, avatar: name[0].toUpperCase(), phone: phone,
    );
    users.add(user);
    currentUser = user;
    return user;
  }

  static void logout() => currentUser = null;

  // ── NOTIFICATIONS ─────────────────────────────────────────────────────────
  static final List<NotifItem> notifications = [
    NotifItem(id: 'n1', title: 'New Event Near You!', body: 'Navratri Garba 2025 starts Oct 2 at VNSGU Ground.', time: '2h ago', icon: 'event', isRead: false),
    NotifItem(id: 'n2', title: 'House Alert', body: '3 new listings in Vesu, Surat matching your search.', time: '5h ago', icon: 'house', isRead: false),
    NotifItem(id: 'n3', title: 'Marketplace', body: 'Someone enquired about your iPhone listing.', time: '1d ago', icon: 'market', isRead: true),
    NotifItem(id: 'n4', title: 'Deal of the Day', body: 'MacBook Air M2 for ₹85,000 in Ahmedabad!', time: '2d ago', icon: 'market', isRead: true),
    NotifItem(id: 'n5', title: 'Event Reminder', body: 'Diamond City Marathon is tomorrow. Are you ready?', time: '3d ago', icon: 'event', isRead: true),
  ];

  // ── HOUSE RENT ────────────────────────────────────────────────────────────
  static final List<HouseItem> houseListings = [
    // Surat
    HouseItem(id:'h1', imageUrl:'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=600', city:'Surat', name:'3 BHK Premium Apartment', location:'Vesu, Surat', price:'₹18,000/mo', tag:'New', rating:'4.8', bhk:'3 BHK', area:'1450 sq ft', contact:'+91 98765 11111', amenities:['Parking','Gym','Pool'], description:'Spacious 3 BHK with modern interiors in the heart of Vesu.'),
    HouseItem(id:'h2', imageUrl:'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=600', city:'Surat', name:'2 BHK Flat', location:'Adajan, Surat', price:'₹12,000/mo', tag:'Hot', rating:'4.6', bhk:'2 BHK', area:'950 sq ft', contact:'+91 98765 22222', amenities:['Parking','Lift'], description:'Well-ventilated 2 BHK in prime Adajan location.'),
    HouseItem(id:'h3', imageUrl:'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=600', city:'Surat', name:'Studio Flat', location:'Athwa, Surat', price:'₹7,500/mo', tag:'', rating:'4.5', bhk:'1 RK', area:'420 sq ft', contact:'+91 98765 33333', amenities:['Lift'], description:'Cozy studio near Athwa Gate market.'),
    HouseItem(id:'h4', imageUrl:'https://images.unsplash.com/photo-1580587771525-78b9dba3b914?w=600', city:'Surat', name:'4 BHK Bungalow', location:'Pal, Surat', price:'₹45,000/mo', tag:'Premium', rating:'4.9', bhk:'4 BHK', area:'3200 sq ft', contact:'+91 98765 44444', amenities:['Parking','Gym','Pool','Garden'], description:'Luxurious bungalow with private garden and swimming pool.'),
    HouseItem(id:'h11', imageUrl:'https://images.unsplash.com/photo-1574362848149-11496d93a7c7?w=600', city:'Surat', name:'1 BHK Flat', location:'Citylight, Surat', price:'₹9,000/mo', tag:'New', rating:'4.3', bhk:'1 BHK', area:'650 sq ft', contact:'+91 98765 55555', amenities:['Parking'], description:'Modern 1 BHK in Citylight area with good connectivity.'),
    // Rajkot
    HouseItem(id:'h5', imageUrl:'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=600', city:'Rajkot', name:'2 BHK Apartment', location:'Kalawad Road, Rajkot', price:'₹9,000/mo', tag:'New', rating:'4.4', bhk:'2 BHK', area:'900 sq ft', contact:'+91 97123 11111', amenities:['Parking'], description:'Affordable 2 BHK on Kalawad Road.'),
    HouseItem(id:'h6', imageUrl:'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=600', city:'Rajkot', name:'3 BHK Villa', location:'University Road, Rajkot', price:'₹22,000/mo', tag:'Hot', rating:'4.7', bhk:'3 BHK', area:'2100 sq ft', contact:'+91 97123 22222', amenities:['Parking','Garden'], description:'Spacious villa near Saurashtra University.'),
    HouseItem(id:'h7', imageUrl:'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=600', city:'Rajkot', name:'1 BHK Flat', location:'Mavdi, Rajkot', price:'₹6,000/mo', tag:'', rating:'4.2', bhk:'1 BHK', area:'580 sq ft', contact:'+91 97123 33333', amenities:[], description:'Budget-friendly 1 BHK in Mavdi.'),
    // Ahmedabad
    HouseItem(id:'h8', imageUrl:'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=600', city:'Ahmedabad', name:'3 BHK Flat', location:'Bodakdev, Ahmedabad', price:'₹25,000/mo', tag:'Premium', rating:'4.8', bhk:'3 BHK', area:'1600 sq ft', contact:'+91 96543 11111', amenities:['Parking','Gym','Pool'], description:'Premium 3 BHK in Bodakdev with all modern amenities.'),
    HouseItem(id:'h9', imageUrl:'https://images.unsplash.com/photo-1600607687939-ce8a6d19abff?w=600', city:'Ahmedabad', name:'2 BHK Apartment', location:'Satellite, Ahmedabad', price:'₹16,000/mo', tag:'Hot', rating:'4.6', bhk:'2 BHK', area:'1100 sq ft', contact:'+91 96543 22222', amenities:['Parking','Lift'], description:'Well-located 2 BHK in Satellite area.'),
    HouseItem(id:'h10', imageUrl:'https://images.unsplash.com/photo-1617806118233-18e1de247200?w=600', city:'Ahmedabad', name:'Studio in SG Road', location:'SG Road, Ahmedabad', price:'₹10,000/mo', tag:'New', rating:'4.5', bhk:'1 RK', area:'450 sq ft', contact:'+91 96543 33333', amenities:['Lift'], description:'Compact studio on SG Road.'),
    // Vadodara
    HouseItem(id:'h12', imageUrl:'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600', city:'Vadodara', name:'3 BHK Flat', location:'Alkapuri, Vadodara', price:'₹20,000/mo', tag:'Premium', rating:'4.7', bhk:'3 BHK', area:'1400 sq ft', contact:'+91 95432 11111', amenities:['Parking','Gym'], description:'Elegant 3 BHK in prestigious Alkapuri.'),
    HouseItem(id:'h13', imageUrl:'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?w=600', city:'Vadodara', name:'2 BHK Apartment', location:'Gotri, Vadodara', price:'₹11,000/mo', tag:'Hot', rating:'4.5', bhk:'2 BHK', area:'980 sq ft', contact:'+91 95432 22222', amenities:['Parking'], description:'Good-value 2 BHK near Gotri Road.'),
  ];

  // ── MARKETPLACE ───────────────────────────────────────────────────────────
  static final List<MarketItem> marketItems = [
    // Surat
    MarketItem(id:'m1', city:'Surat', name:'iPhone 13 Pro', category:'Electronics', price:'₹52,000', condition:'Like New', seller:'Rahul P.', contact:'+91 98765 55555', description:'Perfect condition, comes with original box and charger. 1 year old.'),
    MarketItem(id:'m2', city:'Surat', name:'Wooden Sofa Set', category:'Furniture', price:'₹18,000', condition:'Good', seller:'Priya S.', contact:'+91 98765 66666', description:'5-seater teak wood sofa set, minor wear on armrests.'),
    MarketItem(id:'m3', city:'Surat', name:'Honda Activa 2022', category:'Vehicles', price:'₹65,000', condition:'Good', seller:'Amit M.', contact:'+91 98765 77777', description:'2022 model, 18,000 km driven. Service record available.'),
    MarketItem(id:'m4', city:'Surat', name:'Samsung 43" TV', category:'Electronics', price:'₹22,000', condition:'Like New', seller:'Neha V.', contact:'+91 98765 88888', description:'Samsung Crystal 4K, only 8 months old. Shifting to another city.'),
    MarketItem(id:'m14', city:'Surat', name:'Cycle Trek FX3', category:'Sports', price:'₹12,000', condition:'Good', seller:'Kiran D.', contact:'+91 98765 99999', description:'Trek hybrid cycle, great for city rides. Some scratches on frame.'),
    // Rajkot
    MarketItem(id:'m5', city:'Rajkot', name:'Royal Enfield 350', category:'Vehicles', price:'₹1,20,000', condition:'Good', seller:'Jayesh B.', contact:'+91 97123 44444', description:'2021 Bullet 350, 25,000 km, single owner.'),
    MarketItem(id:'m6', city:'Rajkot', name:'OnePlus 11 5G', category:'Electronics', price:'₹38,000', condition:'Like New', seller:'Hiral P.', contact:'+91 97123 55555', description:'6 months old, 256GB, all accessories included.'),
    MarketItem(id:'m7', city:'Rajkot', name:'Study Table + Chair', category:'Furniture', price:'₹4,500', condition:'Good', seller:'Ravi K.', contact:'+91 97123 66666', description:'Sturdy study table with ergonomic chair.'),
    // Ahmedabad
    MarketItem(id:'m8', city:'Ahmedabad', name:'MacBook Air M2', category:'Electronics', price:'₹85,000', condition:'Like New', seller:'Dev S.', contact:'+91 96543 44444', description:'M2 chip, 8GB RAM, 256GB SSD. 4 months old, full warranty.'),
    MarketItem(id:'m9', city:'Ahmedabad', name:'Tata Nexon EV', category:'Vehicles', price:'₹12,50,000', condition:'Good', seller:'Maulik J.', contact:'+91 96543 55555', description:'2022 model, 22,000 km. All service history with Tata service.'),
    MarketItem(id:'m10', city:'Ahmedabad', name:'King Size Bed', category:'Furniture', price:'₹28,000', condition:'Good', seller:'Naina R.', contact:'+91 96543 66666', description:'Teakwood king size bed with storage drawers.'),
    // Vadodara
    MarketItem(id:'m11', city:'Vadodara', name:'Yamaha R15 V4', category:'Vehicles', price:'₹1,40,000', condition:'Like New', seller:'Parth S.', contact:'+91 95432 33333', description:'2023 model, 8,000 km. All insurance and service up to date.'),
    MarketItem(id:'m12', city:'Vadodara', name:'iPad Air 5th Gen', category:'Electronics', price:'₹42,000', condition:'Like New', seller:'Tanvi M.', contact:'+91 95432 44444', description:'64GB Wi-Fi, comes with Apple Pencil and cover.'),
  ];

  // ── EVENTS ────────────────────────────────────────────────────────────────
  static final List<EventItem> events = [
    // Surat
    EventItem(id:'e1', city:'Surat', name:'Navratri Garba 2025', date:'Oct 2–11, 2025', venue:'VNSGU Ground', price:'Free', category:'Cultural', attendees:'5000+', description:'The biggest Navratri celebration in South Gujarat with celebrity performances.'),
    EventItem(id:'e2', city:'Surat', name:'Surat Food Festival', date:'Nov 15–18, 2025', venue:'Central Park', price:'₹200', category:'Food', attendees:'10,000+', description:'150+ food stalls featuring Surti street food, regional cuisines and live music.'),
    EventItem(id:'e3', city:'Surat', name:'Diamond City Marathon', date:'Dec 5, 2025', venue:'Ring Road', price:'₹500', category:'Sports', attendees:'2000+', description:'Annual marathon with 5K, 10K and 21K categories. Register early!'),
    EventItem(id:'e4', city:'Surat', name:'Textile Expo 2025', date:'Jan 10–15, 2026', venue:'Surat Exhibition', price:'₹100', category:'Business', attendees:'15,000+', description:'Asia\'s largest textile exhibition showcasing the latest fabrics and machinery.'),
    // Rajkot
    EventItem(id:'e5', city:'Rajkot', name:'Rajkot Mahotsav', date:'Dec 12–15, 2025', venue:'Race Course Ground', price:'Free', category:'Cultural', attendees:'20,000+', description:'Annual city festival with cultural performances, exhibitions and food.'),
    EventItem(id:'e6', city:'Rajkot', name:'Saurashtra Cricket T20', date:'Nov 20, 2025', venue:'Khanderi Stadium', price:'₹300', category:'Sports', attendees:'8,000+', description:'Saurashtra vs Baroda T20 clash at the iconic Khanderi Cricket Stadium.'),
    EventItem(id:'e7', city:'Rajkot', name:'Kathiyawadi Food Fair', date:'Jan 5, 2026', venue:'Jubilee Garden', price:'₹150', category:'Food', attendees:'5,000+', description:'Authentic Kathiyawadi cuisine — bajra rotla, undhiyu, fafda, and more.'),
    // Ahmedabad
    EventItem(id:'e8', city:'Ahmedabad', name:'Ahmedabad Lit Fest', date:'Oct 25–27, 2025', venue:'CEPT University', price:'₹500', category:'Cultural', attendees:'3,000+', description:'Annual literary festival featuring renowned authors, poets and thinkers.'),
    EventItem(id:'e9', city:'Ahmedabad', name:'Vibrant Gujarat Summit', date:'Jan 10–12, 2026', venue:'Mahatma Mandir', price:'Invite Only', category:'Business', attendees:'50,000+', description:'Global investors summit attracting industry leaders from 100+ countries.'),
    EventItem(id:'e10', city:'Ahmedabad', name:'Kite Festival (Uttarayan)', date:'Jan 14, 2026', venue:'Sabarmati Riverfront', price:'Free', category:'Cultural', attendees:'1,00,000+', description:'Celebrate Uttarayan with colorful kites over the Sabarmati riverfront.'),
    // Vadodara
    EventItem(id:'e11', city:'Vadodara', name:'Baroda Museum Art Walk', date:'Nov 10, 2025', venue:'Baroda Museum', price:'₹100', category:'Cultural', attendees:'1,000+', description:'Guided night walk through Baroda Museum\'s priceless collection.'),
    EventItem(id:'e12', city:'Vadodara', name:'Vadodara Half Marathon', date:'Dec 28, 2025', venue:'Sayajibaug Ground', price:'₹400', category:'Sports', attendees:'3,000+', description:'Run through the heritage city with categories for all fitness levels.'),
  ];

  // ── PLACES ────────────────────────────────────────────────────────────────
  static final List<PlaceItem> places = [
    // Surat
    PlaceItem(id:'p1', city:'Surat', name:'Dumas Beach', type:'Beach', distance:'12 km', rating:'4.5', timing:'24 Hours', description:'Famous beach with black sand, known for its scenic sunset views.'),
    PlaceItem(id:'p2', city:'Surat', name:'Science Centre', type:'Museum', distance:'5 km', rating:'4.6', timing:'10AM–6PM', description:'Interactive science museum perfect for families with kids.'),
    PlaceItem(id:'p3', city:'Surat', name:'Ambika Niketan Temple', type:'Temple', distance:'7 km', rating:'4.7', timing:'6AM–9PM', description:'Ancient temple dedicated to Goddess Ambika, beautifully lit at night.'),
    PlaceItem(id:'p4', city:'Surat', name:'Sardar Patel Museum', type:'Museum', distance:'3 km', rating:'4.3', timing:'9AM–5PM', description:'Museum showcasing the life and work of Sardar Vallabhbhai Patel.'),
    PlaceItem(id:'p5', city:'Surat', name:'VR Mall Surat', type:'Shopping', distance:'4 km', rating:'4.4', timing:'11AM–10PM', description:'Premium shopping destination with 200+ stores and food court.'),
    // Rajkot
    PlaceItem(id:'p6', city:'Rajkot', name:'Jubilee Garden', type:'Park', distance:'2 km', rating:'4.3', timing:'6AM–8PM', description:'Lush city garden perfect for morning walks and family picnics.'),
    PlaceItem(id:'p7', city:'Rajkot', name:'Ranjit Vilas Palace', type:'Heritage', distance:'6 km', rating:'4.6', timing:'9AM–5PM', description:'19th century royal palace with Indo-European architecture.'),
    PlaceItem(id:'p8', city:'Rajkot', name:'Watson Museum', type:'Museum', distance:'3 km', rating:'4.4', timing:'9AM–6PM', description:'Gujarat\'s largest museum with historical artifacts and art.'),
    PlaceItem(id:'p9', city:'Rajkot', name:'Rotary Dolls Museum', type:'Museum', distance:'4 km', rating:'4.5', timing:'9AM–12PM, 3PM–6PM', description:'Unique museum with dolls from 100+ countries.'),
    // Ahmedabad
    PlaceItem(id:'p10', city:'Ahmedabad', name:'Sabarmati Ashram', type:'Heritage', distance:'5 km', rating:'4.8', timing:'8:30AM–6:30PM', description:'Mahatma Gandhi\'s home and headquarters of the independence movement.'),
    PlaceItem(id:'p11', city:'Ahmedabad', name:'Adalaj Stepwell', type:'Heritage', distance:'18 km', rating:'4.7', timing:'6AM–6PM', description:'15th century stepwell with intricate carvings and architecture.'),
    PlaceItem(id:'p12', city:'Ahmedabad', name:'Kankaria Lake', type:'Park', distance:'8 km', rating:'4.5', timing:'9AM–10PM', description:'Lakefront with zoo, kids\' rides, and beautiful evening light shows.'),
    PlaceItem(id:'p13', city:'Ahmedabad', name:'Akshardham Temple', type:'Temple', distance:'12 km', rating:'4.9', timing:'9:30AM–7:30PM', description:'Stunning BAPS temple complex with water shows and exhibitions.'),
    // Vadodara
    PlaceItem(id:'p14', city:'Vadodara', name:'Laxmi Vilas Palace', type:'Heritage', distance:'3 km', rating:'4.8', timing:'9:30AM–5PM', description:'Largest private residence ever built, four times the size of Buckingham Palace.'),
    PlaceItem(id:'p15', city:'Vadodara', name:'Sayajibaug', type:'Park', distance:'2 km', rating:'4.6', timing:'6AM–8PM', description:'Sprawling garden with a zoo, museum, and flower show.'),
  ];

  // ── RESTAURANTS ───────────────────────────────────────────────────────────
  static final List<RestaurantItem> restaurants = [
    // Surat
    RestaurantItem(id:'r1', city:'Surat', name:'Honest Restaurant', cuisine:'Gujarati', rating:'4.7', time:'20 min', priceRange:'₹₹', address:'Mahidharpura, Surat', description:'Iconic Surti thali since 1956. A must-visit for authentic Gujarati food.'),
    RestaurantItem(id:'r2', city:'Surat', name:'Fortune Restaurant', cuisine:'Multi-Cuisine', rating:'4.5', time:'30 min', priceRange:'₹₹₹', address:'Ring Road, Surat', description:'Fine dining restaurant with live cooking stations and city views.'),
    RestaurantItem(id:'r3', city:'Surat', name:'Toran Dining', cuisine:'Gujarati Thali', rating:'4.8', time:'15 min', priceRange:'₹', address:'Chowk, Surat', description:'Unlimited Gujarati thali served in traditional style.'),
    RestaurantItem(id:'r4', city:'Surat', name:'New Udipi', cuisine:'South Indian', rating:'4.4', time:'25 min', priceRange:'₹', address:'Adajan, Surat', description:'Best dosa and idli in Surat with authentic South Indian flavors.'),
    RestaurantItem(id:'r11', city:'Surat', name:'Chinese Pavilion', cuisine:'Chinese', rating:'4.3', time:'35 min', priceRange:'₹₹', address:'Vesu, Surat', description:'Popular Chinese restaurant with Indo-Chinese fusion menu.'),
    // Rajkot
    RestaurantItem(id:'r5', city:'Rajkot', name:'Gokul Chat', cuisine:'Street Food', rating:'4.6', time:'10 min', priceRange:'₹', address:'Dhebar Road, Rajkot', description:'Famous for pani puri, bhel puri and sev puri. Local legend since 1980.'),
    RestaurantItem(id:'r6', city:'Rajkot', name:'Havmor Restaurant', cuisine:'Multi-Cuisine', rating:'4.5', time:'20 min', priceRange:'₹₹', address:'Yagnik Road, Rajkot', description:'Popular chain with great Gujarati meals and desserts.'),
    RestaurantItem(id:'r7', city:'Rajkot', name:'Patel Dhaba', cuisine:'Kathiyawadi', rating:'4.7', time:'15 min', priceRange:'₹', address:'Rajkot Highway', description:'Authentic Kathiyawadi food — bajra rotla, undhiyu and lots more.'),
    // Ahmedabad
    RestaurantItem(id:'r8', city:'Ahmedabad', name:'Agashiye', cuisine:'Gujarati Thali', rating:'4.9', time:'30 min', priceRange:'₹₹₹', address:'House of MG, Ahmedabad', description:'Heritage rooftop restaurant serving royal Gujarati cuisine. Book in advance!'),
    RestaurantItem(id:'r9', city:'Ahmedabad', name:'Gordhan Thal', cuisine:'Gujarati', rating:'4.7', time:'20 min', priceRange:'₹₹', address:'CG Road, Ahmedabad', description:'Premium thali restaurant with extensive menu and dessert variety.'),
    RestaurantItem(id:'r10', city:'Ahmedabad', name:'Vishalla', cuisine:'Gujarati Village Theme', rating:'4.8', time:'35 min', priceRange:'₹₹₹', address:'Sarkhej, Ahmedabad', description:'Traditional village-themed restaurant under open sky with folk performances.'),
    // Vadodara
    RestaurantItem(id:'r12', city:'Vadodara', name:'Mandap', cuisine:'Gujarati Thali', rating:'4.8', time:'25 min', priceRange:'₹₹', address:'Alkapuri, Vadodara', description:'Award-winning thali restaurant serving authentic Baroda cuisine.'),
    RestaurantItem(id:'r13', city:'Vadodara', name:'Lemon Grass', cuisine:'Thai & Asian', rating:'4.5', time:'30 min', priceRange:'₹₹₹', address:'Sayajigunj, Vadodara', description:'Best Thai food in Vadodara with authentic ingredients.'),
  ];

  // ── VENUES ────────────────────────────────────────────────────────────────
  static final List<VenueItem> venues = [
    // Surat
    VenueItem(id:'v1', city:'Surat', name:'Royal Garden Farmhouse', type:'Farmhouse', capacity:'500 guests', price:'₹80,000/day', address:'Udhna, Surat', amenities:['Parking','Catering','DJ','Decoration'], description:'Sprawling farmhouse with lush gardens, ideal for weddings.'),
    VenueItem(id:'v2', city:'Surat', name:'Celebration Hall', type:'Banquet', capacity:'300 guests', price:'₹50,000/day', address:'Katargam, Surat', amenities:['AC','Catering','Parking'], description:'Premium AC banquet hall in central Surat.'),
    VenueItem(id:'v3', city:'Surat', name:'Green Meadows Ground', type:'Open Ground', capacity:'1000 guests', price:'₹1,20,000/day', address:'Pal, Surat', amenities:['Parking','Generator','Catering'], description:'Massive open ground for large events and exhibitions.'),
    // Rajkot
    VenueItem(id:'v4', city:'Rajkot', name:'Sheetal Garden', type:'Farmhouse', capacity:'400 guests', price:'₹60,000/day', address:'Kalavad Road, Rajkot', amenities:['Garden','Catering','DJ'], description:'Beautiful garden venue with natural landscaping.'),
    VenueItem(id:'v5', city:'Rajkot', name:'Crystal Banquet', type:'Banquet', capacity:'250 guests', price:'₹40,000/day', address:'University Road, Rajkot', amenities:['AC','Parking','Catering'], description:'Modern banquet hall with state-of-the-art AV setup.'),
    // Ahmedabad
    VenueItem(id:'v6', city:'Ahmedabad', name:'Pride Hotel Banquet', type:'Banquet', capacity:'600 guests', price:'₹1,50,000/day', address:'CG Road, Ahmedabad', amenities:['AC','Valet','Catering','DJ'], description:'Luxury hotel banquet with impeccable service.'),
    VenueItem(id:'v7', city:'Ahmedabad', name:'Rajpath Banquet', type:'Banquet', capacity:'800 guests', price:'₹2,00,000/day', address:'Satellite, Ahmedabad', amenities:['AC','Valet','Catering','DJ','Decoration'], description:'Grand banquet hall for premium events and weddings.'),
    // Vadodara
    VenueItem(id:'v8', city:'Vadodara', name:'Garden Palace', type:'Farmhouse', capacity:'600 guests', price:'₹90,000/day', address:'Gotri, Vadodara', amenities:['Garden','Pool','Catering','DJ'], description:'Royal garden venue near Gotri with swimming pool.'),
  ];

  // ── SAVED / FAVORITES ────────────────────────────────────────────────────
  static final Set<String> savedItems = {};

  static bool isSaved(String id) => savedItems.contains(id);
  static void toggleSave(String id) {
    if (savedItems.contains(id)) {
      savedItems.remove(id);
    } else {
      savedItems.add(id);
    }
  }

  // ── REVIEWS ──────────────────────────────────────────────────────────────
  static final List<ReviewItem> reviews = [
    ReviewItem(id:'rv1', itemId:'h1', userName:'Deepak M.', rating:5, comment:'Great apartment! Very spacious and owner is very cooperative.', date:'Oct 2025'),
    ReviewItem(id:'rv2', itemId:'h1', userName:'Sneha R.', rating:4, comment:'Good location, slight noise from the road at night.', date:'Sep 2025'),
    ReviewItem(id:'rv3', itemId:'r1', userName:'Viral P.', rating:5, comment:'Best thali in Surat! Must visit. Unlimited food.', date:'Oct 2025'),
    ReviewItem(id:'rv4', itemId:'p1', userName:'Anjali K.', rating:4, comment:'Beautiful sunset views. Go in the evening.', date:'Aug 2025'),
  ];
}

// ── MODEL CLASSES ─────────────────────────────────────────────────────────────

class AppUser {
  String id, name, email, password, city, avatar, phone;
  bool isAdmin;
  List<String> savedItems;
  AppUser({
    required this.id, required this.name, required this.email,
    required this.password, required this.city, required this.isAdmin,
    required this.avatar, required this.phone, this.savedItems = const [],
  });
}

class NotifItem {
  String id, title, body, time, icon;
  bool isRead;
  NotifItem({required this.id, required this.title, required this.body, required this.time, required this.icon, required this.isRead});
}

class HouseItem {
  String id, city, name, location, price, tag, rating, bhk, area, contact, description;
  String imageUrl;
  List<String> amenities;
  bool isActive;
  HouseItem({required this.id, required this.city, required this.name, required this.location, required this.price, required this.tag, required this.rating, required this.bhk, required this.area, required this.contact, required this.description, this.imageUrl = '', this.amenities = const [], this.isActive = true});
}

class MarketItem {
  String id, city, name, category, price, condition, seller, contact, description;
  String imageUrl;
  bool isActive;
  MarketItem({required this.id, required this.city, required this.name, required this.category, required this.price, required this.condition, required this.seller, required this.contact, required this.description, this.imageUrl = '', this.isActive = true});
}

class EventItem {
  String id, city, name, date, venue, price, category, attendees, description;
  String imageUrl;
  bool isActive;
  EventItem({required this.id, required this.city, required this.name, required this.date, required this.venue, required this.price, required this.category, required this.attendees, required this.description, this.imageUrl = '', this.isActive = true});
}

class PlaceItem {
  String id, city, name, type, distance, rating, timing, description;
  String imageUrl;
  bool isActive;
  PlaceItem({required this.id, required this.city, required this.name, required this.type, required this.distance, required this.rating, required this.timing, required this.description, this.imageUrl = '', this.isActive = true});
}

class RestaurantItem {
  String id, city, name, cuisine, rating, time, priceRange, address, description;
  String imageUrl;
  bool isActive;
  RestaurantItem({required this.id, required this.city, required this.name, required this.cuisine, required this.rating, required this.time, required this.priceRange, required this.address, required this.description, this.imageUrl = '', this.isActive = true});
}

class VenueItem {
  String id, city, name, type, capacity, price, address, description;
  String imageUrl;
  List<String> amenities;
  bool isActive;
  VenueItem({required this.id, required this.city, required this.name, required this.type, required this.capacity, required this.price, required this.address, required this.description, this.imageUrl = '', this.amenities = const [], this.isActive = true});
}

class ReviewItem {
  String id, itemId, userName, comment, date;
  int rating;
  ReviewItem({required this.id, required this.itemId, required this.userName, required this.rating, required this.comment, required this.date});
}
