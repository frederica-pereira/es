import 'package:help_hive/services/auth.dart';
import 'package:help_hive/pages/auth_page.dart';
import 'package:help_hive/pages/home_page.dart';
import 'package:flutter/material.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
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

class _WidgetTreeState extends State<WidgetTree> {
  @override
  Widget build(BuildContext context) {
    return _streamBuilder();
  }
}
