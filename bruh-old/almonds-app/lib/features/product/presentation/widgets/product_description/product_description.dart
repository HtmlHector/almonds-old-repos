import 'package:almonds/features/product/domain/providers/product_provider.dart';
import 'package:almonds/features/product/presentation/widgets/product_description/product_score.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:almonds/utilities/product/get_product_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductDescription extends StatefulWidget {
  const ProductDescription({
    super.key,
    required this.name,
    required this.brand,
    required this.score,
    required this.product,
  });

  final String name;
  final String brand;
  final int score;
  final Product product;

  @override
  State<ProductDescription> createState() => _ProductDescriptionState();
}

class _ProductDescriptionState extends State<ProductDescription> {
  @override
  void initState() {
    super.initState();
    final provider = context.read<ProductProvider>();
    getImg(provider);
  }

  @override
  void dispose() {
    super.dispose();
  }

  String? imgUrl = null;

  Future<void> getImg(ProductProvider provider) async {
    String img = await getProductImage(widget.name, widget.brand);
    setState(() {
      imgUrl = img;
      provider.setProductImage(imgUrl!, widget.product);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 20,
      children: [
        Expanded(
          child: Container(
            height: 120,
            width: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),
            // clipBehavior: Clip.antiAlias,
            child: imgUrl != null ? Image.network(imgUrl!) : Text("data"),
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
                  widget.name,
                  style: const TextStyle(
                    fontSize: 18.9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  widget.brand,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: Colors.black38,
                  ),
                ),
                ProductScore(widget.score),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
