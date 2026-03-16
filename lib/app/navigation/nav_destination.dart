import 'package:flutter/material.dart';

enum NavDestination {
  home(Icons.home_rounded, Icons.home_rounded),
  places(Icons.place_outlined, Icons.place),
  transport(Icons.directions_car_outlined, Icons.directions_car),
  bookings(Icons.calendar_today_outlined, Icons.calendar_today),
  profile(Icons.person_outline, Icons.person);

  const NavDestination(this.icon, this.selectedIcon);
  final IconData icon;
  final IconData selectedIcon;

  static NavDestination fromIndex(int index) {
    if (index >= 0 && index < NavDestination.values.length) {
      return NavDestination.values[index];
    }
    return NavDestination.home;
  }
}
