import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  int _currentPage = 1; // 0=Chats, 1=Camera, 2=Stories
  bool _isRecording = false;
  bool _isFrontCamera = true;
  bool _isFlashOn = false;
  int _selectedFilterIndex = 0;
  bool _isGhostMode = false;

  ThemeMode get themeMode => _themeMode;
  int get currentPage => _currentPage;
  bool get isRecording => _isRecording;
  bool get isFrontCamera => _isFrontCamera;
  bool get isFlashOn => _isFlashOn;
  int get selectedFilterIndex => _selectedFilterIndex;
  bool get isGhostMode => _isGhostMode;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void toggleRecording() {
    _isRecording = !_isRecording;
    notifyListeners();
  }

  void toggleCamera() {
    _isFrontCamera = !_isFrontCamera;
    notifyListeners();
  }

  void toggleFlash() {
    _isFlashOn = !_isFlashOn;
    notifyListeners();
  }

  void setFilter(int index) {
    _selectedFilterIndex = index;
    notifyListeners();
  }

  void toggleGhostMode() {
    _isGhostMode = !_isGhostMode;
    notifyListeners();
  }
}
