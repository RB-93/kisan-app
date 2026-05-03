import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/device_size/size_config.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/providers/homescreen_provider.dart';
import 'package:provider/provider.dart';

// import '../environments/deeplink_env.dart';
import '../widgets/central_progress_indicator.dart';
import 'subcategories_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({
    super.key,
    this.isFromDeeplink = false,
  });

  final bool isFromDeeplink;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  bool isLoading = true;

  @override
  void initState() {
    // if (widget.isFromDeeplink == true) {
    //   DeeplinkEnv.deeplink = false;
    // }
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await context.read<HomeScreenProvider>().loadPavilionslist(
        context.read<LanguageProvider>().selectedLanguageKey);

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return !isLoading
        ? WillPopScope(
            onWillPop: () async {
              if (widget.isFromDeeplink) {
                popAll(context);
                context.go('/home');
                return false;
              }
              return true;
            },
            child: Scaffold(
              appBar: AppBar(
                title: Text('categories_label'.tr()),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_rounded),
                  onPressed: () async {
                    if (widget.isFromDeeplink) {
                      popAll(context);
                      context.go('/home');
                    } else {
                      pop(context);
                    }
                  },
                ),
              ),
              body: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: SizeConfig.isMobile ? 3 : 4),
                padding: const EdgeInsets.all(defaultPadding / 2),
                itemCount: context.read<HomeScreenProvider>().categories.length,
                itemBuilder: (_, index) {
                  final c =
                      context.read<HomeScreenProvider>().categories[index];

                  return InkWell(
                    onTap: () {
                      push(
                        context,
                        SubcatagoriesScreen(
                          pavilionId: c.id!,
                          title: c.name!,
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Card(
                          surfaceTintColor: white,
                          child: SizedBox(
                              height: 60,
                              width: 60,
                              child: Image.network(c.appImageUrl ?? '')),
                        ),
                        Text(
                          c.appNameLanguage ?? '',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          )
        : const Scaffold(
            body: SafeArea(child: CentralProgressIndicator()),
          );
  }
}
