import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/layout_screen.dart';
import '../screens/responsive_screen.dart';
import '../screens/form_screen.dart';
import '../screens/second_screen.dart';

class AppRoutes {
  static const home = '/';
  static const layout = '/layout';
  static const responsive = '/responsive';
  static const form = '/form';
  static const second = '/second';

  static final routes = <String, WidgetBuilder>{
    home: (_) => const HomeScreen(),
    layout: (_) => const LayoutScreen(),
    responsive: (_) => const ResponsiveScreen(),
    form: (_) => const FormScreen(),
    second: (_) => const SecondScreen(),
  };
}