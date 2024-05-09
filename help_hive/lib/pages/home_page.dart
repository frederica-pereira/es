import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';
import 'package:help_hive/widgets/opportunity_container.dart';
import '../model/user_data.dart';
import '../services/auth.dart';
import '../services/database.dart';
import '../widgets/drawer.dart';
import '../model/opportunity_data.dart';
import '../widgets/loading.dart';
import 'post_opportunities_page.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<UserData>? _userDataFuture;
  Future<List<OpportunityData>>? _opportunitiesDataFuture;

  @override
  void initState() {
    super.initState();
    _userDataFuture = AuthService().loadUserData();
    _opportunitiesDataFuture = DatabaseService(uid: 'none').getOpportunitiesData();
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
        actions: <Widget>[
          FutureBuilder<UserData>(
            future: _userDataFuture,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return snapshot.data!.getAccountType() == 'organization' ? IconButton(
                  icon: Icon(Icons.add, color: Theme.of(context).primaryColor),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PostOpportunitiesPage()),
                    );
                  },
                ) : Container();
              } else {
                return Container();
              }
            },
          ),
        ],
      ),
      drawer: FutureBuilder<UserData>(
        future: _userDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Drawer(child: Center(child: Loading()));
          } else if (snapshot.hasError) {
            return Drawer(child: Center(child: Text('Error: ${snapshot.error}')));
          } else {
            return snapshot.data != null
                ? MenuDrawer(userData: snapshot.data!)
                : Drawer(child: Center(child: Text('No user data available')));
          }
        },
      ),
      body: Container(
        color: Colors.white,
        // Adjust padding as needed
        child: FutureBuilder<UserData>(
          future: _userDataFuture,
          builder: (context, snapshot1) {
            if (snapshot1.connectionState == ConnectionState.waiting) {
              return Center(
                child: Loading(),
              );
            } else if (snapshot1.hasError) {
              return Center(
                child: Text('Error: ${snapshot1.error}'),
              );
            } else {
              return SingleChildScrollView(
                child: Container(
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: FutureBuilder<List<OpportunityData>>(
                    future: _opportunitiesDataFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: Loading(),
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
                              _text("Find Your Cause", TextAlign.left, 30, FontWeight.w600),
                              SizedBox(height: 10),
                              Image.asset(
                                "assets/volunteers.jpg",
                              ),
                              SizedBox(height: 10),
                            ] + snapshot.data!.map((opportunity) {
                              return OpportunityContainer(
                                op_id: opportunity.op_id,
                                title: opportunity.title,
                                dateTimeStart: opportunity.startDate,
                                dateTimeEnd: opportunity.endDate,
                                location: opportunity.location,
                                description: opportunity.description,
                              );
                            }).toList(),
                          ),
                        );
                      }
                    },
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}