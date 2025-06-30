import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:treinamento_flutter/database/models/objectbox/objectbox.g.dart';

class ObjectBox {
  late final Store store;
  late final Admin admin;

  ObjectBox._create(this.store){
    if(kDebugMode && Admin.isAvailable()) admin = Admin(store);
  }

  static Future<ObjectBox> create() async {
    final dir = await getApplicationDocumentsDirectory();
    final dbPath = '${dir.path}/objectbox';

    // final dbDir = Directory(dbPath);
    //
    // if (await dbDir.exists()) {
    //   await dbDir.delete(recursive: true);
    // }

    final store = await openStore(directory: dbPath);

    return ObjectBox._create(store);
  }

}