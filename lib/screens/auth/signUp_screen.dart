import 'package:flutter/material.dart';
import 'package:note_app/screens/Providers/auth/my_auth_provider.dart';
import 'package:note_app/utils/Routes_helper.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'SignUp',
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
            Image.asset('assets/images/icon1.png', height: 100),
            TextFormField(
              controller: namecontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                labelText: 'Enter your Username',
                hintText: 'User Name',
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter Your name';
                }
              },
            ),
            SizedBox(height: 20,),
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
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: passwordcontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                labelText: 'Enter your Password',
                hintText: 'Password',
                prefixIcon: Icon(Icons.lock),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter 6 Digits  Password';
                }
              },
            ),
            SizedBox(height: 20),
            Consumer<MyAuthProvider>(
              builder: (context, provider, child) {
                return provider.loading
                    ? Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFfec933),
                          foregroundColor: Colors.black,
                        ),
                        onPressed: () {
                          if (formkey.currentState!.validate()) {
                            provider.signUp(
                              namecontroller.text.trim(),
                              emailcontroller.text.trim(),
                              passwordcontroller.text.trim(),
                            );
                          }
                        },
                        child: Text('SignUp'),
                      );
              },
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: .center,
              children: [
                Text("Already have an account?"),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.all(5)),
                  onPressed: () {
                    Navigator.pushNamed(context, RoutesHelper.loginScreen);
                  },
                  child: Text('Login Now'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
