import 'BottomSheet.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import 'dart:ui';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/rendering.dart';
import 'post_ad_helper.dart';

class QRCodePage extends StatefulWidget {
  @override
  State<QRCodePage> createState() => _QRCodePageState();
}

class _QRCodePageState extends State<QRCodePage> {
  String formattedDate =
      DateFormat('yyyy-MM-dd – kk:mm').format(DateTime.now());

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.blue,
          title: Center(child: Text('QR Code')),
        ),
        body: Center(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("The QR Code can only be used ONCE"),
                Image.network(
                  SelectedAd[0].QRCodeURL,
                  width: 280.0,
                ),
                Text("Date Made On: $formattedDate"),
                Text("Availability"),
                Text("From: ${SelectedAd[0].AvaiableFrom}"),
                Text("Till: ${SelectedAd[0].AvaiableTill}"),
                Text("Location: ${SelectedAd[0].ParkingLot}"),
                Text("Notes: ${SelectedAd[0].UserComments}"),
                Text("Contact Number: ${SelectedAd[0].PhoneNumber}")
              ]),
        ));
  }
}
