import 'package:flutter/material.dart';
import 'package:park_share/parking_map.dart';
import 'package:park_share/post_ad_main.dart';
import 'package:park_share/account_details.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "PARK IT",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: DashboardWidget(),
    );
  }
}

class DashboardWidget extends StatefulWidget {
  const DashboardWidget({Key? key}) : super(key: key);

  @override
  _DashboardWidgetState createState() => _DashboardWidgetState();
}

class _DashboardWidgetState extends State<DashboardWidget> {
  int _selectedIndex = 0;
  String space = "          ";
  String userName = "user";

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(30.0, 30.0, 30.0, 10.0),
      children: [
        Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(20.0),
            child: Text("Welcome " + userName + "!",
                style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold))),
        Card(
          child: ListTile(
            leading: Icon(
              Icons.search,
              color: Colors.blue,
            ),
            title: Text("          Search parking"),
            onTap: () {
              _selectedIndex = 0;
              _onItemTapped(_selectedIndex);
            },
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(
              Icons.add_circle_outline,
              color: Colors.amber,
            ),
            title: Text("          Post Ad"),
            onTap: () {
              _selectedIndex = 1;
              _onItemTapped(_selectedIndex);
            },
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(
              Icons.person,
              color: Colors.grey,
            ),
            title: Text("          My Profile"),
            onTap: () {
              _selectedIndex = 2;
              _onItemTapped(_selectedIndex);
            },
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(
              Icons.logout,
              color: Colors.redAccent,
            ),
            title: Text("          Logout"),
            onTap: () {
              _selectedIndex = 4;
              _onItemTapped(_selectedIndex);
            },
          ),
        ),
      ],
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (index == 0) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ParkingMapPage(),
          ),
        );
      }
      if (index == 1) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PostAdMainPage(),
          ),
        );
      }

      if (index == 2) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AccountDetailsPage(),
          ),
        );
      }

      if (index == 3) {}

      // this takes you to the homepage
      // Navigator.popUntil(context, ((route) => route.isFirst));
    });
  }
}
