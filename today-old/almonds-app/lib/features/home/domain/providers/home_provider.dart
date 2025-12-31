import 'package:almonds/features/home/data/repositories/home_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../utilities/user/user_management.dart';

class HomeProvider extends ChangeNotifier {
  HomeRepository repository = HomeRepository();
  List savedProducts = [];

  Future<void> getSavedProducts() async {
    // Calls Repository to fetch saved Products
    List _savedProducts = await repository.getSavedProductsHandler();

    savedProducts = _savedProducts;
    
    // Notifies listeners
    notifyListeners();
  }
}
