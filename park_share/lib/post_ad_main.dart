import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:park_share/GridView.dart';
import 'package:park_share/dashboard.dart';
import 'package:park_share/parking_map.dart';
import 'package:park_share/post_ad_helper.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'account_details.dart';
import 'dart:io';
import 'dart:ui';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/rendering.dart';

class PostAdMainPage extends StatefulWidget {
  const PostAdMainPage({Key? key}) : super(key: key);

  final String pageTitle = "PARK IT";

  @override
  _PostAdMainPageState createState() => _PostAdMainPageState();
}

class _PostAdMainPageState extends State<PostAdMainPage> {
  int _selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: GoogleFonts.playfairDisplayTextTheme(
          Theme.of(context).textTheme,
        ),
        //fontFamily: 
      ),
      home: Scaffold(
        appBar: AppBar(
                  backgroundColor: Colors.teal,
                  centerTitle: true,
                  title: Text("PARK IT",
                  style: GoogleFonts.playfairDisplay(
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.bold,
                    fontSize: 35,
                    color: Colors.white,
                  )),
                ),
        body: Container(
          child: PostAdWidget(),
          decoration: new BoxDecoration(color: Colors.teal.withOpacity(0.1)),),        
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(
                Icons.home,
                color: Colors.black54,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.list_alt,
                color: Colors.black54,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.add_circle_outline,
                color: Colors.black54,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.person_outlined,
                color: Colors.black54,
              ),
              label: '',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.amber[800],
          onTap: _onItemTapped,
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (index == 0) {
        WidgetsBinding.instance!.addPostFrameCallback((_) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DashboardPage(),
            ),
          );
        });
      }
      if (index == 1) {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GridPage(),
            ),
          );
      }
      //if(index == 2) Navigator.pushNamed(context, '/post_ad_main');
      if (index == 3) {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AccountDetailsPage(),
            ),
          );
      }
    });
  }

  void _navigateToDashboard(BuildContext context) {
    Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DashboardPage(),
                    ),
                  ); 
    }
}

class Keys {
  static final formkey = GlobalKey();
  static final QRCodeKey = GlobalKey();
}

class PostAdWidget extends StatefulWidget {
  const PostAdWidget({Key? key}) : super(key: key);

  @override
  _PostAdWidgetState createState() => _PostAdWidgetState();
}

class _PostAdWidgetState extends State<PostAdWidget> {
  final GlobalKey<FormState> ad_post_formKey = GlobalKey<FormState>();
  String dropdownValue = "Founders Lot 1";
  String? selectedLot;
  String? selectedRentalType;
  String InputedData = "";
  DateTime selectedDate = DateTime.now();
  String _selectedTime = "";
  String title = "";
  String memo = "";
  String userID = "user"; // TODO get user ID from login information
  String QRCodeUrl = "";

  TextEditingController dateinput1 = TextEditingController();
  TextEditingController dateinput2 = TextEditingController();
  TextEditingController timeinput1 = TextEditingController();
  TextEditingController timeinput2 = TextEditingController();
  TextEditingController rateinput = TextEditingController();
  TextEditingController titleinput = TextEditingController();
  TextEditingController noteinput = TextEditingController();
  TextEditingController phoneinput = TextEditingController();


  //List<String> parkingItems =['Founders Lot 1', 'Founders Lot 2', 'Founders Lot 3', 'Founders Lot 4', 'Founders Lot 5',
  //                            'Commencement Lot', 'Simcoe Vilaage Lot', 'Mary Street'];

  List<DropdownMenuItem<String>> menuItems = const [
    DropdownMenuItem(child: Text("Founders Lot 1"), value: "Founders Lot 1"),
    DropdownMenuItem(child: Text("Founders Lot 2"), value: "Founders Lot 2"),
    DropdownMenuItem(child: Text("Founders Lot 3"), value: "Founders Lot 3"),
    DropdownMenuItem(child: Text("Founders Lot 4"), value: "Founders Lot 4"),
    DropdownMenuItem(child: Text("Founders Lot 5"), value: "Founders Lot 5"),
    DropdownMenuItem(
        child: Text("Commencement Lot"), value: "Commencement Lot"),
    DropdownMenuItem(
        child: Text("Simcoe Vilaage Lot"), value: "Simcoe Vilaage Lot"),
    DropdownMenuItem(child: Text("Mary Street"), value: "Mary Street"),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Form(
      key: ad_post_formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
              padding: const EdgeInsets.fromLTRB(0.0, 20.0, 0.0, 10.0),
              child: Text(
                "POST AD",
                style: GoogleFonts.playfairDisplay(
                      fontStyle: FontStyle.normal,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      color: Colors.black,),),                    
          ),   
          //const Text("LOCATION", textAlign: TextAlign.left,),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: DropdownButtonFormField(
                focusColor: Colors.amber,

                decoration: InputDecoration(
                  label: const Text("LOCATION"),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.grey, width: 2),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) => value == null ? "Select a lot" : null,
                dropdownColor: Colors.white.withOpacity(0.9),
                value: selectedLot,
                onChanged: (String? newValue) {
                  setState(() {
                    selectedLot = newValue!;
                  });
                },
                items: menuItems),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: TextFormField(
              controller: titleinput,
              decoration: const InputDecoration(
                //contentPadding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
                filled: true,
                fillColor: Colors.white,
                label: Text("TITLE"),
                border: OutlineInputBorder(),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                hintText: 'Enter the title for your ad',
              ),
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a valid text';
                }
                return null;
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: TextFormField(
              controller: phoneinput,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                label: Text("PHONE NUMBER"),
                border: OutlineInputBorder(),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                hintText: 'Enter your contact number',
              ),
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a valid telephone number';
                }
                return null;
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: TextFormField(
              controller: noteinput,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                label: Text("NOTE"),
                border: OutlineInputBorder(),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                hintText: 'Enter a brief memo for your ad',
              ),
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a valid text';
                }
                return null;
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: TextFormField(
              readOnly: true,
              onTap: () {
                _selectDate(context, dateinput1);
              },
              controller: dateinput1,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                label: Text("FROM DATE"),
                border: OutlineInputBorder(),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                hintText: 'Enter the date the parking pass is valid from',
              ),
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a valid date';
                }
                return null;
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: TextFormField(
              readOnly: true,
              onTap: () {
                Future<TimeOfDay?> pickedTime = showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                pickedTime.then((timeOfDay) {
                  setState(() {
                    if (timeOfDay == null) {
                      _selectedTime = "";
                    } else {
                      _selectedTime = timeOfDay.format(context);
                    }
                    timeinput1.text = _selectedTime;
                  });
                });
              },
              controller: timeinput1,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                label: Text("FROM TIME"),
                border: OutlineInputBorder(),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                hintText: 'Enter the time the parking pass starts',
              ),
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a time';
                }
                return null;
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: TextFormField(
              readOnly: true,
              onTap: () {
                _selectDate(context, dateinput2);
              },
              controller: dateinput2,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                label: Text("TILL DATE"),
                border: OutlineInputBorder(),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                hintText: 'Enter the date the parking pass expires',
              ),
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a valid date';
                }
                return null;
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: TextFormField(
              readOnly: true,
              onTap: () {
                Future<TimeOfDay?> pickedTime = showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                pickedTime.then((timeOfDay) {
                  setState(() {
                    if (timeOfDay == null) {
                      _selectedTime = "";
                    } else {
                      _selectedTime = timeOfDay.format(context);
                    }
                    timeinput2.text = _selectedTime;
                  });
                });
              },
              controller: timeinput2,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                label: Text("TILL TIME"),
                border: OutlineInputBorder(),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                hintText: 'Enter the time the parking pass expires',
              ),
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a time';
                }
                return null;
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: DropdownButtonFormField(
                decoration: InputDecoration(
                  label: const Text("Rent by"),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.grey, width: 2),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (value) => value == null ? "Select a rent type" : null,
                dropdownColor: Colors.white.withOpacity(0.9),
                value: selectedRentalType,
                onChanged: (String? newValue) {
                  setState(() {
                    selectedRentalType = newValue!;
                  });
                },
                items: const [
                  DropdownMenuItem(child: Text("Daily"), value: "day"),
                  DropdownMenuItem(child: Text("Hourly"), value: "hour"),
                ]),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(40.0, 8.0, 40.0, 8.0),
            child: TextFormField(
              onEditingComplete: () {
                rateinput.text = RentalRateFormatter.formatRate(rateinput.text);
              },
              controller: rateinput,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                label: Text("RENTAL RATE (\$)"),
                border: OutlineInputBorder(),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                hintText: 'hourly rate',
              ),
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a dollar amount';
                }
                return null;
              },
            ),
          ),
          Container(
              child: RepaintBoundary(
                  key: Keys.QRCodeKey,
                  child: QrImage(
                    data: InputedData,
                    version: QrVersions.auto,
                    size: 220,
                    gapless: false,
                  ))),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: ElevatedButton(
              style: ButtonStyle(
                  backgroundColor:
                      MaterialStateProperty.all<Color>(Colors.teal)),
              onPressed: () {
                //print("POST AD button clicked");
                // Validate returns true if the form is valid, or false otherwise.
                if (ad_post_formKey.currentState!.validate()) {
                  // If the form is valid, display a snackbar. In the real world,
                  // you'd often call a server or save the information in a database.
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Posting Ad')),
                  );
                  setState(() {

                    QRCodeToImage(
                        selectedLot.toString() + rateinput.text + userID);

                    print(FireBaseHelper.fbHelper.QRCodeLink);

                    FireBaseHelper.fbHelper.postAd(
                        selectedLot.toString(),
                        titleinput.text,
                        noteinput.text,
                        phoneinput.text,
                        selectedRentalType.toString(),
                        userID,
                        dateinput1.text + " " + timeinput1.text,
                        dateinput2.text + " " + timeinput2.text,
                        FireBaseHelper.fbHelper.QRCodeLink,
                        double.parse(rateinput.text));
                    
                    ad_post_formKey.currentState!.reset();
                    _clearForm();
                  });

                }
                

                //Navigator.pop(context);
              },
              child: const Text(
                '            POST AD            ',
                style: TextStyle(color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                
              ),
            ),
          ),
        ],
      ),
    ));
  }

  Future<void> QRCodeToImage(String ImageName) async {
    try {
      RenderRepaintBoundary boundary = Keys.QRCodeKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      ;
      final bytes = byteData!.buffer.asUint8List();
      final directory = await getApplicationDocumentsDirectory();
      final file = await new File('${directory.path}/shareqr.png').create();
      await file.writeAsBytes(bytes);
      await FireBaseHelper.fbHelper.uploadImage(file, ImageName);
    } catch (e) {
      print(e.toString());
    }
  }

  _selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate, // Refer step 1
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)));
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        //controller.text = selectedDate.month.toString() + "/" + selectedDate.day.toString() + "/" + selectedDate.year.toString();
        controller.text = DateTimeHelper.formatDate(selectedDate);
            //.toString()
            //.substring(0, 11); // truncating time components
      });
    }
  }

  void _clearForm() {
    dateinput1.clear();
    dateinput2.clear();
    timeinput1.clear();
    timeinput2.clear();
    rateinput.clear();
    titleinput.clear();
    noteinput.clear();
    phoneinput.clear();
  }


}
