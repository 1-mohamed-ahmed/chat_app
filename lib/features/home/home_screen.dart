import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  FirebaseAuth firebaseAuth= FirebaseAuth.instance;
  @override
  void initState() {
    super.initState();
    print(firebaseAuth.currentUser!.emailVerified);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,

      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        Text("Hellow Iam mohamed"),
        Text("Hellow Iam mohamed"),
        Text("Hellow Iam mohamed"),
        Text("Hellow Iam mohamed"),
      ],),
    );
  }
}