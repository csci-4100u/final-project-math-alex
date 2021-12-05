import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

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
    return Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: const Text('Forgot Password'),
        ),
        body: Form(
          key: _formKey,
          child: Column(
            children: [
              Padding(
                  padding:
                      const EdgeInsets.only(left: 10, right: 10, bottom: 10),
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
                          border: OutlineInputBorder(),
                          labelText: 'Email',
                          hintText: 'john.kennedy@ontariotechu.net'),
                    ),
                  )),
              Container(
                alignment: const Alignment(0.0, 0.0),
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
                  child: const Text(
                    'Reset Password',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ),
            ],
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
          ),
        ));
  }
}
