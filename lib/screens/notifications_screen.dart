import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import '../utils/app_data.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    final notifs = AppData.notifications;
    final iconMap = {
      'event': (CupertinoIcons.calendar_today, AppTheme.accentPink),
      'house': (CupertinoIcons.house_fill, AppTheme.primaryBlue),
      'market': (CupertinoIcons.bag_fill, AppTheme.accentGreen),
    };

    return CupertinoPageScaffold(
      backgroundColor: AppTheme.backgroundPrimary,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: Colors.white.withValues(alpha: 0.95),
        middle: Text('Notifications', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () { setState(() { for (var n in AppData.notifications) { n.isRead = true; } }); },
          child: Text('Mark All Read', style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.primaryBlue)),
        ),
      ),
      child: SafeArea(
        child: notifs.isEmpty
          ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(CupertinoIcons.bell_slash, size: 60, color: AppTheme.textTertiary),
              const SizedBox(height: 16),
              Text('No notifications', style: GoogleFonts.poppins(fontSize: 16, color: AppTheme.textSecondary)),
            ]))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notifs.length,
              itemBuilder: (_, i) {
                final n = notifs[i];
                final iconData = iconMap[n.icon] ?? (CupertinoIcons.bell_fill, AppTheme.primaryBlue);
                return GestureDetector(
                  onTap: () { setState(() => n.isRead = true); },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: n.isRead ? Colors.white : AppTheme.primaryBlue.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(14),
                      border: n.isRead ? null : Border.all(color: AppTheme.primaryBlue.withValues(alpha: 0.2)),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
                    ),
                    child: Row(children: [
                      if (!n.isRead)
                        Container(
                          width: 4, height: 70,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue,
                            borderRadius: const BorderRadius.only(topLeft: Radius.circular(14), bottomLeft: Radius.circular(14)),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: iconData.$2.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                          child: Icon(iconData.$1, color: iconData.$2, size: 22),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(n.title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                            const SizedBox(height: 3),
                            Text(n.body, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.textSecondary, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                          ]),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 14),
                        child: Text(n.time, style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.textTertiary)),
                      ),
                    ]),
                  ),
                );
              },
            ),
      ),
    );
  }
}
