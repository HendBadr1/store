import 'package:flutter/material.dart';

class EditFieldScreen extends StatefulWidget {
  final String title;
  final String initialValue;
  final Function(String) onSave;
  const EditFieldScreen({
    super.key,
    required this.title,
    required this.initialValue,
    required this.onSave,
  });

  @override
  State<EditFieldScreen> createState() => _EditFieldScreenState();
}

class _EditFieldScreenState extends State<EditFieldScreen> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit ${widget.title}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () {

              widget.onSave(controller.text.trim());
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: widget.title,
          ),
          autofocus: true,
        ),
      ),
    );
  }
}
