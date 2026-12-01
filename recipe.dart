import 'package:flutter/material.dart';

// Recipe class: holds the recipe data and calculates how well it matches
// the ingredients that the user has in the fridge.
class Recipe {
  String name;
  String mealType; // Breakfast, Lunch, Dinner or Snack
  int minutes; // cooking time
  String emoji;
  List<String> ingredients;
  List<String> steps;

  Recipe(this.name, this.mealType, this.minutes, this.emoji, this.ingredients,
      this.steps);

  // returns the ingredients that the user does not have
  List<String> getMissing(Set<String> selected) {
    return ingredients.where((i) => !selected.contains(i)).toList();
  }

  // returns the percentage of recipe ingredients that the user has
  int getMatchPercent(Set<String> selected) {
    int have = ingredients.length - getMissing(selected).length;
    return (have * 100 / ingredients.length).round();
  }
}

// a constant list of recipes. Salt, oil, pepper and water are assumed available.
List<Recipe> recipes = [
  Recipe('Cheese Omelette', 'Breakfast', 10, '🍳', ['Eggs', 'Cheese', 'Butter'], [
    'Beat the eggs in a bowl.',
    'Melt the butter in a pan.',
    'Pour in the eggs and cook for 2 minutes.',
    'Add the cheese, fold, and serve.'
  ]),
  Recipe('Banana Pancakes', 'Breakfast', 15, '🥞', ['Banana', 'Eggs', 'Flour', 'Milk'], [
    'Mash the banana and mix with the eggs.',
    'Add flour and milk and whisk until smooth.',
    'Cook spoonfuls of batter on a hot pan until golden on both sides.'
  ]),
  Recipe('Tomato Pasta', 'Lunch', 25, '🍝', ['Pasta', 'Tomato', 'Garlic', 'Cheese'], [
    'Boil the pasta until tender.',
    'Fry the garlic, add chopped tomatoes and cook for 10 minutes.',
    'Mix with the pasta and top with cheese.'
  ]),
  Recipe('Chicken Rice Bowl', 'Dinner', 40, '🍗', ['Chicken', 'Rice', 'Onion', 'Carrot'], [
    'Cut the chicken, onion and carrot into small pieces.',
    'Fry the chicken and onion until golden.',
    'Add the carrot and rice with 2 cups of water.',
    'Cover and cook on low heat for 20 minutes.'
  ]),
  Recipe('Potato Wedges', 'Snack', 35, '🥔', ['Potato', 'Garlic'], [
    'Cut the potatoes into wedges.',
    'Mix with oil, salt and crushed garlic.',
    'Bake at 200°C for 30 minutes.'
  ]),
  Recipe('Tuna Sandwich', 'Lunch', 5, '🥪', ['Tuna', 'Bread', 'Tomato', 'Cheese'], [
    'Drain the tuna and mix with chopped tomato.',
    'Spread on the bread, add cheese, and close the sandwich.'
  ]),
  Recipe('Veggie Fried Rice', 'Dinner', 20, '🍚', ['Rice', 'Eggs', 'Carrot', 'Onion'], [
    'Use cooked rice, ideally from the day before.',
    'Fry the onion and carrot, then add the eggs and scramble.',
    'Add the rice and stir for 5 minutes.'
  ]),
  Recipe('Yogurt Fruit Cup', 'Snack', 5, '🍓', ['Yogurt', 'Banana', 'Honey'], [
    'Slice the banana into a cup.',
    'Add the yogurt and drizzle with honey.'
  ]),
];

const List<String> mealTypes = ['Any', 'Breakfast', 'Lunch', 'Dinner', 'Snack'];

// collects all the ingredients from all recipes (sorted) to build the chips
List<String> getAllIngredients() {
  final Set<String> all = {};
  for (Recipe r in recipes) {
    all.addAll(r.ingredients);
  }
  return all.toList()..sort();
}

// dropdown to select the meal type. Returns the selection through updateMealType
class MealTypeDropdown extends StatelessWidget {
  const MealTypeDropdown({required this.updateMealType, super.key});
  final Function(String) updateMealType;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      width: 210.0,
      initialSelection: mealTypes.first,
      onSelected: (value) {
        if (value != null) updateMealType(value);
      },
      dropdownMenuEntries: mealTypes
          .map((m) => DropdownMenuEntry<String>(value: m, label: m))
          .toList(),
    );
  }
}

// radio group to select the maximum cooking time (15, 30 or 60 minutes)
class TimeWidget extends StatelessWidget {
  const TimeWidget({required this.maxTime, required this.updateTime, super.key});
  final int maxTime;
  final Function(int) updateTime;

  @override
  Widget build(BuildContext context) {
    final List<int> options = [15, 30, 60];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: options.map((t) {
        return Row(children: [
          Radio<int>(
            value: t,
            groupValue: maxTime, // all radio buttons share the same variable
            onChanged: (val) => updateTime(val as int),
          ),
          Text('$t min', style: const TextStyle(fontSize: 16.0)),
        ]);
      }).toList(),
    );
  }
}
