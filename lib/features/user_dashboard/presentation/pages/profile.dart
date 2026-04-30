import 'package:flutter/material.dart';
import '../widgets/shared/header.dart';
import '../widgets/profile/profile_items.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const TasksHeader(title: "Личный кабинет"),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: const [
              ProfileItem(icon: Icons.settings_outlined, title: "Настройки"),
              ProfileItem(icon: Icons.access_time, title: "Управление рабочим днем"),
              ProfileItem(icon: Icons.flash_on_outlined, title: "Уровень стресса"),
              ProfileItem(icon: Icons.folder_open_outlined, title: "Общий диск"),
              ProfileItem(icon: Icons.font_download_outlined, title: "База знаний"),
              ProfileItem(icon: Icons.person_outline, title: "Контакты"),
              ProfileItem(icon: Icons.account_balance_wallet_outlined, title: "Сделки и счета"),
            ],
          ),
        ),
      ],
    );
  }
}