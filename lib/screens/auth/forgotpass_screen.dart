import 'package:flutter/material.dart';
import 'package:note_app/screens/Providers/auth/my_auth_provider.dart';
import 'package:provider/provider.dart';

class ForgotpasswordScreen extends StatefulWidget {
  const ForgotpasswordScreen({super.key});

  @override
  State<ForgotpasswordScreen> createState() => _ForgotpassScreenState();
}

class _ForgotpassScreenState extends State<ForgotpasswordScreen> {
  TextEditingController emailcontroller = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Forgot Password',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFFfec933),
      ),
      body: Form(
        key: formkey,
        child: ListView(
          padding: EdgeInsets.all(10),
          children: [
            Image.asset('assets/images/icon1.png', height: 130),
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                labelText: 'Enter your Email',
                hintText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter Your Email';
                }
                return null;
              },
            ),
           
            SizedBox(height: 30),
            Consumer<MyAuthProvider>(
              builder: (context, provider, child) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFfec933),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    if (formkey.currentState!.validate()) {
                      provider.forgotpassword(emailcontroller.text.trim());
                    }
                  },
                  child: Text('Reset Password'),
                );
              }
            ),
          ],
        ),
      ),
    );
  }
}
