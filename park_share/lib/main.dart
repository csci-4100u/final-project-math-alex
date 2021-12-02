import 'package:flutter/material.dart';
import 'package:park_share/dashboard.dart';
import 'post_ad_main.dart';
import 'package:park_share/parking_map.dart';
import 'package:park_share/provider_helper.dart';
import 'package:provider/provider.dart';

void main(List<String> args) {
  runApp(MultiProvider(
    providers: [ChangeNotifierProvider(create: (_) => ProviderHelper())],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PARK IT',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: DashboardPage(),
    );
  }
}
