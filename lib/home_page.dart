import 'package:flt2/%20Create_Page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? name;

  Future<void> _openCreatePage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CreatePage(initialName: name)),
    );

    if (result != null && result is String) {
      setState(() {
        name = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (name != null)
              Text(' $name', style:  TextStyle(fontSize: 20)),
             SizedBox(height: 20),
            ElevatedButton(
              onPressed: _openCreatePage,
              child: Text(name == null ? 'Создать' : 'Изменить'),
            ),
          ],
        ),
      ),
    );
  }
}
