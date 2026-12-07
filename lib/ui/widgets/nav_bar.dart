import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/nav_item.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final current = ModalRoute.of(context)?.settings.name ?? '';

    bool isActive(String route) =>
        current == route || current.startsWith('$route/');

    return Material(
      color: Colors.white,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            textDirection: TextDirection.rtl,
            children: [
              for (final (route, icon, label) in const [
                ('/home', Icons.home_outlined, 'سكني'),
                ('/listings', Icons.search, 'البحث'),
                ('/profile', Icons.person_outline, 'الملف الشخصي'),
              ])
                NavItem(
                  icon: icon,
                  label: label,
                  color: isActive(route)
                      ? primaryColor
                      : const Color(0xFF0C0C0C),
                  onTap: () {
                    if (current != route) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        route,
                        (_) => false,
                      );
                    }
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
