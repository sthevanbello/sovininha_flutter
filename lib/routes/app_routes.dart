import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/category_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String categories = '/categories';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => HomeScreen(),
    categories: (context) => CategoryScreen(),
  };
}
