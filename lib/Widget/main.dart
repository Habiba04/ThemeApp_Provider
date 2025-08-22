import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_app_provider/Home/home.dart';
import 'package:theme_app_provider/Pages/themeState.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => ThemeModel(), child: MyApp())
  );
}

