import 'package:almonds/features/home/data/usecases/get_saved_products.dart';

class HomeRepository {
  // Handles
  Future<List> getSavedProductsHandler() async {
    List savedProducts = await getSavedProductsUseCase();
    return savedProducts;
  }
}
