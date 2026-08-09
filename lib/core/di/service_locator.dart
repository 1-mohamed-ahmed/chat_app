import 'package:chat_app/core/helper/cache_helper.dart';
import 'package:chat_app/features/auth/data/dataService/firebase_service.dart';
import 'package:chat_app/features/auth/data/dataService/firestore_service.dart';
import 'package:chat_app/features/auth/data/repository/auth_repo_impl.dart';
import 'package:chat_app/features/auth/domain/auth_repo.dart';
import 'package:chat_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future <void> setupServiceLocator() async{
  final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  // local Storage
  getIt.registerLazySingleton<SharedPreferences>(()=> sharedPreferences);
  getIt.registerLazySingleton<CacheHelper>(()=> CacheHelper(sharedPreferences: getIt<SharedPreferences>()));
  
  // firebase
  getIt.registerLazySingleton<FirebaseFirestore>(()=> FirebaseFirestore.instance);
  getIt.registerLazySingleton<FirebaseAuth>(()=> FirebaseAuth.instance);
  // login injuction
  getIt.registerLazySingleton<FirestoreService>(()=> FirestoreService(firebaseFirestore: getIt<FirebaseFirestore>()));
  getIt.registerLazySingleton<FirebaseService>(()=> FirebaseService(  firebaseAuth: getIt<FirebaseAuth>()));
  getIt.registerLazySingleton<AuthRepo>(()=> AuthRepoImpl(firebaseService: getIt<FirebaseService>(), firestoreService: getIt<FirestoreService>()));
  getIt.registerFactory<AuthCubit>(()=> AuthCubit(authRepo: getIt<AuthRepo>()));



}