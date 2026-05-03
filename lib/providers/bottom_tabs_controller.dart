import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:kisan_lite/screens/call_history_screen.dart';
import 'package:kisan_lite/screens/home_screen.dart';
import 'package:kisan_lite/screens/shortlisted_screen.dart';

import '../screens/webinar/webinar_list_screen.dart';

class BottomTabsController extends ChangeNotifier {
  int currentIndex = 0;

  bool showBottonTabbar = true;

  bool _isDrawerOpen = false;

  bool get isDrawerOpen => _isDrawerOpen;

  List<BottomTab> tabs = [];

  /// For mantaining the history of tabs visited
  final List<KTab> _tabHistoryStack = [KTab.home];

  bool get isInitialized => tabs.isNotEmpty;

  bool skipNextBackCheck = false;

  void forceRebuild() {
    notifyListeners();
  }

  void initScreens({bool showWebinar = true}) {
    // if (_tabseq.isNotEmpty) return;

    _tabseq.clear();
    _tabseq.addAll([
      KTab.home,
      if (showWebinar) KTab.webinar,
      KTab.shortlisted,
    ]);
    _updateTabs();
  }

  void _updateTabs() {
    tabs = _tabseq.map((tab) => BottomTab.fromEnum(tab)).toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }

  final List<KTab> _tabseq = [];

  void changePage(KTab tab) {

    if (!_tabseq.contains(tab)) return;
    if (currentIndex == _tabseq.indexOf(tab)) return;

    // Remove tab from history stack if it is already present, no duplicates
    _tabHistoryStack.remove(tab);

    // Add the new tab visited to the history stack
    _tabHistoryStack.add(tab);

    currentIndex = _tabseq.indexOf(tab);
    skipNextBackCheck = true;
    _updateTabs();
  }

  /// Handle system back press using tab history
  bool handleBackPress(BuildContext context) {
    if (_tabHistoryStack.length > 1) {
      _tabHistoryStack.removeLast(); // takes back to the previous tab
      final previousTab = _tabHistoryStack.last;
      changePage(previousTab);

      return false; // Prevent app exit
    }
    return true; // App exit when only Home is in history
  }

  void navigateToTab(KTab tab) {
    if (!_tabseq.contains(tab)) return;
    changePage(tab);
  }

  void drawerChanged(bool isOpened) {
    if (_isDrawerOpen == isOpened) return;

    _isDrawerOpen = isOpened;
    showBottonTabbar = !isOpened;
    notifyListeners();
  }
}

class BottomTab extends Equatable {
  final Widget icon;
  final String name;
  final KTab tabEnum;
  final Widget Function({
    Function(KTab)? onNavigateToTab,
    Function(bool)? onDrawerStateChanged,
  }) screenBuilder;

  const BottomTab({
    required this.icon,
    required this.name,
    required this.tabEnum,
    required this.screenBuilder,
  });

  factory BottomTab.fromEnum(KTab tab) {
    switch (tab) {
      case KTab.home:
        return BottomTab(
          icon: Icon(Icons.home_rounded),
          name: 'home',
          tabEnum: KTab.home,
          screenBuilder: ({onNavigateToTab, onDrawerStateChanged}) =>
              HomeScreen(
            onNavigateToTab: onNavigateToTab!,
            onDrawerStateChanged: onDrawerStateChanged!,
          ),
        );
      case KTab.webinar:
        return BottomTab(
          icon: Icon(Icons.videocam_rounded),
          name: 'webinar',
          tabEnum: KTab.webinar,
          screenBuilder: ({onNavigateToTab, onDrawerStateChanged}) =>
              const WebinarListScreen(),
        );
      case KTab.shortlisted:
        return BottomTab(
          icon: Icon(Icons.favorite),
          name: 'shortlisted',
          tabEnum: KTab.shortlisted,
          screenBuilder: ({onNavigateToTab, onDrawerStateChanged}) =>
              const ShortlistedScreen(),
        );
      case KTab.history:
        return BottomTab(
          icon: Icon(Icons.phone_callback_rounded),
          name: 'history',
          tabEnum: KTab.history,
          screenBuilder: ({onNavigateToTab, onDrawerStateChanged}) =>
              const CallHistoryScreen(),
        );
    }
  }

  @override
  List<Object?> get props => [
        icon,
        name,
        tabEnum,
        screenBuilder,
      ];
}

enum KTab {
  home,
  webinar,
  shortlisted,
  history,
}
