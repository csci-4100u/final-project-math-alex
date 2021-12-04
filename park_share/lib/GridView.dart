// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'BottomSheet.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
// import 'parking_location.dart';
import 'parking_map.dart';

final ads = FirebaseFirestore.instance.collection('Ads');
int selectedIndex = -1;
String ParkingLot = "Founders Lot 1";

class GridPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.teal,
            centerTitle: true,
            automaticallyImplyLeading: false,
            elevation: 5,
            title: ScaffoldWidgets()),
        body: Container(
            child: GridViewBuilder(),
            decoration:
                new BoxDecoration(color: Colors.teal.withOpacity(0.1))));
  }
}

class ScaffoldWidgets extends StatelessWidget {
  Widget build(BuildContext context) {
    return ListTile(
        title: Text(ParkingLot,
            style: GoogleFonts.playfairDisplay(
              fontStyle: FontStyle.normal,
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.white,
            )),
        subtitle: Text(
          "Click on the Ad to get more details",
          style: GoogleFonts.playfairDisplay(
            fontStyle: FontStyle.italic,
            fontSize: 12,
            color: Colors.white,
          ),
        ),
        trailing: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white,
            child: IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    PageTransition(
                      type: PageTransitionType.fade,
                      child: ParkingMapPage(),
                    ));
              },
              icon: const Icon(Icons.map),
              color: Colors.orange,
            )));
  }
}

class GridViewBuilder extends StatefulWidget {
  const GridViewBuilder({Key? key}) : super(key: key);

  @override
  _GridViewBuilderState createState() => _GridViewBuilderState();
}

class _GridViewBuilderState extends State<GridViewBuilder> {
  bool isHover = false;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      // getFilteredData(ParkingLot),
      stream: ads.snapshots(),
      builder: (BuildContext context, AsyncSnapshot snapshot) {
        if (!snapshot.hasData) {
          return Center(child: const Text('Loading events...'));
        }
        return ListView.builder(
            // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            //   crossAxisCount: 2,
            // ),
            padding: const EdgeInsets.all(5),
            itemCount: snapshot.data.docs.length,
            itemBuilder: (BuildContext ctx, index) {
              final docData = snapshot.data.docs[index].data();
              return InkWell(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                      print(snapshot.data.docs[index].id);
                      showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return BottomSheetApp(snapshot.data.docs[index].id);
                          });
                    });
                  },
                  child: GridViewInformation(
                      docData['Title'],
                      docData['UserPosted'],
                      docData['Cost'].toString(),
                      docData['CostForLong'].toString(),
                      index));
            });
      },
    );
  }
}

Stream<QuerySnapshot> getFilteredData(String ParkingLot) {
  // if (widget.selection == "All") {
  // return ads.snapshots();
  // }
  return ads.where('ParkingLot', isEqualTo: ParkingLot).snapshots();
}

class GridViewInformation extends StatelessWidget {
  String adPostedUser;
  String AdTitle;
  String Cost;
  String CostPerPeriod;
  int index;
  GridViewInformation(this.AdTitle, this.adPostedUser, this.Cost,
      this.CostPerPeriod, this.index);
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
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
              Expanded(
                flex: 4,
                child: Text(AdTitle,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.playfairDisplay(
                      fontStyle: FontStyle.normal,
                      fontWeight: FontWeight.bold,
                      fontSize: 19,
                      color: Colors.black,
                    )),
              ),
              Expanded(
                  flex: 3,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.money,
                          color: Colors.orange,
                          size: 25.0,
                        ),
                        Text("\$\ ${Cost} / ${CostPerPeriod}",
                            style: GoogleFonts.playfairDisplay(
                              fontStyle: FontStyle.normal,
                              fontSize: 15,
                              color: Colors.black,
                            )),
                      ])),
              Expanded(
                  flex: 3,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.person,
                          color: Colors.orange,
                          size: 25.0,
                        ),
                        Text(
                          adPostedUser,
                          style: GoogleFonts.playfairDisplay(
                            fontStyle: FontStyle.normal,
                            fontSize: 15,
                            color: Colors.black,
                          ),
                        ),
                      ])),
            ])),
      ),
    );
  }
}
