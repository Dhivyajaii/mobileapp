import 'package:flutter/material.dart';

import 'screens/home_shell.dart';
import 'state/directory_controller.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const NeighbourhoodDirectoryApp());
}

class NeighbourhoodDirectoryApp extends StatefulWidget {
  const NeighbourhoodDirectoryApp({super.key});

  @override
  State<NeighbourhoodDirectoryApp> createState() =>
      _NeighbourhoodDirectoryAppState();
}

class _NeighbourhoodDirectoryAppState extends State<NeighbourhoodDirectoryApp> {
  late final DirectoryController _controller;

  @override
  void initState() {
    super.initState();
    _controller = DirectoryController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neighbourhood Directory',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: HomeShell(controller: _controller),
    );
  }
}
