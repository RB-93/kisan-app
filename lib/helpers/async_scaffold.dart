import 'package:flutter/material.dart';
import 'package:kisan_lite/helpers/navigation_helpers.dart';
import 'package:kisan_lite/widgets/central_progress_indicator.dart';

import '../constants.dart';

class AScaffold extends StatefulWidget {
  const AScaffold({
    super.key,
    required this.asyncMethod,
    required this.body,
    this.appBar,
    this.title,
    this.backgroundColor = white,
  });

  final Future asyncMethod;
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? title;

  final Color backgroundColor;

  @override
  State<AScaffold> createState() => _AScaffoldState();
}

class _AScaffoldState extends State<AScaffold> {
  bool isLoading = true;

  Future<void> _init() async {
    await widget.asyncMethod;

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      appBar: widget.appBar ??
          AppBar(
            title: widget.title,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              onPressed: () {
                pop(context);
              },
            ),
          ),
      body: !isLoading ? widget.body : const CentralProgressIndicator(),
    );
  }
}
