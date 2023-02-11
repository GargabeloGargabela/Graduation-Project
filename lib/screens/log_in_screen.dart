import 'package:flutter/material.dart';
import 'package:my_web_app/constants/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/principal_screen.dart';
import 'package:my_web_app/screens/sign_in_screen.dart';

class LogInPage extends StatefulWidget {

  static String id = 'log_in_screen';

  const LogInPage({Key? key}) : super(key: key);

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {

  final _auth = FirebaseAuth.instance;

  late String email;
  late String password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE1F5FE),
      body: SingleChildScrollView(
        child: Container(
          alignment: Alignment.bottomCenter,
          child: Container(
            padding: EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 180,
                      width: 600,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.asset('images/friendship.png'),
                      ),
                    )
                  ],
                ),
                SizedBox(height: 60,),
                // From here the login Credentials start.
                Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 300),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(0xFFE1F5FE),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset: Offset(0, 3),
                        ),
                      ]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 3),
                          child: Text(
                            "Login",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w800),
                          )
                      ),
                      SizedBox(height: 5,),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2, vertical: 5),
                        decoration: BoxDecoration(
                            color: Color(0xfff5f8fd),
                            borderRadius:
                            BorderRadius.all(Radius.circular(20)),
                        ),
                        child: TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          textAlign: TextAlign.center,
                          onChanged: (value) {
                            email = value;
                          },
                          decoration: InputDecoration(
                            hintText: "Email",
                            border: InputBorder.none,
                            prefixIcon: Icon(
                              Icons.email,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15,),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2, vertical: 5),
                        decoration: BoxDecoration(
                            color: Color(0xfff5f8fd),
                            borderRadius:
                            BorderRadius.all(Radius.circular(20))),
                        child: TextFormField(
                          textAlign: TextAlign.center,
                          onChanged: (value) {
                            password = value;
                          },
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: "Password",
                            border: InputBorder.none,
                            prefixIcon:
                            Icon(Icons.vpn_key, color: Colors.grey),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25,),
                Container(
                  alignment: Alignment.centerRight,
                  child: Container(
                      child: Text(
                        "Forgot Password?",
                        style: TextStyle(
                            color: Colors.lightBlue[900],
                            fontWeight: FontWeight.w500),
                      ),
                  ),
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 3,
                        padding: EdgeInsets.symmetric(
                            vertical: 15, horizontal: 50),
                        backgroundColor: Colors.lightBlue[900],
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: Colors.white70),
                          borderRadius: BorderRadius.all(Radius.circular(30)),
                        )
                      ),
                      onPressed: () async {
                        try {
                          final user = await _auth.signInWithEmailAndPassword(email: email, password: password);
                          if (user != null ) {
                            Navigator.pushNamed(context, PrincipalPage.id);
                          }
                        } catch (e) {
                          print(e);
                        }
                      },
                        child: Text(
                          "Sign In",
                          style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.w700
                          ),
                        ),
                    ),
                    SizedBox(width: 10),
                    GestureDetector(
                      //Signin with google button.
                      onTap: () {

                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5
                        ),
                        decoration: BoxDecoration(
                            color: Color(0xfff5f8fd),
                            borderRadius:
                            BorderRadius.all(Radius.circular(20)),
                            boxShadow: [
                              BoxShadow(
                                //Created this shadow for looking elevated.
                                //For creating like a card.
                                  color: Colors.black12,
                                  offset: Offset(0.0, 18.0), // This offset is for making the the lenght of the shadow and also the brightness of the black color try seeing it by changing its values.
                                  blurRadius: 15.0
                              ),
                              BoxShadow(
                                  color: Colors.black12,
                                  offset: Offset(0.0, -04.0),
                                  blurRadius: 10.0
                              ),
                            ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .center, // I had added main axis allignment to be center to make to be at the center.
                          children: [
                            Text(
                              "Sign In With",
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.deepPurpleAccent,
                                  fontWeight: FontWeight.w700),
                            ),
                            Image.asset(
                              'images/google.png',
                              height: 40,
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?"),
                    SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, SignUpPage.id);
                      },
                      child: Container(
                        child: Text("Register now",
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.lightBlue[900])),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// class LogInPage extends StatefulWidget {
//
//   static String id = 'log_in_screen';
//
//   const LogInPage({Key? key}) : super(key: key);
//
//   @override
//   State<LogInPage> createState() => _LogInPageState();
// }
//
// class _LogInPageState extends State<LogInPage> {
//
//   final _auth = FirebaseAuth.instance;
//
//   late String email;
//   late String password;
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Log in',
//           style: TextStyle(
//             fontSize: 30.0,
//           ),
//         ),
//       ),
//
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             TextField(
//               textAlign: TextAlign.center,
//               keyboardType: TextInputType.emailAddress,
//               onChanged: (value) {
//                 email = value;
//               },
//               decoration: InputDecoration(hintText: 'Enter your Email'),
//             ),
//             SizedBox(
//               height: 8.0,
//             ),
//             TextField(
//               textAlign: TextAlign.center,
//               obscureText: true,
//               onChanged: (value) {
//                 password = value;
//               },
//               decoration: InputDecoration(hintText: 'Enter your password'),
//             ),
//             SizedBox(height: 24.0,),
//             Material(
//               elevation: 5.0,
//               color: Colors.lightBlueAccent,
//               borderRadius: BorderRadius.circular(30.0),
//               child: MaterialButton(
//                 minWidth: 200.0,
//                 height: 42.0,
//                 onPressed: () async {
//                   try {
//                     final user = await _auth.signInWithEmailAndPassword(email: email, password: password);
//                     if (user != null ) {
//                       Navigator.pushNamed(context, PrincipalPage.id);
//                     }
//                   } catch (e) {
//                     print(e);
//                   }
//                 },
//                 child: Text(
//                   'Log in',
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
