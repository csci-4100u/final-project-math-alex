import 'BottomSheet.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import 'dart:ui';
import 'dashboard.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/rendering.dart';
import 'post_ad_helper.dart';
import 'package:google_fonts/google_fonts.dart';

class QRCodePage extends StatefulWidget {
  @override
  State<QRCodePage> createState() => _QRCodePageState();
}

class _QRCodePageState extends State<QRCodePage> {
  String formattedDate =
      DateFormat('yyyy-MM-dd - kk:mm').format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: Text('QR Code',
              style: GoogleFonts.playfairDisplay(
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.bold,
                fontSize: 35,
                color: Colors.white,
              )),
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text("The QR Code can only be used ",
                            style: GoogleFonts.playfairDisplay(
                              fontStyle: FontStyle.normal,
                              fontSize: 19,
                              color: Colors.black,
                            )),
                        Text("ONCE",
                            style: GoogleFonts.playfairDisplay(
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.bold,
                              fontSize: 19,
                              color: Colors.black,
                            ))
                      ]),
                  Image.network(
                    SelectedAd[0].QRCodeURL,
                    width: 250.0,
                  ),
                  Text("Date Created: $formattedDate",
                      style: GoogleFonts.playfairDisplay(
                        fontStyle: FontStyle.normal,
                        fontSize: 16,
                        color: Colors.black,
                      )),
                  SizedBox(
                    height: 15,
                  ),
                  Text("Availability",
                      style: GoogleFonts.playfairDisplay(
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                        color: Colors.black,
                      )),
                  ListTile(
                    title: Text('From: ',
                        style: GoogleFonts.playfairDisplay(
                          fontStyle: FontStyle.normal,
                          fontSize: 19,
                          color: Colors.black,
                        )),
                    trailing: Text(SelectedAd[0].AvaiableFrom,
                        style: GoogleFonts.playfairDisplay(
                          fontStyle: FontStyle.normal,
                          fontSize: 16,
                          color: Colors.black,
                        )),
                  ),
                  ListTile(
                    title: Text('Till: ',
                        style: GoogleFonts.playfairDisplay(
                          fontStyle: FontStyle.normal,
                          fontSize: 19,
                          color: Colors.black,
                        )),
                    trailing: Text(SelectedAd[0].AvaiableTill,
                        style: GoogleFonts.playfairDisplay(
                          fontStyle: FontStyle.normal,
                          fontSize: 16,
                          color: Colors.black,
                        )),
                  ),
                  Text("Location",
                      style: GoogleFonts.playfairDisplay(
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                        color: Colors.black,
                      )),
                  ListTile(
                    title: Text('Lot: ',
                        style: GoogleFonts.playfairDisplay(
                          fontStyle: FontStyle.normal,
                          fontSize: 19,
                          color: Colors.black,
                        )),
                    trailing: Text(SelectedAd[0].ParkingLot,
                        style: GoogleFonts.playfairDisplay(
                          fontStyle: FontStyle.normal,
                          fontSize: 16,
                          color: Colors.black,
                        )),
                  ),
                  ListTile(
                    title: Text('Address: ',
                        style: GoogleFonts.playfairDisplay(
                          fontStyle: FontStyle.normal,
                          fontSize: 19,
                          color: Colors.black,
                        )),
                    trailing: Text("456 UOIT Rd.",
                        style: GoogleFonts.playfairDisplay(
                          fontStyle: FontStyle.normal,
                          fontSize: 16,
                          color: Colors.black,
                        )),
                  ),
                  Text("${SelectedAd[0].UserComments}",
                      style: GoogleFonts.playfairDisplay(
                        fontStyle: FontStyle.normal,
                        // fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black,
                      )),
                  Text("${SelectedAd[0].PhoneNumber}",
                      style: GoogleFonts.playfairDisplay(
                        fontStyle: FontStyle.normal,
                        // fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black,
                      )),
                  Container(
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 10),
                    width: 250,
                    height: 50,
                    child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => DashboardPage()),
                          );
                        },
                        child: Text("Return To Dashboard",
                            style: GoogleFonts.playfairDisplay(
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.bold,
                              fontSize: 19,
                              color: Colors.white,
                            ))),
                  ),
                ]),
          ),
        ));
  }
}
