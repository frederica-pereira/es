import 'package:flutter/material.dart';
import 'package:help_hive/constants.dart';
import '../model/application_data.dart';
import '../model/user_data.dart';
import '../services/database.dart';
import '../widgets/drawer.dart';
import '../services/auth.dart';
import '../widgets/loading.dart';
import '../widgets/application_container.dart';
import '../model/opportunity_data.dart';

class SeeApplicationsVolPage extends StatefulWidget {
  SeeApplicationsVolPage({Key? key}) : super(key: key);

  @override
  _SeeApplicationsVolPageState createState() => _SeeApplicationsVolPageState();
}

class _SeeApplicationsVolPageState extends State<SeeApplicationsVolPage> {
  Future<UserData>? _userDataFuture;
  Future<List<ApplicationData>>? _applicationsDataFuture;
  Future<List<OpportunityData>>? _opportunitiesDataFuture;

  @override
  void initState() {
    super.initState();
    _userDataFuture = AuthService().loadUserData();
    // Fetch applications and opportunities data based on the authenticated user ID
    _userDataFuture!.then((userData) {
      setState(() {
        _applicationsDataFuture = DatabaseService(uid: userData.uid).getApplicationDataForUser(userData.uid);
        _opportunitiesDataFuture = DatabaseService(uid: userData.uid).getOpportunitiesData();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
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
        child: FutureBuilder<UserData>(
          future: _userDataFuture,
          builder: (context, snapshot1) {
            if (snapshot1.connectionState == ConnectionState.waiting) {
              return Center(child: Loading());
            } else if (snapshot1.hasError) {
              return Center(child: Text('Error: ${snapshot1.error}'));
            } else {
              final userData = snapshot1.data!;
              return FutureBuilder<List<OpportunityData>>(
                future: _opportunitiesDataFuture,
                builder: (context, snapshot2) {
                  if (snapshot2.connectionState == ConnectionState.waiting) {
                    return Center(child: Loading());
                  } else if (snapshot2.hasError) {
                    return Center(child: Text('Error: ${snapshot2.error}'));
                  } else {
                    final opportunities = snapshot2.data!;
                    final userOpportunities = opportunities.where((op) => op.org_id == userData.uid).toList();
                    return FutureBuilder<List<ApplicationData>>(
                      future: _applicationsDataFuture,
                      builder: (context, snapshot3) {
                        if (snapshot3.connectionState == ConnectionState.waiting) {
                          return Center(child: Loading());
                        } else if (snapshot3.hasError) {
                          return Center(child: Text('Error: ${snapshot3.error}'));
                        } else {
                          final applications = snapshot3.data!;
                          final filteredApplications = applications.where((app) =>
                              userOpportunities.any((op) => op.op_id == app.op_id)).toList();
                          return SingleChildScrollView(
                            child: Container(
                              color: Colors.white,
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Applications',
                                    style: TextStyle(
                                      fontSize: 30,
                                      color: textColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  if (filteredApplications.isEmpty)
                                    Center(
                                      child: Text(
                                        "You haven't sent out any applications yet",
                                        style: TextStyle(fontSize: 20, color: textColor),
                                      ),
                                    )
                                  else
                                    ...filteredApplications.map((application) {
                                      final opportunity = userOpportunities.firstWhere(
                                              (op) => op.op_id == application.op_id);
                                      return ApplicationContainer(
                                        ap_id: application.ap_id,
                                        op_id: application.op_id,
                                        opportunityTitle: opportunity.title,
                                        name: application.name,
                                        age: application.age,
                                        skills: application.skills,
                                        motivation: application.motivation,
                                        accepted: application.accepted,
                                        accountType: userData.getAccountType(),
                                      );
                                    }).toList(),
                                ],
                              ),
                            ),
                          );
                        }
                      },
                    );
                  }
                },
              );
            }
          },
        ),
      ),
    );
  }
}