import 'package:flutter/material.dart';
import '../../../models/recipe.dart';

class CompletedPhase extends StatelessWidget {
  final Recipe recipe;
  final int currentStepIndex;
  final List<CheckableItem> tools;
  final List<CheckableItem> ingredients;
  final VoidCallback onBackToHome;

  const CompletedPhase({
    super.key,
    required this.recipe,
    required this.currentStepIndex,
    required this.tools,
    required this.ingredients,
    required this.onBackToHome,
  });

  @override
  Widget build(BuildContext context) {
    final totalSteps = recipe.steps.length;
    final completedSteps = currentStepIndex >= totalSteps ? totalSteps : totalSteps;
    final totalTime = recipe.totalTimeMinutes;
    
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            Icon(
              Icons.check_circle,
              size: 80,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'Congratulations!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'You completed ${recipe.title}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 32),
            _buildSummaryCard(
              context,
              'Summary',
              [
                'Servings: ${recipe.servings}',
                'Total Time: $totalTime minutes',
                'Steps Completed: $completedSteps of $totalSteps',
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryCard(
              context,
              'Tools Used',
              tools.map((t) => t.label).toList(),
            ),
            const SizedBox(height: 16),
            _buildSummaryCard(
              context,
              'Ingredients Used',
              ingredients.map((i) => i.label).toList(),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onBackToHome,
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSummaryCard(BuildContext context, String title, List<String> items) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    size: 20,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

