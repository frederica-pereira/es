import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:help_hive/widget_tree.dart';
import 'firebase_options.dart';
import 'constants.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    runApp(const App());
  } catch (e) {
    print('Error initializing Firebase: $e');
  }
}

/*void main() {
  runApp(const App());
}*/

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Help Hive',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: primaryColor,
          secondary: secondaryColor,
          tertiary: textColor,
          background: bgColor,
        ),
      ),
      home: WidgetTree(),
    );
  }
}