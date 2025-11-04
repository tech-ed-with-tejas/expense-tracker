
import 'package:expense_tracker/widgets/category_management_screen.dart' show CategoryManagementScreen;
import 'package:expense_tracker/widgets/tag_management_screen.dart';
import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
           DrawerHeader(
            decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.inversePrimary, ),
            child: Text('Menu'),
          ),
                ListTile(
                leading: const Icon(Icons.category),
                title: const Text('Manage Category'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  CategoryManagementScreen()),
                  );
                },
                ),
                ListTile(
                leading: const Icon(Icons.tag),
                title: const Text('Manage Tags'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  TagManagementScreen()),);
                },
          ),
        ],
      ),
    );
  }
}
