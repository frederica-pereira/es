import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';
import 'package:help_hive/widgets/opportunity_container.dart';
import '../model/user_data.dart';
import '../services/auth.dart';
import '../widgets/drawer.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<UserData>? _userDataFuture;

  @override
  void initState() {
    super.initState();
    _userDataFuture = AuthService().loadUserData();
  }

  Widget _text(String text, [TextAlign textAlign_ = TextAlign.center, double size = 20, FontWeight fw = FontWeight.normal, Color col_ = textColor]) {
    return Text(
      text,
      textAlign: textAlign_,
      style: TextStyle(
        fontSize: size,
        fontWeight: fw,
        color: col_,
        decoration: TextDecoration.none,
        fontFamily: 'Open Sans',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: primaryColor),
      ),
      drawer: MenuDrawer(),
      body: Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        // Adjust padding as needed
        child: FutureBuilder<UserData>(
          future: _userDataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            } else {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //header
                    _text("Find Your Cause", TextAlign.left, 30, FontWeight.w600),
                    SizedBox(height: 10),
                    Image.asset(
                      "assets/volunteers.jpg",
                    ),
                    OpportunityContainer(
                        title: "Test Opportunity",
                        dateTimeStart: DateTime(2024, 2, 24, 20),
                        dateTimeEnd: DateTime(2024,2,24,21),
                        location: "Porto, Portugal",
                        description: "This is a test",
                    ),
                    OpportunityContainer(
                      title: "Second Opportunity",
                      dateTimeStart: DateTime(2024, 8, 4, 10),
                      dateTimeEnd: DateTime(2024,8, 4, 12),
                      location: "Porto, Portugal",
                      description: "This is a test",
                    ),
                    OpportunityContainer(
                      title: "Third Opportunity",
                      dateTimeStart: DateTime(2024, 9, 2, 20),
                      dateTimeEnd: DateTime(2024, 9,2,22),
                      location: "Porto, Portugal",
                      description: "This is a test",
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}