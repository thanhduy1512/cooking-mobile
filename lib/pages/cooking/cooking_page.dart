import 'package:flutter/material.dart';
import '../../models/recipe.dart';
import '../../data/mock_recipes.dart';
import 'widgets/checklist_phase.dart';
import 'widgets/steps_phase.dart';
import 'widgets/completed_phase.dart';

enum CookingPhase { tools, ingredients, steps, completed }

class CookingPage extends StatefulWidget {
  final String? selectedRecipeId;
  final VoidCallback? onRecipeCleared;
  
  const CookingPage({super.key, this.selectedRecipeId, this.onRecipeCleared});

  @override
  State<CookingPage> createState() => _CookingPageState();
}

class _CookingPageState extends State<CookingPage> {
  CookingSession? _session;
  CookingPhase _currentPhase = CookingPhase.tools;

  @override
  void initState() {
    super.initState();
    if (widget.selectedRecipeId != null && mockRecipes.containsKey(widget.selectedRecipeId)) {
      _initializeSession(mockRecipes[widget.selectedRecipeId]!);
    }
  }

  @override
  void didUpdateWidget(CookingPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedRecipeId != oldWidget.selectedRecipeId && 
        widget.selectedRecipeId != null && 
        mockRecipes.containsKey(widget.selectedRecipeId)) {
      _initializeSession(mockRecipes[widget.selectedRecipeId]!);
    }
  }

  void _initializeSession(Recipe recipe) {
    setState(() {
      _session = CookingSession(
        recipe: recipe,
        tools: recipe.tools.map((tool) => CheckableItem(id: tool, label: tool)).toList(),
        ingredients: recipe.ingredients.map((ing) {
          String label = ing.notes != null 
              ? '${ing.name} (${ing.notes})'
              : ing.name;
          return CheckableItem(id: ing.id, label: label);
        }).toList(),
      );
      _currentPhase = CookingPhase.tools;
    });
  }

  void _nextPhase() {
    setState(() {
      switch (_currentPhase) {
        case CookingPhase.tools:
          _currentPhase = CookingPhase.ingredients;
          break;
        case CookingPhase.ingredients:
          _currentPhase = CookingPhase.steps;
          break;
        case CookingPhase.steps:
          _currentPhase = CookingPhase.completed;
          break;
        case CookingPhase.completed:
          break;
      }
    });
  }


  void _startNextStep() {
    if (_session == null || _session!.currentStepIndex >= _session!.recipe.steps.length) {
      _nextPhase();
      return;
    }
    
    setState(() {
      _session!.currentStepIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_session == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Cooking Mode'),
          elevation: 0,
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.restaurant_menu, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'No active cooking session',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              SizedBox(height: 8),
              Text(
                'Start cooking a recipe to see guided mode',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    Widget content;
    switch (_currentPhase) {
      case CookingPhase.tools:
      case CookingPhase.ingredients:
        content = ChecklistPhase(
          key: ValueKey(_currentPhase),
          items: _currentPhase == CookingPhase.tools 
              ? _session!.tools 
              : _session!.ingredients,
          isToolsPhase: _currentPhase == CookingPhase.tools,
          onNext: _nextPhase,
        );
        break;
      case CookingPhase.steps:
        content = StepsPhase(
          steps: _session!.recipe.steps,
          currentStepIndex: _session!.currentStepIndex,
          onNextStep: _startNextStep,
        );
        break;
      case CookingPhase.completed:
        content = CompletedPhase(
          recipe: _session!.recipe,
          currentStepIndex: _session!.currentStepIndex,
          tools: _session!.tools,
          ingredients: _session!.ingredients,
          onBackToHome: () {
            setState(() {
              _session = null;
              _currentPhase = CookingPhase.tools;
            });
            widget.onRecipeCleared?.call();
          },
        );
        break;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_session!.recipe.title),
        elevation: 0,
      ),
      body: content,
    );
  }
}

