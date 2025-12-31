import 'package:almonds/features/product/domain/providers/product_provider.dart';
import 'package:almonds/features/product/presentation/widgets/product_description/product_score.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductDescription extends StatefulWidget {
  const ProductDescription({super.key});

  @override
  State<ProductDescription> createState() => _ProductDescriptionState();
}

class _ProductDescriptionState extends State<ProductDescription> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    return Row(
      spacing: 20,
      children: [
        Expanded(
          child: Container(
            height: 120,
            width: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[200],
            ),
            // clipBehavior: Clip.antiAlias,
            child: Text("data"),
          ),
        ),
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                Text(
                  provider.product!.name,
                  style: const TextStyle(
                    fontSize: 18.9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  provider.product!.brand,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: Colors.black38,
                  ),
                ),
                ProductScore(29),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
