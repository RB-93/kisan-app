import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../constants.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({
    super.key,
    required this.productName,
    required this.companyName,
    required this.image,
    required this.onTap,
    required this.tileWidth,
    this.smallSize = false,
  });

  final VoidCallback onTap;
  final String? image;
  final String productName;
  final String companyName;
  final bool smallSize;
  final double tileWidth;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        width: tileWidth,
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          boxShadow: const [
            BoxShadow(blurRadius: 1, color: Colors.black26),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(defaultBorderRadius),
                topRight: Radius.circular(defaultBorderRadius),
              ),
              child: AspectRatio(
                aspectRatio: 1,
                child: image != null && image != 'null' && image!.isNotEmpty
                    ? Image.network(
                        image!,
                        frameBuilder:
                            (context, child, frame, wasSynchronouslyLoaded) {
                          if (wasSynchronouslyLoaded) {
                            return child;
                          }
                          return AnimatedOpacity(
                            opacity: frame == null ? 0 : 1,
                            duration: const Duration(seconds: 1),
                            curve: Curves.easeOut,
                            child: child,
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }
                          return Center(
                            child: Image.asset(
                              'assets/images/cover_placeholder.png',
                              fit: BoxFit.fitWidth,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            Image.asset('assets/images/cover_placeholder.png'),
                        fit: BoxFit.fitWidth,
                      )
                    : Image.asset(
                        'assets/images/cover_placeholder.png',
                        fit: BoxFit.fitWidth,
                      ),
              ),
            ),
            const Divider(
              color: Colors.black12,
              height: 1,
              thickness: 1,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding / 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                      color: Color(0xff575757),
                    ),
                  ),
                  const Gap(defaultPadding / 4),
                  Text(
                    companyName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w300,
                      color: Color(0xff575757),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NewProductTile extends StatelessWidget {
  const NewProductTile({
    super.key,
    required this.productName,
    required this.companyName,
    required this.image,
    required this.onTap,
    this.smallSize = false,
  });

  final VoidCallback onTap;
  final String? image;
  final String productName;
  final String companyName;
  final bool smallSize;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(defaultBorderRadius),
          boxShadow: const [
            BoxShadow(
              blurRadius: 1,
              color: Colors.black26,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(defaultBorderRadius),
                topRight: Radius.circular(defaultBorderRadius),
              ),
              child: AspectRatio(
                aspectRatio: 1,
                child: image != null && image != 'null' && image!.isNotEmpty
                    ? Image.network(
                        image!,
                        frameBuilder:
                            (context, child, frame, wasSynchronouslyLoaded) {
                          if (wasSynchronouslyLoaded) {
                            return child;
                          }
                          return AnimatedOpacity(
                            opacity: frame == null ? 0 : 1,
                            duration: const Duration(seconds: 1),
                            curve: Curves.easeOut,
                            child: child,
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }
                          return Center(
                            child: Image.asset(
                              'assets/images/cover_placeholder.png',
                              fit: BoxFit.fitWidth,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            Image.asset(
                          'assets/images/cover_placeholder.png',
                          fit: BoxFit.fitWidth,
                        ),
                        fit: BoxFit.fitWidth,
                      )
                    : Image.asset(
                        'assets/images/cover_placeholder.png',
                        fit: BoxFit.fitWidth,
                      ),
              ),
            ),
            const Divider(
              color: Colors.black12,
              height: 1,
              thickness: 1,
            ),
            Padding(
              padding: const EdgeInsets.all(defaultPadding / 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                      color: Color(0xff575757),
                    ),
                  ),
                  const Gap(defaultPadding / 4),
                  Text(
                    companyName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w300,
                      color: Color(0xff575757),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
