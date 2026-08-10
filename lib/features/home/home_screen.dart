import 'package:chat_app/core/di/service_locator.dart';
import 'package:chat_app/features/auth/data/dataService/firestore_service.dart';
import 'package:chat_app/features/auth/data/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  FirestoreService firestoreService = getIt<FirestoreService>();

  Future<void> getuser() async {
    //  DocumentSnapshot? doc =await firebaseFirestore.collection("users").doc(firebaseAuth.currentUser!.uid).get();

    UserModel? user = await firestoreService.getUser(
      firebaseAuth.currentUser!.uid,
    );
    print("===================");
    print("Email verified : ${firebaseAuth.currentUser!.emailVerified}");
    print(user?.name ?? "Name is null ");
    print(user?.email ?? "email is null ");
    print(user?.id ?? "id is null ");
    print(user?.isOnline ?? "isOnline is null ");
    print(user?.createdAt ?? "createdAt is null ");
    print(user?.lastSeen ?? "lastSeen is null ");
    print("===================");

    //  final Object? data = doc.data();

    // print(data["name"]);
  }

  @override
  void initState() {
    super.initState();
    getuser();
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
        ],
      ),
    );
  }
}
