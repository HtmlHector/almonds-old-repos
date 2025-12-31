import 'package:flutter/cupertino.dart';

import '../../../../constants/routes/app_routes.dart';

class OnboardingProvider extends ChangeNotifier {
  int _currentPage = 0;
  bool _isNavigating = false;

  void nextPage(BuildContext context, PageController pageController) {
    if (_isNavigating) return; // Prevent multiple rapid calls

    if (_currentPage < 2) {
      _isNavigating = true;
      pageController
          .nextPage(
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          )
          .then((_) {
            _isNavigating = false;
          });
    } else {
      // Last page - navigate to next screen in flow
      if (!_isNavigating) {
        _isNavigating = true;
        Navigator.pushReplacementNamed(context, AppRoutes.register);
        // Reset after a delay to allow navigation to complete
        Future.delayed(Duration(milliseconds: 500), () {
          _isNavigating = false;
        });
      }
    }

    notifyListeners();
  }
}
