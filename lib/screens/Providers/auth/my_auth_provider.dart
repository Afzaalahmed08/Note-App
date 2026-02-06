import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:note_app/main.dart';
import 'package:note_app/models/user_models.dart';
import 'package:note_app/utils/Routes_helper.dart';
import 'package:note_app/utils/showmsg.dart';

class MyAuthProvider with ChangeNotifier{
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore database = FirebaseFirestore.instance;
  bool loading = false;

  MyAuthProvider(){
   nextScreen();
  }

  void nextScreen()async{
   await Future.delayed(Duration(seconds: 3));
   if(auth.currentUser == null){
    Navigator.pushReplacementNamed(navigatorKey.currentContext!, RoutesHelper.loginScreen);
   }else{
    Navigator.pushNamedAndRemoveUntil(
      navigatorKey.currentContext!, RoutesHelper.homeScreen, (route) => false,);
   }
  }
  
  void login(String email, String password)async{
    _loading(true);
     try{
      await auth.signInWithEmailAndPassword(email: email.trim(), password: password.trim());
      Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!, RoutesHelper.homeScreen,(route) => false,);
     }on FirebaseAuthException catch(e){
      showMsg(e.message);
     }
     catch(e){
      showMsg(e.toString());
     }finally{
      _loading(false);
     }
  }

  
  
  void signUp(String name, String email, String password)async{
  _loading(true);
     try{
      final result = await auth.createUserWithEmailAndPassword(email: email.trim(), password: password.trim());
      UserModel user = UserModel(
        result.user!.uid, 
        email, 
        password, 
        DateTime.now()
        );

        await database.collection('users').doc(result.user!.uid).set(user.toMap());
        Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!, RoutesHelper.homeScreen,(route) => false,);
     }on FirebaseAuthException catch(e){
      showMsg(e.message);
     }
     catch(e){
      showMsg(e.toString());
     }finally{
      _loading(false);
     }
  }

  
  
  
  
  void forgotpassword(String email)async{
   _loading(true);
     try{
      await auth.sendPasswordResetEmail(email: email);
      showMsg('Password reset successfluy',);
     }on FirebaseAuthException catch(e){
      showMsg(e.message);
     }
     catch(e){
      showMsg(e.toString());
     }finally{
      _loading(false);
     }
  }

  void logOut()async{
     try{
       await auth.signOut();
       Navigator.pushNamedAndRemoveUntil(navigatorKey.currentContext!,
        RoutesHelper.loginScreen,
         (route) => false,
         );
     }on FirebaseAuthException catch(e){
      showMsg(e.message);
     }
     catch(e){
      showMsg(e.toString());
     }
  }


  _loading(bool value){
    loading = value;
    notifyListeners();
  }
}