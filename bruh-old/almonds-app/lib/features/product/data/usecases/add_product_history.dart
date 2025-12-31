import 'package:almonds/features/scanner/data/models/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../utilities/user/user_management.dart';
import '../../../scanner/domain/entities/product.dart';

Future<bool> addProductHistoryUseCase(Product product) async {
  final supabase = Supabase.instance.client;

  // Gets User ID
  String? userId = await UserManagement.getId();

  // Get current history
  final response = await supabase
      .from('users')
      .select('history')
      .eq('id', userId!)
      .maybeSingle();

  List history = response?['history'] ?? [];

  // Check for duplicates - only add if barcode doesn't exist
  final productJson = ProductModel.toJson(product);
  final isDuplicate = history.any(
    (item) => item['barcode'] == productJson['barcode'],
  );

  if (!isDuplicate) {
    // Add new product to the list
    history.add(productJson);

    // Update database with new list
    await supabase.from('users').update({'history': history}).eq('id', userId);

    print("✅ Product added to history!");
    return true;
  } else {
    print("ℹ️ Product already exists in history, skipping duplicate");
    return false;
  }
}
