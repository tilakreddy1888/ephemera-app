import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/app_provider.dart';
import '../../models/user_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final isDark = provider.themeMode == ThemeMode.dark;
    final user = UserModel.currentUser;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(children: [
            const SizedBox(height: 16),
            _buildHeader(isDark, provider),
            const SizedBox(height: 24),
            _buildProfileCard(isDark, user),
            const SizedBox(height: 20),
            _buildStats(isDark, user),
            const SizedBox(height: 20),
            _buildAIAvatar(isDark),
            const SizedBox(height: 16),
            _buildCreatorSection(isDark),
            const SizedBox(height: 16),
            _buildPrivacySection(isDark, provider),
            const SizedBox(height: 16),
            _buildSettingsSection(isDark),
            const SizedBox(height: 100),
          ]),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark, AppProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Profile', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
        Row(children: [
          GestureDetector(
            onTap: provider.toggleTheme,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, shape: BoxShape.circle),
              child: Icon(isDark ? Icons.light_mode : Icons.dark_mode, size: 20, color: isDark ? Colors.white70 : const Color(0xFF4A4A6A)),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, shape: BoxShape.circle),
            child: Icon(Icons.qr_code, size: 20, color: isDark ? Colors.white70 : const Color(0xFF4A4A6A)),
          ),
        ]),
      ],
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildProfileCard(bool isDark, UserModel user) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.gradientPrimary,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.primary.withAlpha(60), blurRadius: 24, offset: const Offset(0, 12))],
      ),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withAlpha(60), width: 3)),
          child: CircleAvatar(radius: 44, backgroundImage: NetworkImage(user.avatarUrl)),
        ),
        const SizedBox(height: 16),
        Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text('@${user.username}', style: TextStyle(color: Colors.white.withAlpha(180), fontSize: 14)),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: Colors.white.withAlpha(25), borderRadius: BorderRadius.circular(20)),
            child: const Row(children: [Icon(Icons.edit, color: Colors.white, size: 16), SizedBox(width: 6), Text('Edit Profile', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600))]),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: Colors.white.withAlpha(25), borderRadius: BorderRadius.circular(20)),
            child: const Row(children: [Icon(Icons.share, color: Colors.white, size: 16), SizedBox(width: 6), Text('Share', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600))]),
          ),
        ]),
      ]),
    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1);
  }

  Widget _buildStats(bool isDark, UserModel user) {
    return Row(children: [
      _stat('Score', '${user.score}', Icons.star, AppColors.warm, isDark),
      const SizedBox(width: 12),
      _stat('Friends', '${user.friendsCount}', Icons.people, AppColors.accent, isDark),
      const SizedBox(width: 12),
      _stat('Stories', '${user.storiesCount}', Icons.auto_stories, AppColors.primary, isDark),
    ]).animate().fadeIn(delay: 200.ms);
  }

  Widget _stat(String label, String value, IconData icon, Color color, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, borderRadius: BorderRadius.circular(16), border: Border.all(color: color.withAlpha(30))),
        child: Column(children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(color: isDark ? Colors.white : const Color(0xFF1A1A2E), fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(color: isDark ? Colors.white38 : const Color(0xFF8A8AA0), fontSize: 11)),
        ]),
      ),
    );
  }

  Widget _buildAIAvatar(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(colors: [AppColors.accent.withAlpha(30), AppColors.primary.withAlpha(30)]),
        border: Border.all(color: AppColors.accent.withAlpha(40)),
      ),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: AppColors.accent.withAlpha(30), shape: BoxShape.circle), child: const Icon(Icons.smart_toy, color: AppColors.accent, size: 28)),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('AI Avatar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
          const SizedBox(height: 4),
          Text('Auto-reply when you\'re away', style: TextStyle(fontSize: 12, color: isDark ? Colors.white38 : const Color(0xFF8A8AA0))),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(gradient: AppColors.gradientCool, borderRadius: BorderRadius.circular(20)),
          child: const Text('Set Up', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ),
      ]),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildCreatorSection(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: LinearGradient(colors: [AppColors.warm.withAlpha(20), AppColors.warmLight.withAlpha(20)]), border: Border.all(color: AppColors.warm.withAlpha(30))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.monetization_on, color: AppColors.warm, size: 22), const SizedBox(width: 8),
          Text('Creator Studio', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
          const Spacer(),
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.warm.withAlpha(30), borderRadius: BorderRadius.circular(8)), child: const Text('NEW', style: TextStyle(color: AppColors.warm, fontSize: 10, fontWeight: FontWeight.w700))),
        ]),
        const SizedBox(height: 12),
        _creatorItem('Premium Stories', 'Sell exclusive content', Icons.star, isDark),
        _creatorItem('Subscriptions', 'Monthly fan access', Icons.card_membership, isDark),
        _creatorItem('Private Groups', 'Paid communities', Icons.lock, isDark),
      ]),
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _creatorItem(String title, String sub, IconData icon, bool isDark) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: Row(children: [
      Icon(icon, size: 18, color: AppColors.warmLight), const SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
        Text(sub, style: TextStyle(fontSize: 11, color: isDark ? Colors.white38 : const Color(0xFF8A8AA0))),
      ]),
      const Spacer(), Icon(Icons.chevron_right, color: isDark ? Colors.white24 : const Color(0xFFBBBBCC), size: 20),
    ]));
  }

  Widget _buildPrivacySection(bool isDark, AppProvider provider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Privacy & Security', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
        const SizedBox(height: 16),
        _toggle('Ghost Mode', 'Hide your location', Icons.visibility_off, provider.isGhostMode, isDark, provider.toggleGhostMode),
        _settingItem('Screenshot Blocking', 'Block screenshots', Icons.no_photography, isDark),
        _settingItem('Hidden Chats', 'PIN-protected chats', Icons.lock_outline, isDark),
        _settingItem('Encryption', 'E2E encrypted messages', Icons.enhanced_encryption, isDark),
      ]),
    ).animate().fadeIn(delay: 500.ms);
  }

  Widget _toggle(String title, String sub, IconData icon, bool value, bool isDark, VoidCallback onTap) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(children: [
      Icon(icon, size: 20, color: isDark ? Colors.white54 : const Color(0xFF4A4A6A)), const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
        Text(sub, style: TextStyle(fontSize: 11, color: isDark ? Colors.white30 : const Color(0xFF8A8AA0))),
      ])),
      GestureDetector(onTap: onTap, child: AnimatedContainer(
        duration: const Duration(milliseconds: 200), width: 48, height: 28,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), gradient: value ? AppColors.gradientPrimary : null, color: value ? null : (isDark ? AppColors.darkBorder : const Color(0xFFD0D0E0))),
        child: AnimatedAlign(duration: const Duration(milliseconds: 200), alignment: value ? Alignment.centerRight : Alignment.centerLeft, child: Container(width: 22, height: 22, margin: const EdgeInsets.symmetric(horizontal: 3), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle))),
      )),
    ]));
  }

  Widget _settingItem(String title, String sub, IconData icon, bool isDark) {
    return Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(children: [
      Icon(icon, size: 20, color: isDark ? Colors.white54 : const Color(0xFF4A4A6A)), const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
        Text(sub, style: TextStyle(fontSize: 11, color: isDark ? Colors.white30 : const Color(0xFF8A8AA0))),
      ])),
      Icon(Icons.chevron_right, color: isDark ? Colors.white24 : const Color(0xFFBBBBCC), size: 20),
    ]));
  }

  Widget _buildSettingsSection(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Settings', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
        const SizedBox(height: 12),
        _settingItem('Notifications', 'Manage alerts', Icons.notifications_outlined, isDark),
        _settingItem('Storage', 'Downloaded content', Icons.storage, isDark),
        _settingItem('Data', 'Control data usage', Icons.data_usage, isDark),
        _settingItem('Help', 'Get help & support', Icons.help_outline, isDark),
        const SizedBox(height: 12),
        Center(child: TextButton(onPressed: () {}, child: const Text('Log Out', style: TextStyle(color: AppColors.warm, fontWeight: FontWeight.w600)))),
      ]),
    ).animate().fadeIn(delay: 600.ms);
  }
}
