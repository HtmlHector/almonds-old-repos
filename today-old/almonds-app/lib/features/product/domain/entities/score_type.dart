// enum ScoreType { EXCELLENT("Excellent"), GOOD, FAIR, POOR, VERYPOOR }

enum ScoreType {
  EXCELLENT("Excellent"),
  GOOD("Good"),
  FAIR("Fair"),
  POOR("Poor"),
  VERYPOOR("Very Poor")
  ; // semicolon ends enum list

  final String description;

  const ScoreType(this.description); // constructor matches enum name
}
