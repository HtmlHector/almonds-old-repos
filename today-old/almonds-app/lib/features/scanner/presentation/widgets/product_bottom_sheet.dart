import 'package:almonds/features/product/domain/providers/product_provider.dart';
import 'package:almonds/features/product/presentation/screens/product_screen.dart';
import 'package:almonds/features/scanner/domain/entities/datasource.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductBottomSheet extends StatefulWidget {
  const ProductBottomSheet({super.key, required this.product});

  final Product product;

  @override
  State<ProductBottomSheet> createState() => _ProductBottomSheetState();
}

class _ProductBottomSheetState extends State<ProductBottomSheet>
    with SingleTickerProviderStateMixin {
  final DraggableScrollableController _controller =
      DraggableScrollableController();

  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    ProductProvider provider = context.read<ProductProvider>();
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _slideAnimation =
        Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );
    _animationController.forward(); // <-- start animation
    provider.product = widget.product!;
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final minHeight = 230.0;
    final initialChildSize = minHeight / screenHeight;
    final provider = context.watch<ProductProvider>();

    return SlideTransition(
      position: _slideAnimation,
      child: DraggableScrollableSheet(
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
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: ProductScreen(
              scrollController: scrollController,
              product: provider.product!,
            ),
          );
        },
      ),
    );
  }
}
