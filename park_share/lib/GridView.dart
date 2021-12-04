// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'BottomSheet.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';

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
          "Ads thats are currently available",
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
              onPressed: () {},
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
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      // getFilteredData(ParkingLot),
      stream: ads.snapshots(),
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
      padding: EdgeInsets.all(5),
      child: Ink.image(
          fit: BoxFit.cover,
          image: NetworkImage(
              "https://cdn.pixabay.com/photo/2018/01/14/23/12/nature-3082832__340.jpg"),
          child: Container(
            decoration: BoxDecoration(
              color: index == selectedIndex
                  ? Colors.white.withOpacity(0.4)
                  : Colors.black.withOpacity(0.2),
            ),
            child: Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                  Text(
                    AdTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 20.0),
                  ),
                  Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.money,
                              color: Colors.yellow,
                              size: 20.0,
                            ),
                            Text("\$\ ${Cost} / ${CostPerPeriod}",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14.0)),
                          ])),
                  Padding(
                      padding: EdgeInsets.only(top: 10.0),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.person,
                              color: Colors.yellow,
                              size: 20.0,
                            ),
                            Text(
                              adPostedUser,
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16.0),
                            ),
                          ])),
                ])),
          )),
    );
  }
}
