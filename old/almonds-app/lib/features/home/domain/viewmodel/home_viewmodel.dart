import 'package:flutter/cupertino.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import '../../../../utilities/user/user_management.dart';

class HomeViewModel extends ChangeNotifier {
  List savedProducts = [];

  Future<void> getSavedProducts() async {
    // Gets instance of Supabase
    final supabase = Supabase.instance.client;

    // Gets User ID
    String? userId = await UserManagement.getId();

    // Request to get saved products
    final response = await supabase
        .from('users')
        .select('saved_products')
        .eq('id', userId!)
        .maybeSingle();

    // Assigns saved products from response to array
    savedProducts = response!['saved_products'];

    // Notifies listeners
    notifyListeners();
  }

  bool isProductSaved(String barcode) {
    return savedProducts.any((product) => product['barcode'] == barcode);
  }
}
