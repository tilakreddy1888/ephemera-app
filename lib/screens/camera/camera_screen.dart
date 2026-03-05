import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../providers/app_provider.dart';

class CameraScreen extends StatefulWidget {
  final Widget Function()? onSwipeIndicator;
  const CameraScreen({super.key, this.onSwipeIndicator});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _recordController;
  bool _showFilters = false;

  final List<Map<String, dynamic>> _filters = [
    {'name': 'None', 'color': Colors.transparent, 'icon': Icons.filter_none},
    {'name': 'Vivid', 'color': Colors.orange, 'icon': Icons.auto_fix_high},
    {'name': 'Cool', 'color': Colors.cyan, 'icon': Icons.ac_unit},
    {'name': 'Warm', 'color': Colors.deepOrange, 'icon': Icons.wb_sunny},
    {'name': 'B&W', 'color': Colors.grey, 'icon': Icons.monochrome_photos},
    {'name': 'Neon', 'color': Colors.purple, 'icon': Icons.flash_on},
    {'name': 'Dreamy', 'color': Colors.pink, 'icon': Icons.cloud},
    {'name': 'Retro', 'color': Colors.brown, 'icon': Icons.camera_roll},
  ];

  final List<Map<String, dynamic>> _arFilters = [
    {'name': 'Dog', 'emoji': '🐶'},
    {'name': 'Cat', 'emoji': '🐱'},
    {'name': 'Crown', 'emoji': '👑'},
    {'name': 'Hearts', 'emoji': '💕'},
    {'name': 'Fire', 'emoji': '🔥'},
    {'name': 'Stars', 'emoji': '✨'},
    {'name': 'Rainbow', 'emoji': '🌈'},
    {'name': 'Alien', 'emoji': '👽'},
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _recordController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _recordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final isDark = provider.themeMode == ThemeMode.dark;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Camera Preview Background (simulated)
          _buildCameraPreview(provider),

          // Top Controls
          _buildTopControls(provider, isDark),

          // AI Camera Features
          _buildAIFeatures(),

          // Center Face Detection Frame
          if (provider.selectedFilterIndex == 0) _buildFaceDetection(),

          // Bottom Controls
          _buildBottomControls(provider),

          // Filter Carousel
          if (_showFilters) _buildFilterCarousel(provider),

          // AR Filters
          _buildARFilters(),

          // Navigation Indicators
          _buildNavIndicators(),

          // Swipe indicators from parent
          if (widget.onSwipeIndicator != null) widget.onSwipeIndicator!(),
        ],
      ),
    );
  }

  Widget _buildCameraPreview(AppProvider provider) {
    final filterIndex = provider.selectedFilterIndex;
    Color? overlayColor;
    if (filterIndex > 0 && filterIndex < _filters.length) {
      overlayColor = (_filters[filterIndex]['color'] as Color).withAlpha(50);
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF1a1a2e),
            provider.isFrontCamera
                ? const Color(0xFF16213e)
                : const Color(0xFF0f3460),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Simulated camera view with animated gradient
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(
                      0.0 + sin(_pulseController.value * 3.14) * 0.1,
                      -0.2 + cos(_pulseController.value * 3.14) * 0.1,
                    ),
                    radius: 1.2,
                    colors: [
                      const Color(0xFF2d1b69).withAlpha(100),
                      Colors.transparent,
                    ],
                  ),
                ),
              );
            },
          ),
          // Camera icon in center
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withAlpha(15),
                    border: Border.all(color: Colors.white.withAlpha(25)),
                  ),
                  child: Icon(
                    provider.isFrontCamera
                        ? Icons.face_retouching_natural
                        : Icons.landscape,
                    size: 48,
                    color: Colors.white.withAlpha(60),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  provider.isFrontCamera ? 'Front Camera' : 'Rear Camera',
                  style: TextStyle(
                    color: Colors.white.withAlpha(80),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 800.ms),
          ),
          // Filter overlay
          if (overlayColor != null)
            Container(color: overlayColor),
        ],
      ),
    );
  }

  Widget _buildTopControls(AppProvider provider, bool isDark) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 12,
      left: 16,
      right: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Flash
          _buildControlButton(
            icon: provider.isFlashOn ? Icons.flash_on : Icons.flash_off,
            onTap: provider.toggleFlash,
            isActive: provider.isFlashOn,
          ),
          // App Logo
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha(40),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withAlpha(20)),
            ),
            child: const Text(
              'ephemera',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
              ),
            ),
          ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2),
          // Settings
          _buildControlButton(
            icon: Icons.settings_outlined,
            onTap: () {},
          ),
        ],
      ).animate().fadeIn(delay: 200.ms),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary.withAlpha(40)
              : Colors.black.withAlpha(40),
          shape: BoxShape.circle,
          border: Border.all(
            color: isActive
                ? AppColors.primary.withAlpha(80)
                : Colors.white.withAlpha(20),
          ),
        ),
        child: Icon(
          icon,
          color: isActive ? AppColors.primary : Colors.white,
          size: 22,
        ),
      ),
    );
  }

  Widget _buildAIFeatures() {
    return Positioned(
      right: 16,
      top: MediaQuery.of(context).padding.top + 80,
      child: Column(
        children: [
          _buildSideButton(Icons.auto_awesome, 'AI', AppColors.accent),
          const SizedBox(height: 12),
          _buildSideButton(Icons.face_retouching_natural, 'Beauty', AppColors.warmLight),
          const SizedBox(height: 12),
          _buildSideButton(Icons.blur_on, 'Blur', AppColors.primaryLight),
          const SizedBox(height: 12),
          _buildSideButton(Icons.timer, 'Timer', Colors.white70),
          const SizedBox(height: 12),
          _buildSideButton(Icons.music_note, 'Music', Colors.white70),
        ],
      ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.3),
    );
  }

  Widget _buildSideButton(IconData icon, String label, Color color) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha(50),
              shape: BoxShape.circle,
              border: Border.all(color: color.withAlpha(60)),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaceDetection() {
    return Center(
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          return Container(
            width: 180 + _pulseController.value * 4,
            height: 220 + _pulseController.value * 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.accent.withAlpha(
                  (60 + _pulseController.value * 30).toInt(),
                ),
                width: 2,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: -8,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withAlpha(40),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'AI Detection',
                        style: TextStyle(color: AppColors.accentLight, fontSize: 10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomControls(AppProvider provider) {
    return Positioned(
      bottom: 100,
      left: 0,
      right: 0,
      child: Column(
        children: [
          // Filter toggle
          GestureDetector(
            onTap: () => setState(() => _showFilters = !_showFilters),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: _showFilters
                    ? AppColors.primary.withAlpha(40)
                    : Colors.black.withAlpha(40),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _showFilters
                      ? AppColors.primary.withAlpha(80)
                      : Colors.white.withAlpha(20),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.filter_vintage,
                    color: _showFilters ? AppColors.primary : Colors.white70,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _showFilters
                        ? _filters[provider.selectedFilterIndex]['name']
                        : 'Filters',
                    style: TextStyle(
                      color: _showFilters ? AppColors.primary : Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Capture Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Gallery
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white38, width: 2),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                    ),
                  ),
                  child: const Icon(Icons.photo_library, color: Colors.white, size: 20),
                ),
              ),
              // Capture Button
              GestureDetector(
                onTap: () {
                  // Capture photo
                  HapticFeedback.heavyImpact();
                },
                onLongPress: () {
                  provider.toggleRecording();
                  _recordController.forward();
                  HapticFeedback.heavyImpact();
                },
                onLongPressEnd: (_) {
                  if (provider.isRecording) {
                    provider.toggleRecording();
                    _recordController.reset();
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: provider.isRecording ? 84 : 72,
                  height: provider.isRecording ? 84 : 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: provider.isRecording
                          ? AppColors.warm
                          : Colors.white,
                      width: provider.isRecording ? 5 : 4,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: provider.isRecording
                            ? AppColors.warm
                            : Colors.white,
                      ),
                      child: provider.isRecording
                          ? const Icon(Icons.stop, color: Colors.white, size: 28)
                          : null,
                    ),
                  ),
                ),
              ),
              // Flip Camera
              GestureDetector(
                onTap: provider.toggleCamera,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.black.withAlpha(50),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withAlpha(30)),
                  ),
                  child: const Icon(Icons.cameraswitch_outlined, color: Colors.white, size: 22),
                ),
              ),
            ],
          ),
        ],
      ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
    );
  }

  Widget _buildFilterCarousel(AppProvider provider) {
    return Positioned(
      bottom: 200,
      left: 0,
      right: 0,
      child: SizedBox(
        height: 80,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _filters.length,
          itemBuilder: (context, index) {
            final isSelected = provider.selectedFilterIndex == index;
            final filter = _filters[index];
            return GestureDetector(
              onTap: () => provider.setFilter(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 60,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withAlpha(30)
                      : Colors.black.withAlpha(40),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : Colors.white.withAlpha(15),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      filter['icon'] as IconData,
                      color: isSelected ? AppColors.primary : Colors.white60,
                      size: 24,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      filter['name'] as String,
                      style: TextStyle(
                        color: isSelected ? AppColors.primary : Colors.white60,
                        fontSize: 10,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ).animate().fadeIn(duration: 200.ms).slideY(begin: 0.3),
    );
  }

  Widget _buildARFilters() {
    return Positioned(
      left: 16,
      top: MediaQuery.of(context).size.height * 0.35,
      child: Column(
        children: _arFilters.map((filter) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.black.withAlpha(50),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withAlpha(20)),
                ),
                child: Center(
                  child: Text(
                    filter['emoji'] as String,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ).animate().fadeIn(delay: 500.ms).slideX(begin: -0.3),
    );
  }

  Widget _buildNavIndicators() {
    return Positioned(
      top: MediaQuery.of(context).size.height * 0.5 - 20,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left indicator (Chat)
          Container(
            margin: const EdgeInsets.only(left: 4),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha(30),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.chevron_left, color: Colors.white38, size: 20),
          ),
          // Right indicator (Stories)
          Container(
            margin: const EdgeInsets.only(right: 4),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha(30),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.chevron_right, color: Colors.white38, size: 20),
          ),
        ],
      ),
    );
  }
}

