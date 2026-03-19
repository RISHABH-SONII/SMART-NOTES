import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_theme.dart';
import '../core/theme/theme_cubit.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Mock settings states
  bool _autoSync = true;
  bool _aiSummaries = true;
  bool _weeklySynthesis = true;
  bool _darkMode = true;

  void _simulateSync() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: AppTheme.accent, strokeWidth: 2)),
            SizedBox(width: 16),
            Text('Syncing to Cloud...', style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
          ],
        ),
        backgroundColor: AppTheme.surface2,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle_rounded, color: AppTheme.green, size: 20),
              SizedBox(width: 16),
              Text('Sync Complete!', style: TextStyle(fontFamily: 'Syne', fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
            ],
          ),
          backgroundColor: AppTheme.surface2,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          duration: const Duration(seconds: 2),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileCard(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 4, bottom: 8),
                    child: Text('STORAGE & SYNC', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      children: [
                        _buildSettingItem(
                          icon: Icons.sync_rounded, iconBg: AppTheme.accent,
                          title: 'Sync Now', subtitle: 'Push local data to cloud',
                          trailing: Icon(Icons.cloud_upload_rounded, color: AppTheme.accent, size: 20),
                          onTap: _simulateSync,
                        ),
                        _buildDivider(),
                        _buildSettingItem(
                          icon: Icons.cloud_sync_rounded, iconBg: AppTheme.teal,
                          title: 'Auto Sync', subtitle: 'Sync automatically in background',
                          trailing: _buildToggle(_autoSync),
                          onTap: () => setState(() => _autoSync = !_autoSync),
                        ),
                        _buildDivider(),
                        _buildSettingItem(
                          icon: Icons.save_alt_rounded, iconBg: AppTheme.amber,
                          title: 'Offline Storage', subtitle: 'SQLite · Cache active',
                          trailing: Container(
                            padding: EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.greenDim,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppTheme.green.withOpacity(0.2)),
                            ),
                            child: Text('Active', style: TextStyle(color: AppTheme.green, fontSize: 9, fontWeight: FontWeight.bold)),
                          ),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.only(left: 4, bottom: 8),
                    child: Text('AI FEATURES', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      children: [
                        _buildSettingItem(
                          icon: Icons.auto_awesome_rounded, iconBg: AppTheme.accent,
                          title: 'AI Summaries', subtitle: 'Auto-generate on save',
                          trailing: _buildToggle(_aiSummaries),
                          onTap: () => setState(() => _aiSummaries = !_aiSummaries),
                        ),
                        _buildDivider(),
                        _buildSettingItem(
                          icon: Icons.psychology_rounded, iconBg: AppTheme.teal,
                          title: 'Weekly Synthesis', subtitle: 'Every Monday',
                          trailing: _buildToggle(_weeklySynthesis),
                          onTap: () => setState(() => _weeklySynthesis = !_weeklySynthesis),
                        ),
                        _buildDivider(),
                        _buildSettingItem(
                          icon: Icons.memory_rounded, iconBg: AppTheme.coral,
                          title: 'AI Model', subtitle: 'Claude Haiku (fast)',
                          trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.text3, size: 18),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text('Model selection is locked in this tier.', style: TextStyle(color: Theme.of(context).colorScheme.onSurface)),
                              backgroundColor: AppTheme.surface2,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ));
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.only(left: 4, bottom: 8),
                    child: Text('APP', style: TextStyle(color: AppTheme.text3, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      children: [
                        _buildSettingItem(
                          icon: Icons.palette_outlined, iconBg: AppTheme.surface2, iconColor: AppTheme.text2,
                          title: 'Appearance', subtitle: isDark ? 'Dark mode' : 'Light mode',
                          trailing: _buildToggle(isDark),
                          onTap: () {
                            context.read<ThemeCubit>().toggleTheme();
                          },
                        ),
                        _buildDivider(),
                        _buildSettingItem(
                          icon: Icons.info_outline_rounded, iconBg: AppTheme.surface2, iconColor: AppTheme.text2,
                          title: 'Version', subtitle: 'Smart Notes v1.0.0',
                          trailing: Text('Build 42', style: TextStyle(color: AppTheme.text3, fontSize: 11)),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.purpleDim, width: 2),
        gradient: LinearGradient(
          colors: [AppTheme.accent.withOpacity(0.1), AppTheme.teal.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              gradient: AppTheme.splashLogoGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text('A', style: TextStyle(fontFamily: 'Syne', fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Alex Johnson', style: TextStyle(fontFamily: 'Syne', fontSize: 14, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onSurface)),
                Text('alex@example.com', style: TextStyle(fontSize: 11, color: AppTheme.text3)),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.purpleDim,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.accent.withOpacity(0.25)),
            ),
            child: Text('Pro', style: TextStyle(color: AppTheme.accent, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required Color iconBg,
    Color iconColor = Colors.white,
    required String title,
    required String subtitle,
    required Widget trailing,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Icon(icon, color: iconColor, size: 16),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.onSurface)),
                  Text(subtitle, style: TextStyle(fontSize: 10, color: AppTheme.text3)),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, color: AppTheme.border, indent: 58);
  }

  Widget _buildToggle(bool isOn) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 40, height: 22,
      decoration: BoxDecoration(
        color: isOn ? AppTheme.accent : AppTheme.surface2,
        borderRadius: BorderRadius.circular(11),
      ),
      alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
      padding: EdgeInsets.all(3),
      child: Container(
        width: 16, height: 16,
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      ),
    );
  }
}
