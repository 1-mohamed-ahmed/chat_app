import 'package:chat_app/chat_app.dart';
import 'package:chat_app/core/di/service_locator.dart' show setupServiceLocator;
import 'package:chat_app/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
// initialization firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    final setupFuture = setupServiceLocator();

    await setupFuture;
  runApp(const ChatApp());
}
