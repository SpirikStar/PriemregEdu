import 'package:flutter/material.dart';
import 'package:mobile/theme/app_colors.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Column(children: [
        SafeArea(child: Text('Home Shell')),
      ]),
    );
  }
}
