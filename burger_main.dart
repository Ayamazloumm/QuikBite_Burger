import 'dart:math';

/// All the business logic of the app lives here:
/// price, discount, calories, allergens, random order.
class BurgerOrder {
  // ---------- current selection ----------
  String bread = 'White';
  String meat = 'Beef';
  Set<String> extras = {};
  int spiceLevel = 2; // 0..5
  String drink = 'None';

  // ---------- constant menu data ----------
  static const double basePrice = 5.0; // price of the bun/base
  static const double discountThreshold = 12.0;
  static const double discountRate = 0.10;

  static const Map<String, double> breadPrices = {
    'White': 0,
    'Wheat': 0.5,
    'Sesame': 0.75,
    'Gluten-Free': 1.5,
  };

  static const Map<String, double> meatPrices = {
    'Beef': 4.0,
    'Chicken': 3.5,
    'Veggie': 3.0,
  };

  static const Map<String, double> extraPrices = {
    'Cheese': 1.0,
    'Bacon': 1.5,
    'Lettuce': 0.5,
    'Tomato': 0.5,
    'Jalapeños': 0.5,
  };

  static const Map<String, double> drinkPrices = {
    'None': 0,
    'Cola': 1.5,
    'Water': 1.0,
    'Juice': 2.0,
  };

  static const Map<String, int> breadCalories = {
    'White': 150,
    'Wheat': 140,
    'Sesame': 165,
    'Gluten-Free': 130,
  };

  static const Map<String, int> meatCalories = {
    'Beef': 250,
    'Chicken': 200,
    'Veggie': 150,
  };

  static const Map<String, int> drinkCalories = {
    'None': 0,
    'Cola': 140,
    'Water': 0,
    'Juice': 110,
  };

  static const int caloriesPerExtra = 40;
  static const int caloriesPerSpiceLevel = 5;

  static const List<String> spiceLabels = [
    'None',
    'Mild',
    'Medium',
    'Hot',
    'Very Hot',
    'Extreme',
  ];

  // ---------- price ----------
  double get subtotal {
    double total = basePrice;
    total += breadPrices[bread]!;
    total += meatPrices[meat]!;
    total += extras.fold(0.0, (sum, e) => sum + extraPrices[e]!);
    total += drinkPrices[drink]!;
    return total;
  }

  bool get hasDiscount => subtotal > discountThreshold;

  double get discountAmount => hasDiscount ? subtotal * discountRate : 0;

  double get totalPrice => subtotal - discountAmount;

  // ---------- calories ----------
  int get totalCalories {
    int cal = breadCalories[bread]!;
    cal += meatCalories[meat]!;
    cal += extras.length * caloriesPerExtra;
    cal += spiceLevel * caloriesPerSpiceLevel;
    cal += drinkCalories[drink]!;
    return cal;
  }

  // ---------- allergens ----------
  List<String> get allergens {
    final List<String> a = [];
    if (bread != 'Gluten-Free') a.add('Gluten');
    if (bread == 'Sesame') a.add('Sesame');
    if (extras.contains('Cheese')) a.add('Dairy');
    if (extras.contains('Bacon')) a.add('Pork');
    return a;
  }

  bool get containsPork => extras.contains('Bacon');

  String get spiceLabel => spiceLabels[spiceLevel];

  // ---------- actions ----------
  void randomize() {
    final r = Random();
    bread = breadPrices.keys.elementAt(r.nextInt(breadPrices.length));
    meat = meatPrices.keys.elementAt(r.nextInt(meatPrices.length));
    drink = drinkPrices.keys.elementAt(r.nextInt(drinkPrices.length));
    spiceLevel = r.nextInt(spiceLabels.length);
    extras = extraPrices.keys.where((_) => r.nextBool()).toSet();
  }

  void reset() {
    bread = 'White';
    meat = 'Beef';
    extras = {};
    spiceLevel = 2;
    drink = 'None';
  }

  String get summary {
    final ex = extras.isEmpty ? 'None' : extras.join(', ');
    return 'Bread: $bread\n'
        'Meat: $meat\n'
        'Extras: $ex\n'
        'Spice: $spiceLabel\n'
        'Drink: $drink\n'
        'Calories: $totalCalories cal';
  }
}
