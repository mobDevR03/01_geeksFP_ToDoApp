// ignore_for_file: use_key_in_widget_constructors, file_names

import 'package:flutter/material.dart';

class AddPage extends StatefulWidget {
  final String? initialText;
  const AddPage({super.key, this.initialText});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final textcontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialText != null) {
      textcontroller.text = widget.initialText!;
    }
  }

  void popToHomePage(BuildContext context) {
    debugPrint('POP: ${textcontroller.text.trim()}');
    Navigator.of(context).pop(textcontroller.text.trim());
  }

  void save() {
    final text = textcontroller.text.trim();

    if (text.isEmpty) return;
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = (widget.initialText != null);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(isEdit ? 'Edit task' : 'Add task'),
        actions: [
          TextButton(
            onPressed: save, 
            child: const Text('Save'),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        
        child: Column(
          children: [
            
            TextField(
              controller: textcontroller,
              maxLines: 3,
              maxLength: 60,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'What do you need to do?'
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => save(),
            ),

            const SizedBox(height: 12),

            Text(
              ' To illustrate, "go to the gym", "purchase groceries".',
              style: Theme.of(context).textTheme.bodySmall,
            ),

            Spacer(),

            if(isEdit) ...[
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context, '__delete__'), 
                icon: const Icon(Icons.delete_outline),
                label: const Text('Remove task'),
              ),
            ]
          ],
        )
      ),
    );
  }

  @override
  void didUpdateWidget(covariant AddPage oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  void deactivate() {
    super.deactivate();
  }

  @override
  void dispose() {
    super.dispose();
    textcontroller.dispose();
  }
}
