import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth.dart';
import '../constants.dart';
import '../widgets/loading.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  String? errorMessage = '';
  bool isLogin = true;
  bool loading = false;
  bool isPasswordObscured = true;

  final TextEditingController _emailTextController = TextEditingController();
  final TextEditingController _passwordTextController = TextEditingController();

  Future<void> signInWithEmailAndPassword() async {
    try {
      await Auth().signInWithEmailAndPassword(
          email: _emailTextController.text ,
          password: _passwordTextController.text
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.message;
        loading = false;
      });

    }
  }

  Future<void> createUserWithEmailAndPassword() async {
    try {
      await Auth().createUserWithEmailAndPassword(
          email: _emailTextController.text,
          password: _passwordTextController.text
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = "e.message";
        loading = false;
      });

    }
  }

  Widget _logo() {
    return Image.asset(
        'assets/help_hive_logo.jpg',
        width: 260,
    );
  }

  Widget _title(){
    return Align(
        alignment: Alignment.topLeft,
        child:Wrap(
            children:[
              Text(
                  isLogin ? 'Sign in' : 'Register',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  )
              ),
            ]
        )
    );
  }

  Widget _entryField(
    String title,
    TextEditingController controller,
  ) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: title,
        labelStyle: TextStyle(
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }

  Widget _passwordEntryField(
      String title,
      TextEditingController controller,
      ) {
    return TextField(
      controller: controller,
      obscureText: isPasswordObscured,
      decoration: InputDecoration(
        labelText: title,
        labelStyle: TextStyle(
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            // Change the icon based on whether the password is currently obscured
            isPasswordObscured ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            // Change the value of _isPasswordObscured when the button is pressed
            setState(() {
              isPasswordObscured = !isPasswordObscured;
            });
          },
        ),
      ),
    );
  }


  Widget _errorMessage() {
    return Text(errorMessage == '' ? '' : '${errorMessage}');
  }

  Widget _submitButton() {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            shadowColor: primaryColor,
            elevation: 5,
            padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)
            )
        ),
        onPressed: () {
          setState(() {
            loading = true;
          });
          if (isLogin) {
            signInWithEmailAndPassword();
          } else {
            createUserWithEmailAndPassword();
          }
        },
        child: Text(
            isLogin ? 'Sign In' : 'Sign Up',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            )
        ),
      ),
    );
  }

  Widget _forgotPasswordButton(){
    return TextButton(
      onPressed: () {},
      child: Text(
          'Forgot Password?',
          style: TextStyle(
            color: textColor,
            fontSize: 16,
          )
      ),
    );
  }

  Widget _changeIsLoginButton(){
    return TextButton(
      onPressed: () {
        setState(() {
          isLogin = !isLogin;
        });
      },
      child: Text(
          isLogin ? 'Sign Up' : 'Login instead',
          style: TextStyle(
            color: primaryColor,
            fontSize: 16,
          )
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return loading ? Loading() : Scaffold(
      appBar: null,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(45, 20, 45, 20),
        child: Center(
          child: SingleChildScrollView(
            reverse: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _logo(),
                _title(),
                SizedBox(height: 10),
                _entryField("Email", _emailTextController),
                _passwordEntryField("Password", _passwordTextController),
                SizedBox(height: 20),
                _errorMessage(),
                _submitButton(),
                SizedBox(height: 20),
                isLogin ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _forgotPasswordButton(),
                    _changeIsLoginButton()
                  ]
                ) : _changeIsLoginButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
