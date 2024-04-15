import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:help_hive/widgets/selection_button.dart';
import '../services/auth.dart';
import '../constants.dart';
import '../widgets/loading.dart';
import '../widgets/action_button.dart';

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
  bool isVolunteer = true;

  final TextEditingController _nameTextController = TextEditingController();
  final TextEditingController _emailTextController = TextEditingController();
  final TextEditingController _passwordTextController = TextEditingController();
  final TextEditingController _confirmPasswordTextController = TextEditingController();

  Future<void> signInOnPressed() async {
    try {
      setState(() {
        loading = true;
      });
      await AuthService().signIn(
          email: _emailTextController.text ,
          password: _passwordTextController.text
      );
    } on Exception catch (e) {
      setState(() {
        errorMessage = e.toString();
        loading = false;
      });
    } finally {
      setState(() {
        loading = false;
        errorMessage = 'Problems with server connection';
      });
    }
    setState(() {
      errorMessage = 'Email or password is incorrect';
      loading = false;
    });
  }

  Future<void> RegisterOnPressed() async {
    if (_passwordTextController.text != _confirmPasswordTextController.text) {
      setState(() {
        errorMessage = 'Passwords do not match';
      });
      return;
    }
    try {
      setState(() {
        loading = true;
      });
      await AuthService().createUser(
          email: _emailTextController.text,
          password: _passwordTextController.text,
          name: _nameTextController.text,
          isVolunteer: isVolunteer,
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = e.toString();
        loading = false;
      });
    }
    finally {
      setState(() {
        loading = false;
        errorMessage = 'Problems with server connection';
      });
    }
    setState(() {
      errorMessage = 'Email is invalid';
      loading = false;
    });
  }

  void volunteerOptionPressed() {
    if (!isVolunteer) {
      setState(() {
        isVolunteer = true;
      });
    }
  }

  void organizationOptionPressed() {
    if (isVolunteer) {
      setState(() {
        isVolunteer = false;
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
                  isLogin ? 'Sign in' : 'Sign up',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                    fontFamily: 'Open Sans',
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
            isPasswordObscured ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() {
              isPasswordObscured = !isPasswordObscured;
            });
          },
        ),
      ),
    );
  }

  Widget _errorMessage() {
    return Container(
        alignment: Alignment.center,
        child: Text(
          errorMessage == '' ? '' : '${errorMessage}',
          style: TextStyle(
            color: primaryColor,
            fontSize: 16,
          ),
        )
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
          errorMessage = '';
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
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(45, 20, 45, 20),
            reverse: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(height: 20),
                isLogin ? _logo() : SizedBox(height: 0),
                _title(),
                SizedBox(height: 5),
                isLogin ? SizedBox(height: 0,) : _entryField("Name", _nameTextController),
                _entryField("Email", _emailTextController),
                _passwordEntryField(
                    "Password",
                    _passwordTextController
                ),
                isLogin ? SizedBox(height: 0,) : _passwordEntryField(
                    "Confirm Password",
                    _confirmPasswordTextController
                ),
                isLogin ? SizedBox(height: 15) : SizedBox(height: 50),
                isLogin ? SizedBox(height: 0,) : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SelectionButton(
                        text: 'I am a volunteer',
                        onPressed: volunteerOptionPressed,
                        isSelected: isVolunteer,
                    ),
                    SizedBox(width: 10),
                    SelectionButton(
                        text: 'I am looking for volunteers',
                        onPressed: organizationOptionPressed,
                        isSelected: !isVolunteer,
                    ),
                  ],
                ),
                isLogin ? SizedBox(height: 15) : SizedBox(height: 40),
                ActionButton(
                    text: isLogin ? 'Sign In' : 'Sign Up',
                    onPressed: isLogin ? signInOnPressed : RegisterOnPressed
                ),
                SizedBox(height: 15),
                _errorMessage(),
                SizedBox(height: 5),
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
