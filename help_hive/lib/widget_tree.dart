import 'package:help_hive/pages/home_page.dart';
import 'package:help_hive/services/auth.dart';
import 'package:help_hive/pages/auth_page.dart';
import 'package:help_hive/pages/test_page.dart';
import 'package:flutter/material.dart';

class WidgetTree extends StatelessWidget {
  WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return _streamBuilder();
  }
}

Widget _streamBuilder(){
  return StreamBuilder(
    stream: Auth().authStateChanges,
    builder: (context, snapshot) {
      if (snapshot.hasData){
        return HomePage();
      } else {
        return AuthPage();
      }
    },
  );
}
