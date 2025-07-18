import '../data/repository/repository_module.dart';
import '../data/service/service_module.dart';
import '../ui/detail/detail_module.dart';
import '../ui/home/home_module.dart';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get_it/get_it.dart';

Future<void> setupInjections() async {
  GetIt.instance.registerSingleton(Dio());
  GetIt.instance.registerSingleton(await SharedPreferences.getInstance());

  ServiceModule.injections();
  RepositoryModule.injections();

  HomeModule.injections();
  DetailModule.injections();
}