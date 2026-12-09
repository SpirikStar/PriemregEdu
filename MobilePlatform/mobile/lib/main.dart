import 'package:material_ui/material_ui.dart';
import 'package:mobile/screens/home_shell.dart';
import 'package:mobile/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SzikApp());
}

class SzikApp extends StatefulWidget {
  const SzikApp({super.key});

  @override
  State<SzikApp> createState() => _SzikAppState();
}

class _SzikAppState extends State<SzikApp> {
  final _themeMode = ValueNotifier(ThemeMode.light);

  @override
  void dispose() {
    _themeMode.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    _themeMode.value = switch (_themeMode.value) {
      ThemeMode.dark => ThemeMode.light,
      _ => ThemeMode.dark,
    };
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _themeMode,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: 'SZIK',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: themeMode,
          home: HomeShell(onThemeToggle: _toggleTheme),
        );
      },
    );
  }
}
