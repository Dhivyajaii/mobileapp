import 'package:flutter/material.dart';

import '../models/directory_entry.dart';
import '../state/directory_controller.dart';
import 'add_organizer_screen.dart';
import 'directory_screen.dart';
import 'saved_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.controller});

  final DirectoryController controller;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  Future<void> _openAddOrganizer() async {
    final created = await Navigator.of(context).push<DirectoryEntry>(
      MaterialPageRoute<DirectoryEntry>(
        builder: (_) => AddOrganizerScreen(controller: widget.controller),
      ),
    );
    if (!mounted || created == null) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added "${created.name}" to the neighbourhood directory.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      DirectoryScreen(
        controller: widget.controller,
        title: 'Neighbourhood Directory',
        workshopsOnly: false,
      ),
      DirectoryScreen(
        controller: widget.controller,
        title: 'Workshop Organizers',
        workshopsOnly: true,
      ),
      SavedScreen(controller: widget.controller),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddOrganizer,
        icon: const Icon(Icons.person_add_alt_1_outlined),
        label: const Text('Add Organizer'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Directory',
          ),
          NavigationDestination(
            icon: Icon(Icons.handyman_outlined),
            selectedIcon: Icon(Icons.handyman_rounded),
            label: 'Workshops',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
        ],
      ),
    );
  }
}
