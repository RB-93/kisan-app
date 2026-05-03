import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/firebase/master_control_model.dart';
import 'package:kisan_lite/providers/login_info.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../helpers/logger.dart';
import '../helpers/prefs_util.dart';
import '../localisation/languages.dart';
import '../providers/bottom_tabs_controller.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    super.initState();

    _init();

    context.read<LoginState>().logoutstream.stream.listen((event) {
      if (event) {
        showLogoutDialog();
      } else {
        logger.i('Logout unclick');
      }
    });
  }

  Future<void> _init() async {
    await _getLanguage();
  }

  Future<void> _getLanguage() async {
    if (!context.read<LanguageProvider>().initialized) {
      final lang = PrefsUtil.prefs.getString('lang') ?? 'en';

      try {
        await context.read<LanguageProvider>().fetchLanguageKeys();
      } catch (e) {
        if (!mounted) return;
        context.replace('/offline');
        return;
      }

      if (!mounted) return;
      await context
          .read<LanguageProvider>()
          .setLanguage(getLanguageFromKey(lang));
    }
  }

  void showLogoutDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (c) {
        return AlertDialog(
          backgroundColor: white,
          title: Column(
            children: [
              LottieBuilder.asset('assets/lottie/logout.json', height: 200),
            ],
          ),
          content: Text(
            translate('are_you_sure_logout'),
            textAlign: TextAlign.center,
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(translate('cancel')),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(translate('logout')),
            ),
          ],
        );
      },
    );

    if (result == true && mounted) {
      context.read<LoginState>().logout();
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Prevents default back behavior
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (didPop) return; // Ignore if pop already handled

        final bottomTabsController = context.read<BottomTabsController>();

        if (!bottomTabsController.handleBackPress(context)) {
          return; // Prevents app from closing
        }

        Navigator.of(context).maybePop(); // Allows app exit
      },
      child: Consumer2<MasterControlModel, BottomTabsController>(
        builder: (context, masterControl, bottomTabsController, _) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
          bottomTabsController.initScreens(
            showWebinar: masterControl.showWebinarTile ?? false,
          );
          });

          if (!bottomTabsController.isInitialized ||
              bottomTabsController.tabs.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return Scaffold(
            body: bottomTabsController.tabs.isNotEmpty
                ? Stack(
                    children: [
                      bottomTabsController
                                  .tabs[bottomTabsController.currentIndex]
                                  .tabEnum ==
                              KTab.home
                          ? bottomTabsController
                              .tabs[bottomTabsController.currentIndex]
                              .screenBuilder(
                              onNavigateToTab:
                                  bottomTabsController.navigateToTab,
                              onDrawerStateChanged:
                                  bottomTabsController.drawerChanged,
                            )
                          : bottomTabsController
                              .tabs[bottomTabsController.currentIndex]
                              .screenBuilder(),
                      Positioned(
                        bottom: defaultPadding,
                        left: defaultPadding,
                        right: defaultPadding,
                        child: !bottomTabsController.showBottonTabbar
                            ? SizedBox.shrink()
                            : CustomBottomNavBar(
                                currentIndex: bottomTabsController.currentIndex,
                                onTap: (index) {
                                  bottomTabsController.changePage(
                                    bottomTabsController.tabs[index].tabEnum,
                                  );
                                },
                              ),
                      ),
                    ],
                  )
                : Center(child: const CentralProgressIndicator()),
          );
        },
      ),
    );
  }
}

class CustomBottomNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  @override
  Widget build(BuildContext context) {
    // logger.d('widget build custom bottom nav bar');
    return Container(
      height: 65,
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: green,
        borderRadius: BorderRadius.circular(defaultBorderRadius),
        boxShadow: [
          BoxShadow(
            color: green.withValues(alpha: 0.7),
            blurRadius: 10,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: context
            .watch<BottomTabsController>()
            .tabs
            .asMap()
            .entries
            .map(
              (entry) => _buildNavItem(
                entry.key,
                entry.value.icon,
                entry.value.name.tr(),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildNavItem(int index, Widget icon, String label) {
    bool isActive = widget.currentIndex == index;

    return Material(
      clipBehavior: Clip.hardEdge,
      color: Colors.transparent,
      child: InkWell(
        onTap: () => widget.onTap(index),
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            horizontal: isActive ? 16 : 0,
            vertical: 8,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconTheme(
                data: IconThemeData(
                  color: isActive ? Colors.white : white.withValues(alpha: 0.5),
                ),
                child: icon,
              ),
              AnimatedSize(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: isActive
                    ? Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          label,
                          style: TextStyle(
                            color: isActive
                                ? Colors.white
                                : white.withValues(alpha: 0.5),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : SizedBox(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
