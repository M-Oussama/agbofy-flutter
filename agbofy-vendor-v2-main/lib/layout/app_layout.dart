import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'sidebar.dart';
import 'header.dart';

/// Main Application Layout
class AppLayout extends StatefulWidget {
  final Widget body;
  final String title;
  final List<Widget>? actions;

  const AppLayout({
    Key? key,
    required this.body,
    required this.title,
    this.actions,
  }) : super(key: key);

  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  bool _isSidebarOpen = true;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Row(
        children: [
          // Sidebar
          if (!isMobile || _isSidebarOpen)
            SizedBox(
              width: 280,
              child: Sidebar(
                onClose: isMobile
                    ? () => setState(() => _isSidebarOpen = false)
                    : null,
              ),
            ),

          // Main Content
          Expanded(
            child: Column(
              children: [
                // Header
                Header(
                  title: widget.title,
                  actions: widget.actions,
                  onMenuPressed: isMobile
                      ? () => setState(() => _isSidebarOpen = !_isSidebarOpen)
                      : null,
                ),

                // Body
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: widget.body,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
