import 'package:flutter/material.dart';
import 'checkout.dart';

class Payment extends StatelessWidget {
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

class _ScaffoldBodyContentState extends State<ScaffoldBodyContent> {
  int _selectedCard = 0;
  TextEditingController _controllerone = TextEditingController();
  TextEditingController _controllertwo = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.fromLTRB(30, 20, 20, 10),
              child: Text("Payment Method",
                  style: new TextStyle(
                    fontSize: 20.0,
                  )),
            ),
            //needs fixing
            Icon(Icons.credit_card),
          ],
        ),
        // container holds payment options
        Container(
          width: 250,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.black,
            ),
          ),
          //                contains list of payment options
          child: Column(
            children: <Widget>[
              //VISA
              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: _selectedCard == 1 ? const Color(0xffC4B9B9) : null,
                ),
                child: GestureDetector(
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 10,
                      ),
                      Text(
                          "Visa                                              "),
                      // Container(
                      //   width: 120,
                      // ),
                      Image.asset(
                        'images/visa.jpg',
                        width: 40,
                      ),
                    ],
                  ),
                  onTap: () async {
                    print(1);
                    _selectedCard = 1;
                    setState(() {
                      // getAllData();
                    });
                  },
                ),
              ),

              // Mastercard
              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: _selectedCard == 2 ? const Color(0xffC4B9B9) : null,
                ),
                child: GestureDetector(
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 10,
                      ),
                      Text("Mastercard                                  "),
                      // Container(
                      //   width: 80,
                      // ),
                      Image.asset(
                        'images/mastercard.png',
                        width: 40,
                      ),
                    ],
                  ),
                  onTap: () async {
                    print(2);
                    _selectedCard = 2;
                    setState(() {
                      // getAllData();
                    });
                  },
                ),
              ),
              // Paypal
              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: _selectedCard == 3 ? const Color(0xffC4B9B9) : null,
                ),
                child: GestureDetector(
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 10,
                      ),
                      Text("Paypal                                          "),
                      Image.asset(
                        'images/paypal.jpg',
                        width: 40,
                      ),
                    ],
                  ),
                  onTap: () async {
                    print(3);
                    _selectedCard = 3;
                    setState(() {});
                  },
                ),
              ),
            ],
          ),
        ),

        //Credit card number
        Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: TextField(
            controller: _controllertwo,
            obscureText: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Payment Card Number',
            ),
            keyboardType: TextInputType.number,
          ),
        ),

        //Name on Credit card
        Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Align(
            alignment: Alignment.topLeft,
            child: TextField(
              controller: _controllertwo,
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Name on Credit Card',
              ),
              keyboardType: TextInputType.number,
            ),
          ),
        ),
        Row(children: [
          SizedBox(
            width: 20,
          ),
          Expanded(
            child: Padding(
              // padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
              padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
              child: TextField(
                controller: _controllertwo,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Expiry Date',
                ),
                keyboardType: TextInputType.number,
              ),
            ),
          ),
          SizedBox(
            width: 20,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
              child: TextField(
                controller: _controllertwo,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'CVV',
                ),
                keyboardType: TextInputType.number,
              ),
            ),
          ),
          SizedBox(
            width: 20,
          ),
        ]),
        Container(
          margin: EdgeInsets.fromLTRB(0, 50, 0, 10),
          width: 150,
          height: 50,
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(primary: Colors.red),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Back",
                  style: new TextStyle(
                    fontSize: 18.0,
                  ))),
        ),
        Container(
          margin: EdgeInsets.fromLTRB(0, 10, 0, 10),
          width: 250,
          height: 50,
          child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Checkout()),
                );
                // Navigator.pop(context);
              },
              child: Text("Proceed to Checkout",
                  style: TextStyle(
                    fontSize: 18.0,
                  ))),
        ),
      ],
    );
  }
}
