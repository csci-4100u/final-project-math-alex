import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/src/provider.dart';
import 'Account_Management/account_handler.dart';
import 'BottomSheet.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:firebase_storage/firebase_storage.dart';

final ads = FirebaseFirestore.instance.collection('Ads');

class userAds extends StatefulWidget {
  const userAds({Key? key}) : super(key: key);

  @override
  _userAdsState createState() => _userAdsState();
}

class _userAdsState extends State<userAds> {
  @override
  Widget build(BuildContext context) {
    // String StudentID = context.watch<AccountHandler>().getProfile!.getSid();
    return StreamBuilder(
      // stream: getFilteredData(StudentID),
      stream: FirebaseFirestore.instance.collection('Ads').snapshots(),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (!snapshot.hasData) {
          return Center(child: const Text('Loading events...'));
        }
        return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: snapshot.data.docs.length,
            itemBuilder: (BuildContext ctx, index) {
              final docData = snapshot.data.docs[index].data();
              return Center(
                child: Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                width: 110,
                                child: Image.network((docData['QRCodeUrl']))),
                            Container(
                                padding: EdgeInsets.only(left: 10.0),
                                width: 250,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Title: ",
                                              style:
                                                  GoogleFonts.playfairDisplay(
                                                fontStyle: FontStyle.normal,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                                color: Colors.black,
                                              )),
                                          Text(
                                            docData['Title'],
                                          )
                                        ]),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("From: ",
                                            style: GoogleFonts.playfairDisplay(
                                              fontStyle: FontStyle.normal,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: Colors.black,
                                            )),
                                        Text(docData['AvailableFrom'])
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("Till: ",
                                            style: GoogleFonts.playfairDisplay(
                                              fontStyle: FontStyle.normal,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: Colors.black,
                                            )),
                                        Text(docData['AvailableTill'])
                                      ],
                                    ),
                                    Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Cost: ",
                                              style:
                                                  GoogleFonts.playfairDisplay(
                                                fontStyle: FontStyle.normal,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                                color: Colors.black,
                                              )),
                                          Text(
                                              "\$\ ${docData['Cost'].toString()} / ${docData['CostForLong']}")
                                        ]),
                                    Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Parking Lot: ",
                                              style:
                                                  GoogleFonts.playfairDisplay(
                                                fontStyle: FontStyle.normal,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                                color: Colors.black,
                                              )),
                                          Text(docData['ParkingLot'])
                                        ]),
                                    Container(
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                          Text("User Notes: ",
                                              style:
                                                  GoogleFonts.playfairDisplay(
                                                fontStyle: FontStyle.normal,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                                color: Colors.black,
                                              )),
                                          Text(docData['UserComments'])
                                        ])),
                                    Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text("Contact Number: ",
                                              style:
                                                  GoogleFonts.playfairDisplay(
                                                fontStyle: FontStyle.normal,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                                color: Colors.black,
                                              )),
                                          Text(docData['PhoneNumber'])
                                        ])
                                  ],
                                ))
                          ],
                        ),
                      ),
                      Padding(
                          padding: EdgeInsets.only(right: 10.0),
                          child: TextButton(
                              child: Text(
                                'Delete Ad',
                              ),
                              onPressed: () {
                                deleteID(snapshot.data.docs[index].id,
                                    docData['QRCodeUrl']);
                              })),
                    ],
                  ),
                ),
              );
            });
      },
    );
  }

  Future<void> deleteID(String id, String QRCodeUrl) async {
    await FirebaseStorage.instance
        .refFromURL(QRCodeUrl)
        .delete()
        .then((value) => print("QR Code deleted"));

    await ads.doc(id).delete().then((value) => print(id + "has been deleted!"));
  }

  Stream<QuerySnapshot> getFilteredData(String UserID) {
    // if (widget.selection == "All") {
    // return ads.snapshots();
    // }
    final ads = FirebaseFirestore.instance.collection('Ads');
    return ads.where('UserBought', isEqualTo: UserID).snapshots();
  }
}
