import 'package:flutter/material.dart';
import 'nots_page.dart';
import 'favorits_page.dart';
import 'setting_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const NotesPage(),
    const FavoritesPage(),
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    double iconSize = 25;
    double enlargedSize = 30;
    double circleSize = 60;
    double enlargedCircle = 70;

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: SizedBox(
        height: 60,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 60,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 16, 1, 58),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(3, (index) {
                  if (index == 1)
                    return SizedBox(width: 60); // مسافة للأيقونة المرتفعة
                  return buildNavItem(index);
                }),
              ),
            ),
            // أيقونة Notes
            buildFloatingNavItem(Icons.note, 0),
            // أيقونة Favorites
            buildFloatingNavItem(Icons.favorite, 1),
            // أيقونة Settings
            buildFloatingNavItem(Icons.settings, 2),
          ],
        ),
      ),
    );
  }

  Widget buildFloatingNavItem(IconData icon, int index) {
    double screenWidth = MediaQuery.of(context).size.width;
    double positionX;
    if (index == 0)
      positionX = screenWidth / 6 - 30;
    else if (index == 1)
      positionX = screenWidth / 2 - 35;
    else
      positionX = screenWidth * 5 / 6 - 30;

    return Positioned(
      top: _currentIndex == index ? -18 : 0,
      left: positionX,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: 250),
          width: _currentIndex == index ? 70 : 60,
          height: _currentIndex == index ? 70 : 60,
          decoration: BoxDecoration(
            color: _currentIndex == index
                ? const Color.fromARGB(255, 12, 0, 41)
                : const Color.fromARGB(255, 16, 1, 58),
            shape: BoxShape.circle,
            boxShadow: _currentIndex == index
                ? [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 5,
                      offset: Offset(0, 5),
                    ),
                  ]
                : [],
          ),
          child: Icon(
            icon,
            color: const Color.fromARGB(255, 180, 176, 176),
            size: _currentIndex == index ? 35 : 30,
          ),
        ),
      ),
    );
  }

  Widget buildNavItem(int index) {
    IconData icon;
    String label;
    if (index == 0) {
      icon = Icons.note;
      label = "Notes";
    } else if (index == 1) {
      icon = Icons.favorite;
      label = "Favorites";
    } else {
      icon = Icons.settings;
      label = "Settings";
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 20), // مساحة للأيقونة المرتفعة
          if (_currentIndex != index) ...[
            Icon(icon, color: Colors.grey, size: 30),
            Text(label, style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ],
      ),
    );
  }
}
