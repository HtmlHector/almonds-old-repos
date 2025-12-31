class NutrientRule {
  final List<double> thresholds;
  final bool higherIsBetter;

  const NutrientRule({
    required this.thresholds,
    required this.higherIsBetter,
  });
}
