import 'package:flutter/material.dart';
import 'package:kisan_lite/helpers/async_scaffold.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:kisan_lite/model/company.dart';

import 'package:kisan_lite/providers/companies_provider.dart';
import 'package:kisan_lite/screens/company_details_screen.dart';

import 'package:provider/provider.dart';

import '../constants.dart';
import '../providers/homescreen_provider.dart';

class CompaniesScreen extends StatelessWidget {
  const CompaniesScreen({
    super.key,
    this.featured = false,
    this.newlyAdded = false,
  });

  final bool featured;

  final bool newlyAdded;

  static Page page({
    LocalKey? key,
  }) =>
      MaterialPage(child: CompaniesScreen(key: key));

  List<Company> selectedCompanies(BuildContext context) {
    if (featured) {
      return context.read<HomeScreenProvider>().featuredBrands;
    } else if (newlyAdded) {
      return context.read<HomeScreenProvider>().newlyAddedCompanies;
    } else {
      return context.read<CompaniesProvider>().allCompanies;
    }
  }

  String get title {
    if (featured) {
      return translate('featured_brands');
    }
    if (newlyAdded) {
      return translate('newly_added_brands');
    }

    return translate('companies');
  }

  @override
  Widget build(BuildContext context) {
    return AScaffold(
      asyncMethod: context.read<CompaniesProvider>().getCompanies(),
      title: Text(title),
      body: ListView.builder(
        padding: const EdgeInsets.all(defaultPadding),
        itemCount: selectedCompanies(context).length,
        itemBuilder: (_, index) {
          final c = selectedCompanies(context)[index];

          return _CompnayTile(company: c);
        },
      ),
    );
  }
}

class _CompnayTile extends StatelessWidget {
  const _CompnayTile({
    required this.company,
  });

  final Company company;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        push(
          context,
          CompanyDetailsScreen(companyId: company.userId),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 2,
          vertical: defaultPadding / 4,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(defaultPadding),
          boxShadow: const [
            BoxShadow(
              color: Colors.black38,
              blurRadius: 1,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(defaultPadding),
          child: Container(
            decoration: const BoxDecoration(
              color: white,
            ),
            child: Row(
              children: [
                Image.network(
                  company.imageBigthumbUrl,
                  height: 100,
                  width: 100,
                ),
                const SizedBox(width: defaultPadding),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (company.brandname),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: company.products.toString()),
                            const TextSpan(text: ' '),
                            if ((company.products ?? 0) == 1)
                              TextSpan(text: translate('product'))
                            else
                              TextSpan(text: translate('products'))
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
