import 'package:flutter/material.dart';
import 'profile.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountDetailsPage extends StatefulWidget {
  final Profile? profile;
  const AccountDetailsPage({Key? key, this.profile}) : super(key: key);

  @override
  _AccountDetailsPageState createState() => _AccountDetailsPageState();
}

class _AccountDetailsPageState extends State<AccountDetailsPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController sidController = TextEditingController();
  TextEditingController pController = TextEditingController();
  TextEditingController fnameController = TextEditingController();
  TextEditingController lnameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    emailController.text = widget.profile?.getEmail();
    fnameController.text = widget.profile?.getFirstName();
    lnameController.text = widget.profile?.getLastName();
    passwordController.text = widget.profile?.getPassword();
    pController.text = widget.profile?.getPhoneNumber();
    sidController.text = widget.profile?.getSid();
    return super.initState();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
                "https://freevector-images.s3.amazonaws.com/uploads/vector/preview/40529/White_Background_generated.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
            body: Form(
              key: _formKey,
              child: ListView(children: [
                Column(
                  children: <Widget>[
                    const SizedBox(
                      height: 10,
                    ),
                    ListTile(
                        title: Text(" Account Details",
                            style: GoogleFonts.playfairDisplay(
                              fontStyle: FontStyle.normal,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            )),
                        subtitle: Text("  " +
                            widget.profile?.getFirstName() +
                            " " +
                            widget.profile?.getLastName())),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required Field';
                          }

                          if (value.contains("@ontariotechu.net") == false) {
                            return 'Please enter your Ontario Tech email';
                          }
                          return null;
                        },
                        controller: emailController,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            filled: true,
                            fillColor: Colors.white,
                            labelText: 'Email',
                            hintText: 'john.kennedy@ontariotechu.net'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 15),
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required Field';
                          }
                          if (value.length != 9) {
                            return 'Please enter 9 numerical digits';
                          }
                          return null;
                        },
                        controller: sidController,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            filled: true,
                            fillColor: Colors.white,
                            labelText: 'Student Number',
                            hintText: '100123456'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 15),
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required Field';
                          }
                          if (value.length != 9) {
                            return 'Please enter 10 numerical digits';
                          }
                          return null;
                        },
                        controller: pController,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Phone Number',
                            filled: true,
                            fillColor: Colors.white,
                            hintText: '4161234567'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 15, bottom: 0),
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required Field';
                          }
                          return null;
                        },
                        controller: fnameController,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'First Name',
                            filled: true,
                            fillColor: Colors.white,
                            hintText: 'John'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 15, bottom: 0),
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required Field';
                          }
                          return null;
                        },
                        controller: lnameController,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Last Name',
                            filled: true,
                            fillColor: Colors.white,
                            hintText: 'Doe'),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 15, bottom: 20),
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Required Field';
                          }

                          if (value.contains(
                                  RegExp(r'[A-Z]', caseSensitive: true)) ==
                              false) {
                            return 'Must contain a capital letter';
                          }

                          if (value.contains(
                                  RegExp(r'[a-z]', caseSensitive: true)) ==
                              false) {
                            return 'Must contain a lowercase letter';
                          }
                          if (value.length < 8) {
                            return 'Must be atleast 8 characters';
                          }
                          if (value.contains(RegExp(r'[0-9]')) == false) {
                            return 'Must contain atleast 1 number';
                          }
                          return null;
                        },
                        controller: passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            filled: true,
                            fillColor: Colors.white,
                            labelText: 'Password',
                            hintText: 'Enter password'),
                      ),
                    ),
                    Container(
                      height: 50,
                      width: 350,
                      decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(5)),
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Saved')),
                            );

                            setState(() {});
                          }
                        },
                        child: Text('Save',
                            style: GoogleFonts.playfairDisplay(
                              fontStyle: FontStyle.normal,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            )),
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                  ],
                ),
              ]),
            )));
  }
}
