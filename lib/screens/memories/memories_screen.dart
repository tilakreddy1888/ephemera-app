import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/app_provider.dart';

class MemoriesScreen extends StatelessWidget {
  const MemoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<AppProvider>().themeMode == ThemeMode.dark;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(isDark)),
            SliverToBoxAdapter(child: _buildAIHighlights(isDark)),
            SliverToBoxAdapter(child: _buildOnThisDay(isDark)),
            SliverToBoxAdapter(child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Text('All Memories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
            )),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 4, mainAxisSpacing: 4, childAspectRatio: 0.75),
                delegate: SliverChildBuilderDelegate((context, index) => _buildMemoryTile(index, isDark), childCount: 18),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Memories', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
          Text('Your saved moments', style: TextStyle(fontSize: 13, color: isDark ? Colors.white38 : const Color(0xFF8A8AA0))),
        ]),
        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, shape: BoxShape.circle), child: Icon(Icons.search, size: 20, color: isDark ? Colors.white70 : const Color(0xFF4A4A6A))),
      ]).animate().fadeIn(duration: 400.ms),
    );
  }

  Widget _buildAIHighlights(bool isDark) {
    final highlights = [
      {'title': 'Best of This Week', 'icon': Icons.auto_awesome, 'gradient': AppColors.gradientPrimary, 'count': '12'},
      {'title': 'Top Friends', 'icon': Icons.people, 'gradient': AppColors.gradientWarm, 'count': '5'},
      {'title': 'Yearly Recap', 'icon': Icons.calendar_month, 'gradient': AppColors.gradientCool, 'count': '48'},
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
        child: Row(children: [
          const Icon(Icons.auto_awesome, color: AppColors.accent, size: 18),
          const SizedBox(width: 8),
          Text('AI Highlights', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
        ]),
      ),
      SizedBox(height: 130, child: ListView.builder(
        scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), itemCount: highlights.length,
        itemBuilder: (context, index) {
          final h = highlights[index];
          return Container(
            width: 200, margin: const EdgeInsets.only(right: 12), padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: h['gradient'] as LinearGradient),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Icon(h['icon'] as IconData, color: Colors.white, size: 28),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(h['title'] as String, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                Text('${h['count']} moments', style: TextStyle(color: Colors.white.withAlpha(180), fontSize: 12)),
              ]),
            ]),
          ).animate().fadeIn(delay: (200 + index * 100).ms).slideX(begin: 0.2);
        },
      )),
    ]);
  }

  Widget _buildOnThisDay(bool isDark) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0), padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(colors: [AppColors.warm.withAlpha(20), AppColors.primary.withAlpha(20)]),
        border: Border.all(color: AppColors.warm.withAlpha(30)),
      ),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.warm.withAlpha(30), shape: BoxShape.circle), child: const Icon(Icons.today, color: AppColors.warm, size: 24)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('On This Day', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
          Text('3 memories from last year', style: TextStyle(fontSize: 12, color: isDark ? Colors.white38 : const Color(0xFF8A8AA0))),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(gradient: AppColors.gradientWarm, borderRadius: BorderRadius.circular(16)),
          child: const Text('View', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ),
      ]),
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _buildMemoryTile(int index, bool isDark) {
    final colors = [
      [const Color(0xFF667eea), const Color(0xFF764ba2)],
      [const Color(0xFFf093fb), const Color(0xFFf5576c)],
      [const Color(0xFF4facfe), const Color(0xFF00f2fe)],
      [const Color(0xFF43e97b), const Color(0xFF38f9d7)],
      [const Color(0xFFfa709a), const Color(0xFFfee140)],
      [const Color(0xFF30cfd0), const Color(0xFF330867)],
    ];
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(colors: colors[index % colors.length], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Stack(children: [
        Center(child: Icon(index % 3 == 0 ? Icons.play_circle : Icons.image, size: 24, color: Colors.white.withAlpha(60))),
        if (index % 4 == 0) Positioned(top: 4, right: 4, child: Container(
          padding: const EdgeInsets.all(3), decoration: BoxDecoration(color: Colors.black.withAlpha(80), shape: BoxShape.circle),
          child: const Icon(Icons.favorite, size: 10, color: AppColors.warm),
        )),
      ]),
    ).animate().fadeIn(delay: (300 + index * 40).ms).scale(begin: const Offset(0.9, 0.9));
  }
}
