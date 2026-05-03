import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/logger.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';
import 'package:provider/provider.dart';

import '../helpers/package_info.dart';
import 'intro_screen.dart';

class SelectLanguageScreen extends StatefulWidget {
  const SelectLanguageScreen({super.key, this.isInitialScreen = true});

  final bool isInitialScreen;

  @override
  State<SelectLanguageScreen> createState() => _SelectLanguageScreenState();
}

class _SelectLanguageScreenState extends State<SelectLanguageScreen> {
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    if (widget.isInitialScreen) {
      try {
        await context.read<LanguageProvider>().fetchLanguageKeys();

        setState(() {
          isLoading = false;
        });
      } catch (e) {
        logger.d(e);
        if (e is ClientException) {
          if (!mounted) return;
          context.replace('/offline');
        } else {}
      }
    } else {
      try {
        await context.read<LanguageProvider>().fetchLanguageKeys();

        setState(() {
          isLoading = false;
        });
      } catch (e) {
        logger.d(e);
        if (e is ClientException) {
          if (!mounted) return;
          context.replace('/offline');
        } else {}
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (widget.isInitialScreen) {
          SystemNavigator.pop();
        }

        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          leading: widget.isInitialScreen ? const SizedBox() : null,
          title: const Row(
            children: [
              Text('Select Language'),
              Gap(5),
              Icon(Icons.language),
            ],
          ),
        ),
        body: !isLoading
            ? SafeArea(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(defaultPadding),
                          child: Column(
                            children: languageSequence
                                .asMap()
                                .entries
                                .map(
                                  (e) => Padding(
                                    padding: const EdgeInsets.only(
                                        bottom: defaultPadding / 2),
                                    child: ListTile(
                                      trailing: Image.network(e.value.icon),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        side: const BorderSide(color: green),
                                      ),
                                      title: Text(e.value.englishName),
                                      subtitle: Text(e.value.nativeName),
                                      onTap: () async {
                                        await context
                                            .read<LanguageProvider>()
                                            .setLanguage(
                                                Language.values[e.key]);

                                        if (!mounted) return;
                                        if (!widget.isInitialScreen) {
                                          if (!context.mounted) return;
                                          // popAll(context);
                                          // context.go('/');
                                          context.replace('/');
                                        } else {
                                          if (!context.mounted) return;
                                          push(
                                            context,
                                            const IntroScreen(),
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      alignment: Alignment.center,
                      width: double.maxFinite,
                      color: Theme.of(context).scaffoldBackgroundColor,
                      child: Text(AppInfo.version),
                    ),
                  ],
                ),
              )
            : const CentralProgressIndicator(),
      ),
    );
  }
}
