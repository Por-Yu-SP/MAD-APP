import 'package:flutter/material.dart';
import 'package:mad_project_v1/fitServices.dart';
import 'package:mad_project_v1/signIn.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/services.dart';



void main()
async{
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
  );
  
  await fitservices.getAllProfile();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky); //doesnt work really well, nav bar blocking the buttons
  
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
    home:SignIn()
  ));
}