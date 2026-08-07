import 'package:chat_app/chat_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main()async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
 FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);



  // exit from native splash
  FlutterNativeSplash.remove();


  runApp(const ChatApp());
}

