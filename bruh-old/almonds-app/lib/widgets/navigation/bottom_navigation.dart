import 'package:flutter/material.dart';
import '../../features/community/presentation/screens/community_screen.dart';
import '../../features/history/presentation/screens/history_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/scanner/presentation/screens/scanner_screen.dart';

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

    Widget newScreen;
    switch (newScreenIndex) {
      case 0:
        newScreen = HomeScreen();
      case 1:
      // newScreen = ExploreScreen();
      case 2:
        newScreen = ScannerScreen();
      case 3:
        newScreen = HistoryScreen();
      case 4:
        newScreen = CommunityScreen();
      default:
        return;
    }
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => newScreen,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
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
