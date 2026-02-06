import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:note_app/firebase_options.dart';
import 'package:note_app/screens/Providers/Note/note_provider.dart';
import 'package:note_app/screens/Providers/auth/my_auth_provider.dart';
import 'package:note_app/utils/Routes_helper.dart';
import 'package:provider/provider.dart';

 final scaffoldMessenger = GlobalKey<ScaffoldMessengerState>();
 final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MyAuthProvider(),lazy: false,),
        ChangeNotifierProvider(create:(context) => NoteProvider(), )
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: RoutesHelper.routes(),
        onGenerateRoute: (settings) => RoutesHelper.onGenerateRoute(settings),
        scaffoldMessengerKey: scaffoldMessenger,
        navigatorKey: navigatorKey,
      ),
      );
  }
}
