import 'package:flutter/cupertino.dart';
import '../entities/score_colors.dart';
import '../entities/score_type.dart';

class ProductViewModel extends ChangeNotifier {
  // Build lists of positive and negative nutrients
  List<Widget> positiveNutrients = [];
  List<Widget> negativeNutrients = [];
  ScoreColors scoreColors = ScoreColors();
  ScoreClassification scoreClassification = ScoreClassification();

  void getScoreLabel(int score) {
    if (score >= 91) {
      scoreClassification.scoreType = ScoreType.EXCELLENT;
      scoreClassification.selectedColor.addAll(scoreColors.excellent);
      return;
    }

    if (score >= 76) {
      scoreClassification.scoreType = ScoreType.GOOD;
      scoreClassification.selectedColor.addAll(scoreColors.good);
      return;
    }

    if (score >= 51) {
      scoreClassification.scoreType = ScoreType.FAIR;
      scoreClassification.selectedColor.addAll(scoreColors.fair);
      return;
    }

    if (score >= 26) {
      scoreClassification.scoreType = ScoreType.POOR;
      scoreClassification.selectedColor.addAll(scoreColors.poor);
      return;
    }

    if (score < 26) {
      scoreClassification.scoreType = ScoreType.VERYPOOR;
      scoreClassification.selectedColor.addAll(scoreColors.veryPoor);
      return;
    }
  }

  String getScoreClassification(ScoreType scoreType) {
    if (scoreType == ScoreType.EXCELLENT) {
      return "Excellent";
    }
    if (scoreType == ScoreType.GOOD) {
      return "Good";
    }
    if (scoreType == ScoreType.FAIR) {
      return "Fair";
    }
    if (scoreType == ScoreType.POOR) {
      return "Poor";
    }
    if (scoreType == ScoreType.VERYPOOR) {
      return "Very Poor";
    }

    return "";
  }
}

class ScoreClassification {
  ScoreType scoreType = ScoreType.EXCELLENT;
  Map<String, dynamic> selectedColor = {};
}
