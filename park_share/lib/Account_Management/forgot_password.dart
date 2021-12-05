import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({Key? key}) : super(key: key);

  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future sendEmail({
    String? name,
    String? email,
    String? subject,
    String? message,
  }) async {
    final serviceId = 'service_a33jp8h';
    final templateId = 'template_xyrpy3l';
    final userId = 'user_7obPHf3ClzXmsP6VtC9yr';

    final url = Uri.parse("https://api.emailjs.com/api/v1.0/email/send");
    final response = await http.post(url, headers: {
      'origin': 'http://localhost',
      'Content-Type': 'application/json',
    }, body: {
      'service_id': serviceId,
      'template_id': templateId,
      'user_id': userId,
      'template_params': {
        'user_name': name,
        'user_email': email,
        'user_subject': subject,
        'user_message': message,
      }
    });
  }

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
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 30, bottom: 30),
                    child: Center(
                      child: Image.asset(
                        "images/ps.png",
                        width: 280,
                        height: 100,
                      ),
                    ),
                  ),
                  ListTile(
                      title: Text(" Forgot Your Password?",
                          style: GoogleFonts.playfairDisplay(
                            fontStyle: FontStyle.normal,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          )),
                      subtitle: Text("  Please enter your email below")),
                  Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, bottom: 10),
                      child: Center(
                        child: TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Required Field';
                            }

                            //TODO add condition to check email against database
                            return null;
                          },
                          decoration: const InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(),
                              labelText: 'Email',
                              hintText: 'john.kennedy@ontariotechu.net'),
                        ),
                      )),
                  Container(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          await sendEmail(
                              name: "Garry",
                              email: "gurkirat.masaun@ontariotechu.net",
                              subject: "Reset Your Park Share Password",
                              message: "Your password is: HEllo123");

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Reset Instructions Sent')),
                          );
                        }
                      },
                      child: Text('Reset Password',
                          style: GoogleFonts.playfairDisplay(
                            fontStyle: FontStyle.normal,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          )),
                    ),
                  ),
                ],
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
              ),
            )));
  }
}
