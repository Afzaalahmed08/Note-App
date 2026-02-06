import 'package:flutter/material.dart';
import 'package:note_app/models/note_model.dart';
import 'package:note_app/screens/Update_Notes/update_notes_screen.dart';
import 'package:note_app/screens/add_Note_Screen/add_notes.dart';
import 'package:note_app/screens/auth/forgotpass_screen.dart';
import 'package:note_app/screens/auth/login_screen.dart';
import 'package:note_app/screens/auth/signUp_screen.dart';
import 'package:note_app/screens/home/home_screen.dart';
import 'package:note_app/screens/splash/splash_screen.dart';

class RoutesHelper {
  static String initial = '/';
  static String loginScreen = '/loginScreen';
  static String signUpScreen = '/signUpScreen';
  static String forgotPasswordScreen = '/ForgorPassScreen';
  static String homeScreen = '/homeScreen';
  static String addnewNoteScreen = '/addnewNoteScreen';
  static const String updateNoteScreen = '/updateNoteScreen';

  static Map<String, WidgetBuilder> routes()=>{
    initial :(context)=>SplashScreen(),
    loginScreen:(context)=>LoginScreen(),
    signUpScreen:(context)=>SignupScreen(),
    forgotPasswordScreen:(context)=>ForgotpasswordScreen(),
    homeScreen:(context)=>HomeScreen(),
    addnewNoteScreen:(context)=>AddNotescreen(),
  };

  static onGenerateRoute(RouteSettings settings){
    switch(settings.name){
        case updateNoteScreen:{
          NoteModel note = settings.arguments as NoteModel;
          return MaterialPageRoute(builder: (context) => UpdateNotesScreen(note: note),);
        }
    }
  }
}
