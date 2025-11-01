import 'package:flutter/material.dart';
import '../../../models/recipe.dart';

class ChecklistPhase extends StatefulWidget {
  final List<CheckableItem> items;
  final bool isToolsPhase;
  final VoidCallback onNext;

  const ChecklistPhase({
    super.key,
    required this.items,
    required this.isToolsPhase,
    required this.onNext,
  });

  @override
  State<ChecklistPhase> createState() => _ChecklistPhaseState();
}

class _ChecklistPhaseState extends State<ChecklistPhase> {
  
  bool get _canProceed => widget.items.every((item) => item.isChecked);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.isToolsPhase 
                      ? 'Prepare Your Tools' 
                      : 'Gather Ingredients',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    final allChecked = widget.items.every((item) => item.isChecked);
                    for (var item in widget.items) {
                      item.isChecked = !allChecked;
                    }
                  });
                },
                child: Text(widget.items.every((item) => item.isChecked) ? 'Uncheck All' : 'Check All'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              final item = widget.items[index];
              return ListTile(
                leading: Checkbox(
                  value: item.isChecked,
                  onChanged: (checked) {
                    setState(() {
                      item.isChecked = checked ?? false;
                    });
                  },
                ),
                title: Text(item.label),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _editItem(context, widget.items, index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        setState(() {
                          widget.items.removeAt(index);
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            border: Border(
              top: BorderSide(color: Colors.grey.shade300),
            ),
          ),
          child: Column(
            children: [
              OutlinedButton.icon(
                onPressed: () => _addCustomItem(context, widget.items),
                icon: const Icon(Icons.add),
                label: const Text('Add Custom Item'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 44),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _canProceed ? widget.onNext : null,
                  child: const Text('Next'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  void _addCustomItem(BuildContext context, List<CheckableItem> items) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Custom Item'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter item name',
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  items.add(CheckableItem(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    label: controller.text.trim(),
                  ));
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
  
  void _editItem(BuildContext context, List<CheckableItem> items, int index) {
    final controller = TextEditingController(text: items[index].label);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Item'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter item name',
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  items[index].label = controller.text.trim();
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

