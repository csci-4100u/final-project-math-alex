// ignore_for_file: prefer_const_constructors, annotate_overrides, file_names
import 'package:flutter/material.dart';
import 'package:provider/src/provider.dart';
import 'Account_Management/account_handler.dart';
import 'BottomSheet.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
// import 'parking_location.dart';
import 'bottom_navigation_bar.dart';
import 'parking_map.dart';
import 'viewAds.dart';

int selectedIndex = -1;
String ParkingLot = "Founders Lot 1";

class viewQRCodes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.qr_code)),
                Tab(icon: Icon(Icons.list)),
              ],
            ),
            backgroundColor: Colors.teal,
            centerTitle: true,
            automaticallyImplyLeading: false,
            elevation: 5,
            title: Text("PARK IT",
                style: GoogleFonts.playfairDisplay(
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ))),
        body: TabBarView(
          children: [
            Container(
                child: GridViewBuilder(),
                decoration:
                    new BoxDecoration(color: Colors.teal.withOpacity(0.1))),
            Container(
                child: userAds(),
                decoration:
                    new BoxDecoration(color: Colors.teal.withOpacity(0.1)))
          ],
        ),
        bottomNavigationBar: MyBottomNavigationBar(),
      ),
    );
  }
}

class GridViewBuilder extends StatefulWidget {
  const GridViewBuilder({Key? key}) : super(key: key);

  @override
  _GridViewBuilderState createState() => _GridViewBuilderState();
}

class _GridViewBuilderState extends State<GridViewBuilder> {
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
        return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            padding: const EdgeInsets.all(5),
            itemCount: snapshot.data.docs.length,
            itemBuilder: (BuildContext ctx, index) {
              final docData = snapshot.data.docs[index].data();
              return InkWell(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                      print(snapshot.data.docs[index].id);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return PopUpQRCodeScreen(docData['QRCodeUrl']);
                      }));
                    });
                  },
                  child: GridViewInformation(
                    docData['Title'],
                    docData['AvailableFrom'],
                    docData['AvailableTill'],
                    docData['ParkingLot'],
                    docData['PhoneNumber'],
                    docData['QRCodeUrl'],
                    docData['UserComments'],
                    index,
                  ));
            });
      },
    );
  }
}

class PopUpQRCodeScreen extends StatelessWidget {
  String QRCodeLink = "";
  PopUpQRCodeScreen(this.QRCodeLink);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Center(
          child: Hero(
            tag: 'QRCode',
            child: Image.network(QRCodeLink),
          ),
        ),
      ),
    );
  }
}

Stream<QuerySnapshot> getFilteredData(String UserID) {
  // if (widget.selection == "All") {
  // return ads.snapshots();
  // }
  final ads = FirebaseFirestore.instance.collection('Ads');
  return ads.where('UserBought', isEqualTo: UserID).snapshots();
}

class GridViewInformation extends StatelessWidget {
  String AdTitle;
  String avaliableFrom;
  String avaliableTill;
  String ParkingLot;
  String PhoneNumber;
  String QRCodeURL;
  String usercomments;
  int index;
  GridViewInformation(
      this.AdTitle,
      this.avaliableFrom,
      this.avaliableTill,
      this.ParkingLot,
      this.PhoneNumber,
      this.QRCodeURL,
      this.usercomments,
      this.index);
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          // color: index == selectedIndex ? Colors.white : Colors.black,
          borderRadius: BorderRadius.all(Radius.circular(10)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
              Container(
                  width: 100,
                  height: 100,
                  child: FittedBox(
                      child: Image.network(QRCodeURL), fit: BoxFit.fill)),
              Text(
                ParkingLot,
                style: GoogleFonts.playfairDisplay(
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.timer, size: 14),
                    Text(avaliableFrom, style: TextStyle(fontSize: 10))
                  ]),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.timer_off, size: 14),
                    Text(avaliableTill, style: TextStyle(fontSize: 10))
                  ]),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.phone, size: 14),
                    Text(PhoneNumber, style: TextStyle(fontSize: 10))
                  ]),
            ])),
      ),
    );
  }
}
