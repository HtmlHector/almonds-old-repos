// Optional: default penalty for unknown additives (strict mode)
import '../../../domain/entities/additive.dart';
import '../../source/harmful_additives.dart';

const int defaultUnknownAdditivePenalty = 3;

// Build a lookup map for fast search
final Map<String, Additive> additiveMap = {
  for (var a in additiveRiskList) a.id.toLowerCase(): a,
};

int getOffScore({
  required double calories,
  required double sugar,
  required double salt,
  required double saturatedFat,
  required double transFat,
  required double fiber,
  required double protein,
  required dynamic additivesRaw,
}) {
  // -------------------- Negative Points -------------------- //
  int caloriePoints() {
    if (calories <= 80) return 0;
    if (calories <= 160) return 2;
    if (calories <= 240) return 4;
    if (calories <= 320) return 6;
    if (calories <= 400) return 8;
    return 10;
  }

  int sugarPoints() {
    if (sugar <= 4) return 0;
    if (sugar <= 9) return 1;
    if (sugar <= 13.5) return 2;
    if (sugar <= 18) return 4;
    if (sugar <= 22.5) return 6;
    return 8;
  }

  int saltPoints() {
    if (salt <= 0.3) return 0;
    if (salt <= 0.6) return 1;
    if (salt <= 0.9) return 2;
    if (salt <= 1.2) return 4;
    if (salt <= 1.5) return 6;
    return 8;
  }

  int saturatedFatPoints() {
    if (saturatedFat <= 1) return 0;
    if (saturatedFat <= 2) return 1;
    if (saturatedFat <= 3) return 2;
    if (saturatedFat <= 4) return 4;
    if (saturatedFat <= 5) return 6;
    return 8;
  }

  int transFatPoints() => transFat > 0.1 ? 10 : 0;

  // -------------------- Positive Points -------------------- //
  int fiberPoints() {
    if (fiber <= 0.9) return 0;
    if (fiber <= 1.9) return 1;
    if (fiber <= 2.8) return 2;
    if (fiber <= 3.7) return 3;
    if (fiber <= 4.7) return 4;
    return 5;
  }

  int proteinPoints() {
    if (protein <= 4) return 0;
    if (protein <= 6) return 1;
    if (protein <= 8) return 2;
    if (protein <= 10) return 3;
    if (protein <= 12) return 4;
    return 5;
  }

  // -------------------- Additive Penalty -------------------- //
  int additivePenalty = 0;
  if (additivesRaw != null) {
    final List<String> additives = [];

    if (additivesRaw is List) {
      additives.addAll(additivesRaw.map((e) => e.toString().toLowerCase()));
    } else if (additivesRaw is String) {
      additives.addAll(
        additivesRaw.split(',').map((e) => e.trim().toLowerCase()),
      );
    }

    for (var a in additives) {
      final id = a.replaceAll(RegExp(r'^[a-z]{2}:'), '').trim();
      if (id.isEmpty) continue;
      if (additiveMap.containsKey(id)) {
        additivePenalty += additiveMap[id]!.penalty;
      } else {
        additivePenalty += defaultUnknownAdditivePenalty;
      }
    }

    // Optional: cap the score if high-risk additive present
    if (additivePenalty >= 8) {
      additivePenalty = 8; // max penalty from additives
    }
  }

  // -------------------- Raw Score -------------------- //
  int negativePoints =
      caloriePoints() +
      sugarPoints() +
      saltPoints() +
      saturatedFatPoints() +
      transFatPoints() +
      additivePenalty;

  int positivePoints = fiberPoints() + proteinPoints();

  int rawScore = negativePoints - positivePoints;

  // -------------------- Convert to 0–100 -------------------- //
  double score = 100 - (rawScore * 5);
  if (score > 100) score = 100;
  if (score < 0) score = 0;

  return score.round();
}
