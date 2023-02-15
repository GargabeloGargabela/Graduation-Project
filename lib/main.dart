import 'package:flutter/material.dart';
import 'package:my_web_app/screens/home_screen.dart';
import 'package:my_web_app/screens/about_us_screen.dart';
import 'package:my_web_app/screens/add_guest.dart';
import 'package:my_web_app/screens/show_doctors.dart';
import 'package:my_web_app/screens/contact_us_screen.dart';
import 'package:my_web_app/screens/log_in_screen.dart';
import 'package:my_web_app/screens/principal_screen.dart';
import 'package:my_web_app/screens/sign_in_screen.dart';
import 'package:my_web_app/screens/show_guests.dart';
import 'package:my_web_app/screens/drug_screen.dart';
import 'package:my_web_app/screens/guest_details.dart';
import 'package:my_web_app/screens/show_doctors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:my_web_app/screens/reset_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const WebApp());
}

class WebApp extends StatelessWidget {
  const WebApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: Color(0xFFd9e5ff),
        // backgroundColor: Colors.brown[100],
        textTheme: TextTheme(
          bodyText1:TextStyle(color: Colors.white),
          bodyText2: TextStyle(color: Colors.green[900]),
        ),
      ),

      initialRoute: HomePage.id,

      routes: {
        HomePage.id: (context) => HomePage(),
        AboutUsPage.id: (context) => AboutUsPage(),
        ContactUsPage.id : (context) => ContactUsPage(),
        LogInPage.id: (context) =>LogInPage(),
        SignUpPage.id: (context) => SignUpPage(),
        PrincipalPage.id : (context) => PrincipalPage(),
        AddGuest.id :(context) => AddGuest(),
        ShowDoctors.id : (context) => ShowDoctors(),
        ShowGuests.id : (context) => ShowGuests(),
        DrugsSheet.id : (context) =>DrugsSheet(),
        ShowDoctors.id : (context) => ShowDoctors(),
        GuestDetails.id : (context) => GuestDetails(guestDetails: { }, docId: '',),
        ResetPassword.id : (context) =>ResetPassword(),

      },
    );
  }
}


