import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:gumnamse/l10n/l10n.dart';
import 'package:gumnamse/page/login.dart';
import 'package:gumnamse/page/otp-verification.dart';
import 'package:gumnamse/page/register_detail_page.dart';
import 'package:gumnamse/page/select_location.dart';
import 'package:provider/provider.dart';
import 'package:gumnamse/page/localization_app_page.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:localstorage/localstorage.dart';
import 'package:gumnamse/provider/locale_provider.dart';
import 'package:gumnamse/page/survey.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  LocalStorage storage = LocalStorage('survey');

  runApp(MyApp());

  void runapp() {
    storage.ready.then((res) {
      runApp(MyApp());
    });
  }

  runapp();
}

class MyApp extends StatelessWidget {
  static final String title = 'Title';
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (context) => LocaleProvider(),
        builder: (context, child) {
          final provider = Provider.of<LocaleProvider>(context);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: title,
            theme: ThemeData(
              primarySwatch: Colors.blue,
            ),
            locale: provider.locale,
            supportedLocales: L10n.all,
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            home: LocalizationAppPage(),
            routes: <String, WidgetBuilder>{
              "/survey": (BuildContext context) => new Survey(),
              "/login": (BuildContext context) => new Login(),
              "/register_detail_page": (BuildContext context) =>
                  new RegisterDetailPage(),
              "/otp_verification_page": (BuildContext context) =>
                  new OtpVerificationPage(),
              "/select_language": (BuildContext context) =>
                  new LocalizationAppPage(),
              "/select_locations": (BuildContext context) =>
                  new SelectLocation(),
            },
          );
        },
      );
}
