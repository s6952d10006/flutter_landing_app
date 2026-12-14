import 'package:material_ui/material_ui.dart';

import 'view/a01_page_ui.dart';
import 'view/a02_page_ui.dart';
import 'view/b01_page_ui.dart';
import 'view/b02_page_ui.dart';
import 'view/b03_page_ui.dart';
import 'view/home_ui.dart';
import 'widgets/landing.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Landing App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins',
      ),
      home: const HomeUI(),
      routes: {
        '/a': (_) => const A01PageUI(),
        '/a/login': (_) => const A02PageUI(),
        '/b': (_) => const B01PageUI(),
        '/b/login': (_) => const B02PageUI(),
        '/b/register': (_) => const B03PageUI(),
      },
    );
  }
}
