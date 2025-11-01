class Recipe {
  final String id;
  final String title;
  final String description;
  final List<String> tools;
  final List<Ingredient> ingredients;
  final List<CookingStep> steps;
  final int totalTimeMinutes;
  final int servings;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.tools,
    required this.ingredients,
    required this.steps,
    required this.totalTimeMinutes,
    required this.servings,
  });
}

class Ingredient {
  final String id;
  final String name;
  final String amount;
  final String unit;
  final String? notes;

  Ingredient({
    required this.id,
    required this.name,
    required this.amount,
    required this.unit,
    this.notes,
  });
}

class CookingStep {
  final String id;
  final int stepNumber;
  final String instruction;
  final int? timeMinutes;

  CookingStep({
    required this.id,
    required this.stepNumber,
    required this.instruction,
    this.timeMinutes,
  });
}

class CheckableItem {
  final String id;
  String label;
  bool isChecked;
  
  CheckableItem({
    required this.id,
    required this.label,
    this.isChecked = false,
  });
}

class CookingSession {
  final Recipe recipe;
  List<CheckableItem> tools;
  List<CheckableItem> ingredients;
  int currentStepIndex;
  
  CookingSession({
    required this.recipe,
    required this.tools,
    required this.ingredients,
    this.currentStepIndex = 0,
  });
}
