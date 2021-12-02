import 'BottomSheet.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';

class QRCodePage extends StatelessWidget {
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
                QrImage(
                  data: 'Testing Versio',
                  version: QrVersions.auto,
                  size: 220,
                  gapless: false,
                ),
                Text("Date Made On: $formattedDate"),
                Text("Availability"),
                Text("From:"),
                Text("Till:"),
                Text("Location: "),
                Text("Notes: "),
                Text("Contact Number: ")
              ]),
        ));
  }
}
