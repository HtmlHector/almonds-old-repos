import 'package:almonds/features/product/domain/providers/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductScore extends StatefulWidget {
  ProductScore(this.score, {super.key, this.isLarge = false});

  int score;
  bool isLarge;

  @override
  State<ProductScore> createState() => _ProductScoreState();
}

class _ProductScoreState extends State<ProductScore> {
  @override
  void initState() {
    super.initState();

    final viewModel = context.read<ProductProvider>();
    viewModel.getScoreColor(widget.score);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductProvider>();
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: viewModel.scoreLabelProfile.selectedColor['background'],
            border: Border.all(
              width: 1.5,
              color: viewModel.scoreLabelProfile.selectedColor['background'],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "${widget.score}/100",
            style: TextStyle(
              fontSize: 14,
              color: viewModel.scoreLabelProfile.selectedColor['text'],
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(width: 6),
        Text(
          viewModel.scoreLabelProfile.scoreType.description,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: viewModel.scoreLabelProfile.selectedColor['text'],
          ),
        ),
      ],
    );
  }
}
