import 'package:flutter/material.dart';
import 'simple_agenda_home.dart';

class SimpleAgenda extends StatelessWidget {
  const SimpleAgenda({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const SimpleAgendaHome(title: 'Simple Agenda'),
    );
  }
}
