/// Stores user's onboarding answers for personalization
class OnboardingState {
  String? whoShops; // "myself", "kids", "family"
  String? gender; // "man", "woman"
  String? priority; // "healthier", "energy", "eatout", "family"
  String? source;
  bool? usedOtherApps;
  Set<String> frustrations = {};
  Set<String> additivesToAvoid = {};
  Set<String> dietaryRestrictions = {};
  Set<String> allergies = {};
  bool emailUpdates = false;

  // New question fields
  String? whyHealthy;
  String? nutritionQuality;
  String? feelAfterEat;
  String? worryAboutFood;
  String? ultraProcessedFrequency;
  String? filterWater;
  String? heatInPlastic;
  String? buyCannedPlastic;
  List<String> symptoms = [];
  String? foodConfidence;
  String? understandFood;
  String? checkLabels;
  String? easyHealthy;
  String? healthyHard;
  String? careAbout;
  String? usedScanningApps;

  // Helper methods for personalization
  String get genderText {
    if (gender == "man") return "men";
    if (gender == "woman") return "women";
    return "people";
  }

  String get whoText {
    if (whoShops == "myself") return "you";
    if (whoShops == "kids") return "your kids";
    if (whoShops == "family") return "your family";
    return "you";
  }

  String get priorityText {
    switch (priority) {
      case "healthier":
        return "eat and live healthier";
      case "energy":
        return "boost your energy and mood";
      case "eatout":
        return "eat out without second-guessing";
      case "family":
        return "feel confident about what you feed your family";
      default:
        return "make healthier choices";
    }
  }
}