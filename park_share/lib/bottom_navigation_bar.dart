import 'package:flutter/material.dart';
import 'Account_Management/account_details.dart';
import 'Account_Management/account_handler.dart';
import 'package:park_share/dashboard.dart';
import 'package:park_share/post_ad_main.dart';

import 'Account_Management/profile.dart';

class MyBottomNavigationBar extends StatefulWidget {
  final Profile? profile;
  const MyBottomNavigationBar({Key? key, @required this.profile})
      : super(key: key);
  @override
  _MyBottomNavigationBarState createState() => _MyBottomNavigationBarState();
}

class _MyBottomNavigationBarState extends State<MyBottomNavigationBar> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (value) {
        setState(() {
          _currentIndex = value;
        });
      },
      items: [
        BottomNavigationBarItem(
          icon: Padding(
            padding: const EdgeInsets.all(5),
            child: IconButton(
              icon: Icon(Icons.home_outlined),
              iconSize: 28,
              color: Colors.black,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DashboardPage(),
                  ),
                );
              },
            ),
          ),
          label: "",
        ),
        BottomNavigationBarItem(
          icon: IconButton(
            icon: Icon(Icons.list_alt_rounded),
            iconSize: 28,
            color: Colors.black,
            onPressed: () async {
              Navigator.push(
                context,
                MaterialPageRoute(
                  //This will be changed
                  builder: (context) => DashboardPage(),
                ),
              );
            },
          ),
          label: "",
        ),
        BottomNavigationBarItem(
          icon: IconButton(
            icon: Icon(Icons.add_circle_outline),
            iconSize: 28,
            color: Colors.black,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PostAdMainPage(),
                ),
              );
            },
          ),
          label: "",
        ),
        BottomNavigationBarItem(
          icon: IconButton(
            icon: Icon(Icons.person_outline_outlined),
            iconSize: 28,
            color: Colors.black,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AccountDetailsPage(),
                ),
              );
            },
          ),
          label: "",
        ),
      ],
    );
  }
}
