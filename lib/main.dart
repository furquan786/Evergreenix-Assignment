import 'package:ever_login/Resources/Routes/routes.dart';
import 'package:ever_login/Utils/binding.dart';
import 'package:ever_login/Views/HomeView/homeView.dart';
import 'package:ever_login/Views/LoginView/loginView.dart';
import 'package:ever_login/Views/SignUpView/signUpView.dart';
import 'package:ever_login/Views/SplashView/splashView.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'W_Community',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      builder: (context, myWidget) {
        myWidget = FlutterSmartDialog.init()(context, myWidget);
        myWidget = EasyLoading.init()(context, myWidget);
        return myWidget;
      },
      getPages: [
        GetPage(
          name: AppRoutes.splashRoute,
          page: () => SplashView(),
          binding: SplashBinding(),
        ),
        GetPage(
          name: AppRoutes.loginRoute,
          page: () => LoginView(),
          binding: LoginBinding(),
        ),
        GetPage(
          name: AppRoutes.signUpRoute,
          page: () => SignUpView1(),
          binding: SignupBinding(),
        ),
        GetPage(
          name: AppRoutes.homeRoute,
          page: () => HomeView(),
          binding: HomeBinding(),
        ),
      ],
      initialRoute: AppRoutes.splashRoute,
      // home: LoginView(),
      // navigatorKey: locator<NavigationService>().navigatoryKey,
    );
  }
}
