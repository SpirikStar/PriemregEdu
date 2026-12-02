import 'package:flutter/material.dart';

enum AppTab { home, schedule, jornal, chat, profile }

class BottomNavBar extends StatelessWidget {
  final AppTab currentTab;
  final ValueChanged<AppTab> onTapSelected;

  const BottomNavBar({
    super.key,
    required this.currentTab,
    required this.onTapSelected,
  });

  static const _items = <(AppTab, String, String)> [
    (AppTab.home, 'Главная', 'assets/icons/home.svg'),
    (AppTab.schedule, 'Расписание', 'assets/icons/schedule.svg'),
    (AppTab.jornal, 'Журнал', 'assets/icons/journal.svg'),
    (AppTab.chat, 'Чат', 'assets/icons/chat.svg'),
    (AppTab.profile, 'Профиль', 'assets/icons/profile.svg'),
  ]
}