import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hommie_test/app/bindings/app_bindings.dart';
import 'package:hommie_test/data/services/token_secure_storage.dart';


import 'modules/main_nav/views/main_nav_view.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized(); 



  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: AppBindings(),
      home: const MainNavView(),
    );
  }
}
