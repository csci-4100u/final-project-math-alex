import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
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
      appBar: AppBar(title: Text("Payment")),
      body: ScaffoldBodyContent(),
    );
  }
}

class ScaffoldBodyContent extends StatefulWidget {
  @override
  State<ScaffoldBodyContent> createState() => _ScaffoldBodyContentState();
}

class Checkout {
  String? Name;
  String? Lot;
  String? From;
  String? To;
  String? Total;

  Checkout(this.Name, this.Lot, this.From, this.To, this.Total);
}

class _ScaffoldBodyContentState extends State<ScaffoldBodyContent> {
  int _selectedCard = 0;
  TextEditingController _controllerone = TextEditingController();
  TextEditingController _controllertwo = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        //Checkout title
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
            child: Text(
              "Checkout",
              style: new TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
            ),
          ),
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
                //                         Insert data from checkout instance
                //                         Temp Placeholder data
                children: [
                  Text(
                    "This is how much you will be charged",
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
                    "\$35.45",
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
                    "Founder's Lot 2",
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
                    "Dec 12th, 8am",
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
                    "Dec 18th, 9pm",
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
                //
                // Navigator.pop(context);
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
