import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:room_4/my_home_page.dart';
import 'providers/counter_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        // Later you can add more providers here
      ],
      child: const MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
const MyApp({super.key});
@override
Widget build(BuildContext context) {
return const MaterialApp(
home: MyHomePage(),
);
}
}
