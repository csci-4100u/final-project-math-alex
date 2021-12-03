import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';
import 'main.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'AdSelected.dart';
import 'payment.dart';

List<AdSelected> SelectedAd = [];

class BottomSheetApp extends StatelessWidget {
  String DocumentID;
  BottomSheetApp(this.DocumentID);
  Widget build(BuildContext context) {
    return new StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('Ads')
            .doc(DocumentID)
            .snapshots(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (!snapshot.hasData) {
            return new Text("Loading");
          }
          var userDocument = snapshot.data;
          return Container(
              height: 400,
              child: Column(children: [
                Container(
                  height: 80,
                  color: Colors.blueAccent,
                  child: ListTile(
                    title: Text(
                      userDocument['Title'],
                      style: TextStyle(color: Colors.white, fontSize: 20.0),
                    ),
                    subtitle: Text(
                      "Added by: " + userDocument['UserPosted'],
                      style: TextStyle(color: Colors.white70, fontSize: 14.0),
                    ),
                    trailing: Text(
                      avaliableInDays(
                          userDocument['AvalaibleFrom '].toDate().toString()),
                      style: TextStyle(color: Colors.white, fontSize: 16.0),
                    ),
                  ),
                ),
                SizedBox(
                    height: 35.0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            launch("tel://${userDocument['PhoneNumber']}");
                          },
                          icon: Icon(Icons.call),
                          color: Colors.blueAccent,
                          iconSize: 22.0,
                        ),
                        Text("Call", style: TextStyle(fontSize: 17.0))
                      ],
                    )),
                Divider(
                  thickness: 3.5,
                ),
                ListTile(
                  title: Text(userDocument['ParkingLot']),
                  subtitle: Text("Exxact Address to be placed"),
                  leading: Icon(
                    Icons.location_on,
                    color: Colors.blueAccent,
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () {
                      Clipboard.setData(
                          ClipboardData(text: userDocument['ParkingLot']));
                      Fluttertoast.showToast(
                          msg: "Copied to your clipboard",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.CENTER);
                    },
                    color: Colors.blueAccent,
                  ),
                ),
                ListTile(
                    title: Text("Ticket Information"),
                    leading: Icon(
                      Icons.info,
                      color: Colors.blueAccent,
                    ),
                    subtitle: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Available From :" +
                              userDocument['AvalaibleFrom ']
                                  .toDate()
                                  .toString()),
                          Text("Available Till :" +
                              userDocument['AvalaibleTill']
                                  .toDate()
                                  .toString()),
                          Text("User Notes: " + userDocument['UserComments']),
                        ]),
                    trailing: Text(
                        "\$\ ${userDocument['Cost'].toString()} / ${userDocument['CostForLong']}",
                        style: TextStyle(
                            fontSize: 16.0, fontWeight: FontWeight.bold))),
                InkWell(
                    onTap: () {
                      SelectedAd.clear();
                      SelectedAd.add(AdSelected(
                          DocumentID,
                          userDocument['Available '],
                          userDocument['AvalaibleFrom '].toDate().toString(),
                          userDocument['AvalaibleTill'].toDate().toString(),
                          userDocument['Cost'].toString(),
                          userDocument['CostForLong'],
                          userDocument['ParkingLot'],
                          userDocument['PhoneNumber'],
                          userDocument['QRCodeUrl '],
                          userDocument['Title'],
                          userDocument['UserComments'],
                          userDocument['UserPosted']));
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Payment()),
                      );
                    },
                    child: Padding(
                        padding: EdgeInsets.only(top: 5.0),
                        child: Container(
                            height: 45,
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Purchase",
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 18.0)),
                                  Icon(Icons.payment, size: 30.0)
                                ]),
                            decoration: BoxDecoration(color: Colors.black12))))
              ]));
        });
  }

  String avaliableInDays(String AdDate) {
    final UpdatedDate = DateTime(int.parse(AdDate.substring(0, 4)),
        int.parse(AdDate.substring(5, 7)), int.parse(AdDate.substring(8, 10)));
    final TodaysDate = DateTime.now();
    final NumberofDays = UpdatedDate.difference(TodaysDate).inDays;
    if (NumberofDays < 0) {
      return "Not available anymore!";
    } else {
      return (NumberofDays.toString() + " days left");
    }
  }
}
