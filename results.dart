/*
Results page: displays the generated recipes sorted by match percentage.
Tapping a recipe opens the details page (ingredients + steps).
 */
import 'package:flutter/material.dart';
import 'recipe.dart';

class ResultsPage extends StatelessWidget {
  const ResultsPage({required this.recipes, required this.selected, super.key});
  final List<Recipe> recipes;
  final Set<String> selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Meals'), centerTitle: true),
      body: recipes.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  'No recipes found 😕\nTry adding more ingredients, a longer cooking time, or allow missing ingredients.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18.0),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12.0),
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                Recipe r = recipes[index];
                int match = r.getMatchPercent(selected);
                return Card(
                  child: ListTile(
                    leading: Text(r.emoji, style: const TextStyle(fontSize: 32.0)),
                    title: Text(r.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${r.mealType} • ${r.minutes} min • $match% match'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16.0),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                RecipeDetailPage(recipe: r, selected: selected)),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

class RecipeDetailPage extends StatelessWidget {
  const RecipeDetailPage({required this.recipe, required this.selected, super.key});
  final Recipe recipe;
  final Set<String> selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name), centerTitle: true),
      body: ListView(padding: const EdgeInsets.all(16.0), children: [
        Center(child: Text(recipe.emoji, style: const TextStyle(fontSize: 70.0))),
        Center(
          child: Text('${recipe.mealType} • ${recipe.minutes} minutes',
              style: const TextStyle(fontSize: 18.0)),
        ),
        const SizedBox(height: 20.0),
        const Text('Ingredients', style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold)),
        ...recipe.ingredients.map((i) {
          bool have = selected.contains(i);
          return ListTile(
            dense: true,
            leading: Icon(have ? Icons.check_circle : Icons.cancel,
                color: have ? Colors.green : Colors.red),
            title: Text(have ? i : '$i (missing)'),
          );
        }),
        const SizedBox(height: 20.0),
        const Text('Steps', style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8.0),
        ...List.generate(recipe.steps.length, (index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Text('${index + 1}. ${recipe.steps[index]}',
                style: const TextStyle(fontSize: 17.0)),
          );
        }),
      ]),
    );
  }
}
