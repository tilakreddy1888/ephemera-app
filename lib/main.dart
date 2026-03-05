import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'theme/app_theme.dart';
import 'providers/app_provider.dart';
import 'screens/camera/camera_screen.dart';
import 'screens/chat/chat_list_screen.dart';
import 'screens/stories/stories_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/memories/memories_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: const EphemeraApp(),
    ),
  );
}

class EphemeraApp extends StatelessWidget {
  const EphemeraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        return MaterialApp(
          title: 'Ephemera',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: provider.themeMode,
          home: const MainNavShell(),
        );
      },
    );
  }
}

class MainNavShell extends StatefulWidget {
  const MainNavShell({super.key});

  @override
  State<MainNavShell> createState() => _MainNavShellState();
}

class _MainNavShellState extends State<MainNavShell> {
  final PageController _horizontalController = PageController(initialPage: 1);
  final PageController _verticalController = PageController(initialPage: 1);
  int _currentHPage = 1;
  int _currentVPage = 1;

  @override
  void dispose() {
    _horizontalController.dispose();
    _verticalController.dispose();
    super.dispose();
  }

  void _onHorizontalPageChanged(int page) {
    setState(() => _currentHPage = page);
    HapticFeedback.lightImpact();
  }

  void _onVerticalPageChanged(int page) {
    setState(() => _currentVPage = page);
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: _verticalController,
      scrollDirection: Axis.vertical,
      onPageChanged: _onVerticalPageChanged,
      physics: _currentHPage != 1
          ? const NeverScrollableScrollPhysics()
          : const BouncingScrollPhysics(),
      children: [
        // Swipe Up → Profile
        const ProfileScreen(),
        // Middle row — horizontal swipe
        PageView(
          controller: _horizontalController,
          onPageChanged: _onHorizontalPageChanged,
          physics: _currentVPage != 1
              ? const NeverScrollableScrollPhysics()
              : const BouncingScrollPhysics(),
          children: [
            // Swipe Right (page 0) → Chats
            const ChatListScreen(),
            // Center (page 1) → Camera
            CameraScreen(
              onSwipeIndicator: _buildSwipeIndicators,
            ),
            // Swipe Left (page 2) → Stories
            const StoriesScreen(),
          ],
        ),
        // Swipe Down → Memories
        const MemoriesScreen(),
      ],
    );
  }

  Widget _buildSwipeIndicators() {
    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildDot(0, 'Chat'),
          const SizedBox(width: 8),
          _buildDot(1, ''),
          const SizedBox(width: 8),
          _buildDot(2, 'Stories'),
        ],
      ).animate().fadeIn(duration: 600.ms),
    );
  }

  Widget _buildDot(int index, String label) {
    final isActive = _currentHPage == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.white38,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
