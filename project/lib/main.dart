import 'package:firebase_core/firebase_core.dart';
//firebase ke basic function ko flutter app me use karni ki lyi zarori ha
import 'package:flutter/material.dart';
import 'package:project/UI/splash_screen.dart';
import 'package:project/firebase_options.dart';
//ye file usayally fire base cli create karta ha
//CLI command line interface
//Cli is a text based tool .where we wrote commonad to run software

void main() async {
  //this widget ensure that flutter sysytem are properly initialize
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //the first thinfg intialize the firebase while in bracket it show that for android ios web have separte configuaratio

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const SplashScreen(),
    );
  }
}
