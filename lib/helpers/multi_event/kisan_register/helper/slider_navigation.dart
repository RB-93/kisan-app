import 'package:flutter/material.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/helpers/pop_ups.dart';
import 'package:kisan_lite/model/top_adds.dart';
import 'package:kisan_lite/screens/company_details_screen.dart';
import 'package:kisan_lite/screens/page_not_found.dart';
import 'package:kisan_lite/screens/product_details_screen.dart';
import 'package:kisan_lite/screens/webinar/webinar_detail.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../providers/webinar_provider.dart';
import '../../../../screens/multi_event/event_screen.dart';
import '../../../../screens/subcategories_screen.dart';

Future<void> sliderNAdsNavHelper(
  Records e,
  BuildContext context, [
  String? autoLoginMyTicketLink,
]) async {
  if (e.linkType == 'internal') {
    if (e.linkFor == null || e.linkFor!.isEmpty) {
      push(context, const PageNotFound());
      return;
    } else {
      switch (e.linkFor) {
        case 'Event':
          push(context, EventScreen(eventId: e.linkedItemId!));
          break;
        case 'Webinar':
          await context.read<WebinarProvider>().getWebinarDetails(
            webinarId: e.linkedItemId!,
          );

          if (!context.mounted) return;
          push(
            context,
            WebinarDetail(
              webinarId: e.linkedItemId!,
              webinarData: context.read<WebinarProvider>().webinarData!,
            ),
          );
          break;
        case 'Product':
          push(context, ProductDetailsScreen(productId: e.linkedItemId!));
          break;
        case 'Category':
          push(
            context,
            SubcatagoriesScreen(
              pavilionId: e.linkingId!,
              title: e.pavilionNameForCategory!,
            ),
          );
          break;
        case 'Brand':
          push(context, CompanyDetailsScreen(companyId: e.linkedItemId!));
          break;
        default:
          push(context, const PageNotFound());
          break;
      }
    }
  } else if (e.linkType == 'external') {
    if (e.linkUrl != null && e.linkUrl!.isNotEmpty) {
      Uri launchUri = Uri.parse(e.linkUrl!);
      if (!launchUri.hasScheme) {
        launchUri = launchUri.replace(scheme: 'https');
      }
      try {
        if (!await launchUrl(
          launchUri,
          webViewConfiguration: WebViewConfiguration(),
        )) {
          toast(msg: 'Could not launch ${launchUri.toString()}');
        }
      } catch (err) {
        toast(msg: 'Could not launch ${launchUri.toString()}');
      }
    } else {
      toast(msg: 'Link URL is empty');
    }
  }
}
