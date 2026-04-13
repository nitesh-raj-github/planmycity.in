import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/app_data.dart';
import 'auth_screen.dart';
import 'admin_screen.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback? onLogout;
  const ProfileScreen({super.key, this.onLogout});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final user = AppData.currentUser;

    if (user == null) {
      return _buildGuestView(context);
    }

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        border: Border(bottom: BorderSide(color: AppTheme.separator.withValues(alpha: 0.3), width: 0.5)),
        middle: Text('Profile', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
        trailing: user.isAdmin
            ? CupertinoButton(
                padding: EdgeInsets.zero,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.accentRed.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('Admin', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.accentRed)),
                ),
                onPressed: () {
                  Navigator.push(context, CupertinoPageRoute(builder: (_) => const AdminScreen()));
                },
              )
            : CupertinoButton(
                padding: EdgeInsets.zero,
                child: const Icon(CupertinoIcons.settings, color: AppTheme.primaryBlue),
                onPressed: () {},
              ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF007AFF), Color(0xFF0040DD)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(45),
                          ),
                          child: Center(
                            child: Text(
                              user.avatar,
                              style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: user.isAdmin ? AppTheme.accentRed : AppTheme.accentGreen,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Icon(
                              user.isAdmin ? CupertinoIcons.shield_fill : CupertinoIcons.checkmark,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(user.name,
                        style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                    const SizedBox(height: 4),
                    Text(user.email, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textSecondary)),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(CupertinoIcons.location_fill, size: 13, color: AppTheme.primaryBlue),
                        const SizedBox(width: 4),
                        Text(user.city,
                            style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.primaryBlue, fontWeight: FontWeight.w500)),
                      ],
                    ),
                    if (user.isAdmin) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [Color(0xFFFF3B30), Color(0xFFAF0022)]),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(CupertinoIcons.shield_fill, size: 14, color: Colors.white),
                            const SizedBox(width: 6),
                            Text('Administrator',
                                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStat(AppData.houseListings.where((h) => h.city == user.city).length.toString(), 'Listings'),
                        Container(width: 1, height: 40, color: AppTheme.separator),
                        _buildStat(AppData.events.where((e) => e.city == user.city).length.toString(), 'Events'),
                        Container(width: 1, height: 40, color: AppTheme.separator),
                        _buildStat(user.isAdmin ? 'Admin' : '4.8★', user.isAdmin ? 'Role' : 'Rating'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Admin Panel shortcut
              if (user.isAdmin)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GestureDetector(
                    onTap: () => Navigator.push(context, CupertinoPageRoute(builder: (_) => const AdminScreen())),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFFFF3B30), Color(0xFFAF0022)]),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(CupertinoIcons.shield_fill, color: Colors.white, size: 22),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Admin Panel', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                              Text('Manage all listings & content', style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70)),
                            ],
                          ),
                          const Spacer(),
                          const Icon(CupertinoIcons.chevron_right, color: Colors.white, size: 18),
                        ],
                      ),
                    ),
                  ),
                ),
              if (user.isAdmin) const SizedBox(height: 16),

              // Activity
              _buildSection('My Activity', [
                _buildMenuItem(CupertinoIcons.house_fill, 'My Listings', AppTheme.primaryBlue, '${AppData.houseListings.where((h) => h.city == user.city).length} active'),
                _buildMenuItem(CupertinoIcons.bag_fill, 'My Products', AppTheme.accentGreen, '${AppData.marketItems.where((m) => m.city == user.city).length} items'),
                _buildMenuItem(CupertinoIcons.heart_fill, 'Saved Items', AppTheme.accentRed, '0 saved'),
                _buildMenuItem(CupertinoIcons.calendar_today, 'My Events', AppTheme.accentPink, '${AppData.events.where((e) => e.city == user.city).length} upcoming'),
              ]),
              const SizedBox(height: 16),

              // Services
              _buildSection('Services', [
                _buildMenuItem(CupertinoIcons.plus_circle_fill, 'Post a Listing', AppTheme.accentGreen, null),
                _buildMenuItem(CupertinoIcons.tag_fill, 'Sell a Product', AppTheme.accentOrange, null),
                _buildMenuItem(CupertinoIcons.calendar_badge_plus, 'Create Event', AppTheme.accentPurple, null),
                _buildMenuItem(CupertinoIcons.building_2_fill, 'List a Venue', AppTheme.accentTeal, null),
              ]),
              const SizedBox(height: 16),

              // Account
              _buildSection('Account', [
                _buildMenuItem(CupertinoIcons.person_fill, 'Edit Profile', AppTheme.primaryBlue, null),
                _buildMenuItem(CupertinoIcons.bell_fill, 'Notifications', AppTheme.accentOrange, 'On'),
                _buildMenuItem(CupertinoIcons.lock_fill, 'Privacy', AppTheme.textSecondary, null),
                _buildMenuItem(CupertinoIcons.question_circle_fill, 'Help & Support', AppTheme.accentTeal, null),
              ]),
              const SizedBox(height: 16),

              // Sign out
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: CupertinoButton(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    onPressed: () => _confirmSignOut(context),
                    child: Text('Sign Out', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w500, color: AppTheme.accentRed)),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text('PlanMyCity v2.0.0', style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textTertiary)),
              Text('Made with ♥ for Gujarat Cities', style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textTertiary)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Guest View (not logged in)
  Widget _buildGuestView(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Profile', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppTheme.backgroundTertiary,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Icon(CupertinoIcons.person_fill, size: 50, color: AppTheme.textTertiary),
              ),
              const SizedBox(height: 24),
              Text('Not Signed In',
                  style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
              const SizedBox(height: 8),
              Text('Sign in to access your profile, listings, and more.',
                  style: GoogleFonts.poppins(fontSize: 15, color: AppTheme.textSecondary),
                  textAlign: TextAlign.center),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (_) => const AuthScreen(),
                        fullscreenDialog: true,
                      ),
                    ).then((_) => setState(() {}));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryBlue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text('Sign In / Sign Up', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmSignOut(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              AppData.logout();
              Navigator.pop(context);
              widget.onLogout?.call();
              setState(() {});
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        Text(label, style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.textSecondary)),
      ],
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(title.toUpperCase(),
                style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.textSecondary, letterSpacing: 0.5)),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
            ),
            child: Column(
              children: List.generate(items.length, (i) {
                return Column(
                  children: [
                    items[i],
                    if (i < items.length - 1)
                      Divider(height: 0.5, indent: 56, color: AppTheme.separator.withValues(alpha: 0.5)),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, Color color, String? trailing) {
    return CupertinoListTile(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      leading: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 18),
      ),
      title: Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w400, color: AppTheme.textPrimary)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null)
            Text(trailing, style: GoogleFonts.poppins(fontSize: 14, color: AppTheme.textTertiary)),
          const SizedBox(width: 6),
          const Icon(CupertinoIcons.chevron_right, size: 14, color: AppTheme.textTertiary),
        ],
      ),
    );
  }
}
