import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../inicio/ayuda.dart';
import '../inicio/cuenta.dart';
import '../inicio/inicio.dart';
import '../theme/app_theme.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({super.key, required this.activeIndex});
  final int activeIndex;

  void _open(BuildContext context, int index) {
    if (index == activeIndex) return;
    if (index == 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sección Reservas próximamente')),
      );
      return;
    }
    final destination = switch (index) {
      0 => const InicioPage(),
      2 => const AyudaPage(),
      3 => const CuentaPage(),
      _ => const InicioPage(),
    };
    final route = MaterialPageRoute(builder: (_) => destination);
    if (index == 0) {
      Navigator.of(context).pushAndRemoveUntil(route, (route) => false);
    } else {
      Navigator.of(context).push(route);
    }
  }

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(10),
    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
    decoration: BoxDecoration(
      color: AppColors.navigation,
      borderRadius: BorderRadius.circular(30),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _item(context, 'assets/images/home-icon.svg', 'Home', 0),
        _item(context, 'assets/images/reservas-icon.svg', 'Reservas', 1),
        _item(context, 'assets/images/ayuda.svg', 'Ayuda', 2),
        _item(context, 'assets/images/cuenta-icon.svg', 'Cuenta', 3),
      ],
    ),
  );

  Widget _item(BuildContext context, String asset, String label, int index) {
    final active = activeIndex == index;
    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: InkWell(
        onTap: () => _open(context, index),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                asset,
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(
                  active ? AppColors.orange : Colors.black87,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: active ? FontWeight.bold : FontWeight.normal,
                  color: active ? AppColors.orange : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
