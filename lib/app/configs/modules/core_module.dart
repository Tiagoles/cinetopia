import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:treinamento_flutter/app/data/services/core/clients/client_http.dart';
import 'package:treinamento_flutter/app/data/services/core/connectivity_service.dart';
import 'package:treinamento_flutter/app/data/services/core/database_service.dart';
import 'package:treinamento_flutter/app/data/services/core/local_storage/secure_storage.dart';
import 'package:treinamento_flutter/app/data/services/core/local_storage/shared_preferences_storage.dart';
import 'package:treinamento_flutter/app/plugins/notification_service.dart';

class CoreModule extends Module {

  @override
  void exportedBinds(Injector i) {
    i.addSingleton(DatabaseService.new);
    i.add(FlutterLocalNotificationsPlugin.new);
    i.addSingleton(NotificationService.new);
    i.add(FlutterSecureStorage.new);
    i.add(SharedPreferencesStorage.new);
    i.add(SecureStorage.new);
    i.addSingleton(Connectivity.new);
    i.addSingleton(ConnectivityService.new);
    i.addSingleton(HttpClient.new);
    i.addSingleton(BaseOptions.new);
    i.addSingleton(() => Dio(i.get<BaseOptions>()));
    i.addSingleton<ClientHttp>(ClientHttp.new, key: 'client_http');
  }

}