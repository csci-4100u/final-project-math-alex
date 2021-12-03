import 'package:flutter/material.dart';
import 'package:park_share/QRCode.dart';
import 'BottomSheet.dart';
import 'payment.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Checkout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Checkout")),
      body: ScaffoldBodyContent(),
    );
  }
}

class ScaffoldBodyContent extends StatefulWidget {
  @override
  State<ScaffoldBodyContent> createState() => _ScaffoldBodyContentState();
}

class _ScaffoldBodyContentState extends State<ScaffoldBodyContent> {
  int _selectedCard = 0;
  final ads = FirebaseFirestore.instance.collection('Ads');
  TextEditingController _controllerone = TextEditingController();
  TextEditingController _controllertwo = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(
          height: 45,
        ),
        // container holds checkout summary
        Align(
          alignment: Alignment.center,
          child: Container(
            width: 300,
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.black,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    "This is how much you will be charged.",
                    style: new TextStyle(
                      fontSize: 20.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Credit Card: ",
                      style: new TextStyle(
                        fontSize: 18.0,
                      ),
                    ),
                  ),
                  Text(
                    "**********1234",
                    style: new TextStyle(
                        fontSize: 18.0, fontWeight: FontWeight.bold),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Amount: ",
                      style: new TextStyle(
                        fontSize: 18.0,
                      ),
                    ),
                  ),
                  Text(
                    "\$ ${SelectedAd[0].Cost}",
                    style: new TextStyle(
                        fontSize: 18.0, fontWeight: FontWeight.bold),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Parking Lot: ",
                      style: new TextStyle(
                        fontSize: 18.0,
                      ),
                    ),
                  ),
                  Text(
                    SelectedAd[0].ParkingLot,
                    style: new TextStyle(
                        fontSize: 18.0, fontWeight: FontWeight.bold),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "From: ",
                      style: new TextStyle(
                        fontSize: 18.0,
                      ),
                    ),
                  ),
                  Text(
                    SelectedAd[0].AvaiableFrom,
                    style: new TextStyle(
                        fontSize: 18.0, fontWeight: FontWeight.bold),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "To: ",
                      style: new TextStyle(
                        fontSize: 18.0,
                      ),
                    ),
                  ),
                  Text(
                    SelectedAd[0].AvaiableTill,
                    style: new TextStyle(
                        fontSize: 18.0, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.fromLTRB(0, 20, 0, 10),
          width: 250,
          height: 50,
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(primary: Colors.red),
              onPressed: () {
                //
                Navigator.pop(context);
              },
              child: Text("Back",
                  style: TextStyle(
                    fontSize: 18.0,
                  ))),
        ),
        Container(
          margin: EdgeInsets.fromLTRB(0, 10, 0, 10),
          width: 250,
          height: 50,
          child: ElevatedButton(
              onPressed: () {
                ads.doc(SelectedAd[0].DocumentID).update({"Available": false});

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => QRCodePage()),
                );
              },
              child: Text("Confirm",
                  style: TextStyle(
                    fontSize: 18.0,
                  ))),
        ),
      ],
    );
  }
}
