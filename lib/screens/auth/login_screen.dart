import 'package:flutter/material.dart';
import 'package:note_app/screens/Providers/auth/my_auth_provider.dart';
import 'package:note_app/utils/Routes_helper.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Login',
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
            Image.asset('assets/images/icon1.png',height: 130,),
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
                return null;
              },
            ),
            SizedBox(height: 30),
            Consumer<MyAuthProvider>(
              builder: (context,provider, child) {
                return provider.loading? Center(
                  child: CircularProgressIndicator(),
                  ) :
                 ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFfec933),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    if (formkey.currentState!.validate()) {
                      provider.login(emailcontroller.text, passwordcontroller.text);
                    }
                  },
                  child: Text('Login'),
                );
              }
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: .end,
              children: [
                TextButton(onPressed: () {
                  Navigator.pushNamed(context, RoutesHelper.forgotPasswordScreen);
                }, child: Text('Forgot Password?')),
              ],
            ),
            
            Row(
              mainAxisAlignment: .center,
              children: [
                Text("You don't have any account?"),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.all(5)),
                  onPressed: () {
                    Navigator.pushNamed(context, RoutesHelper.signUpScreen);
                  },
                  child: Text('SignUp Now!'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
