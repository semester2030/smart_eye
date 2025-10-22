import 'package:flutter/material.dart';
import '../../styles/colors/app_colors.dart';
import '../common/loading_indicator.dart';

class AppScaffold extends StatelessWidget {
  final String? title;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final bool isLoading;
  final Color? backgroundColor;
  final PreferredSizeWidget? appBar;
  final bool resizeToAvoidBottomInset;
  final Widget? bottomSheet;
  final bool extendBody;
  final bool extendBodyBehindAppBar;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final bool centerTitle;

  const AppScaffold({
    Key? key,
    this.title,
    required this.body,
    this.actions,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.drawer,
    this.isLoading = false,
    this.backgroundColor,
    this.appBar,
    this.resizeToAvoidBottomInset = true,
    this.bottomSheet,
    this.extendBody = false,
    this.extendBodyBehindAppBar = false,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.centerTitle = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar ??
          (title != null
              ? AppBar(
                  title: Text(title!),
                  centerTitle: centerTitle,
                  actions: actions,
                  leading: leading,
                  automaticallyImplyLeading: automaticallyImplyLeading,
                  elevation: 0,
                )
              : null),
      body: Stack(
        children: [
          body,
          if (isLoading)
            Container(
              color: AppColors.backgroundLight.withAlpha(179),
              child: const LoadingIndicator(),
            ),
        ],
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar != null
          ? Theme(
              data: Theme.of(context).copyWith(
                canvasColor: Theme.of(context).scaffoldBackgroundColor,
              ),
              child: bottomNavigationBar!,
            )
          : null,
      drawer: drawer,
      backgroundColor: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      bottomSheet: bottomSheet,
      extendBody: extendBody,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
    );
  }
} 
