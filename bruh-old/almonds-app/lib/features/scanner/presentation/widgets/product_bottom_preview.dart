import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:flutter/material.dart';
import '../../../product/presentation/screens/product_screen.dart';

class ProductBottomPreview extends StatefulWidget {
  const ProductBottomPreview({super.key, required this.product});

  final Product product;

  @override
  State<ProductBottomPreview> createState() => _ProductBottomPreviewState();
}

class _ProductBottomPreviewState extends State<ProductBottomPreview> {
  final DraggableScrollableController _controller =
      DraggableScrollableController();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final minHeight = 230.0;
    final initialChildSize = minHeight / screenHeight;

    return DraggableScrollableSheet(
      controller: _controller,
      initialChildSize: initialChildSize,
      minChildSize: initialChildSize,
      maxChildSize: 0.92,
      snap: true,
      snapSizes: [initialChildSize, 0.92],
      snapAnimationDuration: const Duration(milliseconds: 200),
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: ProductScreen(
            scrollController: scrollController,
            product: widget.product,
          ),
        );
      },
    );
  }
}
