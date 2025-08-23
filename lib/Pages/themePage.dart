import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_app_provider/Pages/themeState.dart';

class Themepage extends StatelessWidget {
  const Themepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, themeModel, _) {
        return Scaffold(
          backgroundColor: themeModel.isDark ? Colors.grey[900] : Colors.white,
          appBar: AppBar(
            backgroundColor: themeModel.isDark
                ? Colors.blueAccent[700]
                : Colors.blue,
            title: Text(
              "Theme Switcher",
              style: TextStyle(color: Colors.white),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  themeModel.isDark ? Icons.dark_mode : Icons.light_mode,
                  color: Colors.white,
                ),
                onPressed: () {
                  themeModel.toggleTheme();
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Icon(
                    Icons.palette,
                    size: 100,
                    color: themeModel.isDark ? Colors.white : Colors.black,
                  ),
                ),
                SizedBox(height: 30),
                Center(
                  child: Text(
                    "Current Theme:",
                    style: TextStyle(
                      fontSize: 30,
                      color: themeModel.isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    themeModel.isDark ? "Dark Mode" : "Light Mode",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: themeModel.isDark
                          ? Colors.blueAccent
                          : Colors.blue,
                    ),
                  ),
                ),
                SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          themeModel.isDark
                              ? Icons.dark_mode
                              : Icons.light_mode,
                          size: 30,
                          color: themeModel.isDark
                              ? Colors.white
                              : Colors.black87,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Dark Mode",
                          style: TextStyle(
                            fontSize: 23,
                            color: themeModel.isDark
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                    Switch(
                      inactiveThumbColor: Colors.blue,
                      inactiveTrackColor: Colors.blue[50],
                      activeTrackColor: Colors.blue[100],
                      activeColor: themeModel.isDark
                          ? Colors.blueAccent
                          : Colors.blue[50],
                      value: themeModel.isDark,
                      onChanged: (value) {
                        themeModel.toggleTheme();
                      },
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Card(
                  elevation: 5,
                  color: themeModel.isDark
                      ? const Color.fromARGB(255, 2, 18, 31)
                      : Colors.blue[50],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 24,
                    ),
                    child: Text(
                      "This card changes appearance based on selected theme.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: themeModel.isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: themeModel.isDark
                ? Colors.blueAccent
                : Colors.blue[50],
            child: Icon(
              themeModel.isDark ? Icons.light_mode : Icons.dark_mode,
              color: themeModel.isDark ? Colors.white : Colors.black87,
            ),
            onPressed: () {
              themeModel.toggleTheme();
            },
          ),
        );
      },
    );
  }
}
