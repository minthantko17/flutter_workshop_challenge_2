import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const ResponsiveNavBar(),
    );
  }
}

class ResponsiveNavBar extends StatefulWidget {
  const ResponsiveNavBar({super.key});

  @override
  State<ResponsiveNavBar> createState() => _ResponsiveNavBarState();
}

class _ResponsiveNavBarState extends State<ResponsiveNavBar> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    Center(child: Text("Home Page")),
    Center(child: Text("Settings Page")),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isLargeScreen = constraints.maxWidth >= 600;

        return SafeArea(
          child: Scaffold(
            body: Row(
              children: <Widget>[
                if (isLargeScreen)
                  NavigationRail(
                    elevation: 3,
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (int index) => {
                      setState(() {
                        _selectedIndex = index;
                      }),
                    },
                    destinations: const <NavigationRailDestination>[
                      NavigationRailDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: Text("Home"),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.settings_outlined),
                        selectedIcon: Icon(Icons.settings),
                        label: Text("Setting"),
                      ),
                    ],
                  ),

                Expanded(child: _pages.elementAt(_selectedIndex)),
              ],
            ),

            bottomNavigationBar: isLargeScreen
                ? null
                : NavigationBar(
                    onDestinationSelected: (int index) {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                    selectedIndex: _selectedIndex,
                    destinations: [
                      NavigationDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.settings_outlined),
                        selectedIcon: Icon(Icons.settings),
                        label: 'Setting',
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
