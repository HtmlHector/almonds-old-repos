import 'package:flutter/material.dart';
import '../../constants/routes/app_routes.dart';
import '../../features/home/presentation/screens/home_screen.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation(this.activeScreenIndex, {super.key});

  final int activeScreenIndex;

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  void changeScreen(int newScreenIndex, BuildContext context) {
    if (widget.activeScreenIndex == newScreenIndex) {
      return;
    }

    switch (newScreenIndex) {
      case 0:
        Navigator.pushReplacementNamed(
          context,
          AppRoutes.home,
        );
      case 1:
      // newScreen = ExploreScreen();
      case 2:
        Navigator.pushReplacementNamed(
          context,
          AppRoutes.scan,
        );
      case 3:
        Navigator.pushNamed(
          context,
          AppRoutes.home,
        );
      case 4:
      default:
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: widget.activeScreenIndex,
      backgroundColor: Colors.white,
      onTap: (int newScreenIndex) {
        changeScreen(newScreenIndex, context);
      },
      selectedItemColor: Colors.black,
      unselectedItemColor: Color.fromARGB(255, 128, 128, 128),
      type: BottomNavigationBarType.fixed,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.explore),
          label: "Explore",
        ),
        BottomNavigationBarItem(
          icon: ImageIcon(
            AssetImage(
              widget.activeScreenIndex == 1
                  ? 'assets/icons/navigation/barcodeblack.png'
                  : 'assets/icons/navigation/barcodegray.png',
            ),
          ),
          label: "Scan",
        ),

        const BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: "History",
        ),
        BottomNavigationBarItem(
          icon: ImageIcon(
            AssetImage(
              widget.activeScreenIndex == 3
                  ? 'assets/icons/navigation/communityblack.png'
                  : 'assets/icons/navigation/communitygray.png',
            ),
          ),
          label: "Community",
        ),
      ],
    );
  }
}
