class VolunteeringApplication extends StatelessWidget {
  const VolunteeringApplication({Key? key}) : super(key: key);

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
              children: [],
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
