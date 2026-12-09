import 'package:material_ui/material_ui.dart';
import 'package:mobile/theme/app_colors.dart';
import 'package:mobile/theme/app_theme.dart';
import 'package:mobile/widgets/bottom_nav_bar.dart';
import 'package:mobile/widgets/top_app_bar.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    this.onThemeToggle,
  });

  final VoidCallback? onThemeToggle;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  var _currentTab = AppTab.schedule;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: AppTheme.systemUi(Theme.brightnessOf(context)),
      child: Scaffold(
        backgroundColor: context.colors.background,
        body: Column(
          children: [
            SafeArea(
              bottom: false,
              child: TopAppBar(onThemeToggle: widget.onThemeToggle),
            ),
            const Expanded(child: SizedBox.expand()),
            BottomNavBar(
              currentTab: _currentTab,
              onTabSelected: (tab) => setState(() => _currentTab = tab),
            ),
          ],
        ),
      ),
    );
  }
}
