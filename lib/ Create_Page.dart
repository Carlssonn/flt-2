import 'package:flutter/material.dart';

class CreatePage extends StatefulWidget {
  final String? initialName;

  const CreatePage({super.key, this.initialName});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _save() {
    Navigator.pop(context, controller.text);
  }

  void _cancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: controller),
            ElevatedButton(onPressed: _save, child: Text('Сохранить')),
            TextButton(onPressed: _cancel, child: Text('Отмена')),
          ],
        ),
      ),
    );
  }
}
