import 'package:flutter/material.dart';

class SimpleAgendaHome extends StatefulWidget {
  const SimpleAgendaHome({super.key, required this.title});

  final String title;

  @override
  State<SimpleAgendaHome> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<SimpleAgendaHome> {
  void buttonHandler() {
    //https://docs.flutter.dev/cookbook/design/snackbars
    const snackBar = SnackBar(content: Text('Contact saved'));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    final outlineInputBorder = UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.black),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Center(child: Text(widget.title)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              width: 250,
              child: TextField(
                obscureText: false,
                decoration: InputDecoration(
                  enabledBorder: outlineInputBorder,
                  focusedBorder: outlineInputBorder,
                  labelText: 'Name',
                ),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: 250,
              child: TextField(
                obscureText: false,
                decoration: InputDecoration(
                  enabledBorder: outlineInputBorder,
                  focusedBorder: outlineInputBorder,
                  labelText: 'Phone',
                ),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: 250,
              child: TextField(
                obscureText: false,
                decoration: InputDecoration(
                  enabledBorder: outlineInputBorder,
                  focusedBorder: outlineInputBorder,
                  labelText: 'email',
                ),
              ),
            ),
            SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: buttonHandler,
              icon: const Icon(Icons.save),
              label: const Text('Save contact'),
            ),
          ],
        ),
      ),
    );
  }
}
