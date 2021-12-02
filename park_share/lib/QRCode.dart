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
  final GlobalKey globalKey = GlobalKey();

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
                  'https://firebasestorage.googleapis.com/v0/b/finalprojectr.appspot.com/o/Founders%20Lot%202160.0User12?alt=media&token=39b02dbe-f23d-4e21-a096-347ad63b96c8',
                  width: 280.0,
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

  Future<void> QRCodeToImage() async {
    try {
      RenderRepaintBoundary boundary =
          globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      ;
      final bytes = byteData!.buffer.asUint8List();
      final directory = await getApplicationDocumentsDirectory();
      final file = await new File('${directory.path}/shareqr.png').create();
      await file.writeAsBytes(bytes);
      await FireBaseHelper.fbHelper.uploadImage(file, "Test");
    } catch (e) {
      print(e.toString());
    }
  }
}
