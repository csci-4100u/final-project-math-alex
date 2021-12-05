import 'package:flutter/material.dart';
import 'Account_Management/account_handler.dart';
import 'package:park_share/dashboard.dart';
import 'post_ad_main.dart';
import 'package:park_share/parking_map.dart';
import 'package:park_share/provider_helper.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// DELETE AFTER
import 'dashboard.dart';
import 'payment.dart';
import 'QRCode.dart';
import 'GridView.dart';
import 'Account_Management/login.dart';
import 'viewQRCodes.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => ProviderHelper()),
      ChangeNotifierProvider(create: (_) => AccountHandler.accountHandler)
    ],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PARK IT',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: LoginPage(),
    );
  }
}
