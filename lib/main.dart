import 'package:flutter/material.dart';
import 'package:todo_list_04flu/home/home_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  void toggleTheme(bool value) {
    setState(() {
      isDark = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),

      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      home: MyHomePage(
        key: ValueKey(isDark),
        toggleTheme: toggleTheme,
        isDark: isDark,
      ),
    );
  }
}