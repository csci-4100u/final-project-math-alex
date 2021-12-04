import 'package:flutter/material.dart';
import 'profile.dart';
import 'account_handler.dart';
import 'dashboard.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  List<Profile> profiles = [];

  TextEditingController emailController = TextEditingController();
  TextEditingController sidController = TextEditingController();
  TextEditingController pController = TextEditingController();
  TextEditingController fnameController = TextEditingController();
  TextEditingController lnameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text("Register"),
        ),
        body: Form(
          key: _formKey,
          child: ListView(children: [
            Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(top: 30, bottom: 30),
                  child: Center(
                    child: Image.asset(
                      "images/ps.png",
                      width: 200,
                      height: 200,
                    ),
                  ),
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
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20.0, top: 15),
                  child: TextFormField(
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required Field';
                      }
                      if (value.length != 10) {
                        return 'Please enter 10 numerical digits';
                      }
                      return null;
                    },
                    controller: pController,
                    decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Phone Number',
                        hintText: '416-123-4567'),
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
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        bool hasAccount = await AccountHandler.accountHandler
                            .hasAccount(emailController.text.toString(),
                                sidController.text.toString());
                        if (hasAccount) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    'This Email/Student ID is already registered')),
                          );
                        } else {
                          setState(() {
                            AccountHandler.accountHandler.addUser(
                                fnameController.text.toString(),
                                lnameController.text.toString(),
                                emailController.text.toString(),
                                sidController.text.toString(),
                                pController.text.toString(),
                                passwordController.text.toString());

                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => DashboardPage()));
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Welcome')),
                          );
                        }
                      }
                    },
                    child: const Text(
                      'Continue',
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
