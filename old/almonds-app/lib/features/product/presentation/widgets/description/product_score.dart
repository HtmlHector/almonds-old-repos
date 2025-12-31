import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/score_colors.dart';
import '../../../domain/viewmodel/product_viewmodel.dart';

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
    // getScoreLabel(widget.score);
    final viewModel = context.read<ProductViewModel>();
    viewModel.getScoreLabel(widget.score);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductViewModel>();
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: viewModel.scoreClassification.selectedColor['background'],
            border: Border.all(
              width: 1.5,
              color: viewModel.scoreClassification.selectedColor['background'],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "${widget.score}/100",
            style: TextStyle(
              fontSize: 14,
              color: viewModel.scoreClassification.selectedColor['text'],
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(width: 6),
        Text(
          viewModel.getScoreClassification(
            viewModel.scoreClassification.scoreType,
          ),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: viewModel.scoreClassification.selectedColor['text'],
          ),
        ),
      ],
    );
  }
}
