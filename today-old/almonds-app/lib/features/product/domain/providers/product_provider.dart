import 'package:almonds/features/product/data/repositories/product_repository.dart';
import 'package:almonds/features/scanner/domain/entities/product.dart';
import 'package:flutter/cupertino.dart';

import '../../../../constants/colors/score_colors.dart';
import '../entities/score_label_profile.dart';
import '../entities/score_type.dart';

class ProductProvider extends ChangeNotifier {
  Product? product;
  ProductRepository repository = ProductRepository();
  ScoreColors scoreColors = ScoreColors();
  ScoreLabelProfile scoreLabelProfile = ScoreLabelProfile();

  void getImage() {}

  // Gets the color regarding the score of a product
  void getScoreColor(int score) {
    if (score >= 91) {
      scoreLabelProfile.scoreType = ScoreType.EXCELLENT;
      scoreLabelProfile.selectedColor.addAll(scoreColors.excellent);
      return;
    }

    if (score >= 76) {
      scoreLabelProfile.scoreType = ScoreType.GOOD;
      scoreLabelProfile.selectedColor.addAll(scoreColors.good);
      return;
    }

    if (score >= 51) {
      scoreLabelProfile.scoreType = ScoreType.FAIR;
      scoreLabelProfile.selectedColor.addAll(scoreColors.fair);
      return;
    }

    if (score >= 26) {
      scoreLabelProfile.scoreType = ScoreType.POOR;
      scoreLabelProfile.selectedColor.addAll(scoreColors.poor);
      return;
    }

    if (score < 26) {
      scoreLabelProfile.scoreType = ScoreType.VERYPOOR;
      scoreLabelProfile.selectedColor.addAll(scoreColors.veryPoor);
      return;
    }
  }
}
