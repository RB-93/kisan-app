import 'dart:async';

import 'package:firebase_database/firebase_database.dart';

import '../helpers/logger.dart';

class FirebaseDatabaseUtil {
  static DatabaseReference? _rootRef;
  static FirebaseDatabaseUtil? _instance;

  static void destroyInstance() {
    logger.i("Destroying the current Firebase DB instance.");
    _instance = null;
  }

  factory FirebaseDatabaseUtil() {
    return _instance ??= FirebaseDatabaseUtil._internal();
  }

  FirebaseDatabaseUtil._internal() {
    logger.i("Creating all the refs.");
    FirebaseDatabase database;
    database = FirebaseDatabase.instance;
    database.setPersistenceEnabled(true);
    database.setPersistenceCacheSizeBytes(10000000);
    _rootRef = FirebaseDatabase.instance.ref();
  }

  DatabaseReference? get rootRef => _rootRef;

  DatabaseReference getUserRef() {
    return FirebaseDatabase.instance.ref().child("master-control");
  }

  Stream<dynamic> getModelStream(
      String databaseRefName, StreamTransformer streamTransformer) {
    DatabaseReference modelDBReference = _rootRef!.child(databaseRefName);
    Stream<dynamic> modelStream = modelDBReference.onValue;
    Stream<dynamic> modelStreamToReturn =
        modelStream.transform(streamTransformer);
    return modelStreamToReturn;
  }
}
