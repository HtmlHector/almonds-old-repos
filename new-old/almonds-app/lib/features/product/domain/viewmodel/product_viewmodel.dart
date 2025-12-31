import 'package:flutter/cupertino.dart';

import '../entities/score/score_color.dart';
import '../entities/score/score_type.dart';

class ProductViewModel extends ChangeNotifier {
  // Build lists of positive and negative nutrients
  List<Widget> positiveNutrients = [];
  List<Widget> negativeNutrients = [];

  // Score Colors Information
  ScoreColor scoreColors = ScoreColor();
  ScoreLabelProfile scoreLabelProfile = ScoreLabelProfile();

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

class ScoreLabelProfile {
  ScoreType scoreType = ScoreType.EXCELLENT;
  Map<String, dynamic> selectedColor = {};
}
