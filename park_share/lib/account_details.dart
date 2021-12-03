import 'package:flutter/material.dart';
import 'profile.dart';

class AccountDetailsPage extends StatefulWidget {
  const AccountDetailsPage({Key? key}) : super(key: key);

  @override
  _AccountDetailsPageState createState() => _AccountDetailsPageState();
}

class _AccountDetailsPageState extends State<AccountDetailsPage> {
  List<Profile> profiles = [];
  TextEditingController emailController = TextEditingController();
  TextEditingController sidController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("Account Details"),
        ),
        body: Form(
          key: _formKey,
          child: ListView(children: [
            Column(
              children: <Widget>[
                const SizedBox(
                  height: 50,
                ),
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
                        labelText: 'Email',
                        hintText: 'john.kennedy@ontariotechu.net'),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20.0, top: 15),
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
                        labelText: 'Student Number',
                        hintText: '100123456'),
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
                    controller: nameController,
                    decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Full Name',
                        hintText: 'John F. Kennedy'),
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

                        setState(() {
                          profiles.add(Profile(
                              nameController.toString(),
                              emailController.toString(),
                              int.parse(sidController.toString()),
                              passwordController.toString()));
                        });
                      }
                    },
                    child: const Text(
                      'Save',
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 50,
                ),
              ],
            ),
          ]),
        ));
  }
}
