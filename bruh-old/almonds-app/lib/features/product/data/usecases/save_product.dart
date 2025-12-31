import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../utilities/user/user_management.dart';

Future<List> saveProductUseCase(Map<String, dynamic> product) async {
  final supabase = Supabase.instance.client;

  // Gets User ID
  String? userId = await UserManagement.getId();

  // Get current saved products
  final response = await supabase
      .from('users')
      .select('saved_products')
      .eq('id', userId!)
      .maybeSingle();

  List savedProducts = response?['saved_products'] ?? [];

  // Add new product to the list
  savedProducts.add(product);

  // Update database with new list
  await supabase
      .from('users')
      .update({'saved_products': savedProducts})
      .eq('id', userId!);

  return savedProducts;
}
