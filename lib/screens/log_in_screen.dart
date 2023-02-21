import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:my_web_app/constants/constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/principal_screen.dart';
import 'package:my_web_app/screens/sign_in_screen.dart';
import 'package:my_web_app/used_components/textField_container.dart';
import 'package:my_web_app/used_components/signup_button.dart';
import 'package:my_web_app/constants.dart';
import 'package:my_web_app/screens/reset_screen.dart';
import 'package:my_web_app/used_components/password_textField_container.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LogInPage extends StatefulWidget {

  static String id = 'log_in_screen';

  const LogInPage({Key? key}) : super(key: key);

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {

  final _auth = FirebaseAuth.instance;

  late String email ;
  late String password;
  bool showPassword = true;

  bool _isLoading = false;

  Future<void> _googleSignIn() async {
    final googleSignIn = GoogleSignIn();
    final googleAccount = await googleSignIn.signIn();
    if(googleAccount != null) {
      final googleAuth = await googleAccount.authentication;
      if(googleAuth.accessToken != null && googleAuth.idToken != null) {
        try{
          await _auth.signInWithCredential(
            GoogleAuthProvider.credential(idToken: googleAuth.idToken,
            accessToken: googleAuth.accessToken)
          );
          Navigator.pushNamed(context, PrincipalPage.id);
        } on FirebaseException catch (e){
          showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  content: Text(
                    e.toString(),
                    style: TextStyle(
                        color: Colors.red
                    ),),
                );
              }
          );
        }
      }
      }
  }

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
                      TextFieldContainer(containerColor: Color(0xfff5f8fd),
                          insertedtype: TextInputType.emailAddress,
                          onChanged: (value) {
                        email = value;
                          },
                          iconColor: Colors.grey,
                          insertedHint: 'Email',
                          insertedIcon: Icons.email),
                      SizedBox(height: 15,),
                      PasswordTextFieldContainer(
                          containerColor: Color(0xfff5f8fd),
                          onChanged: (value) {
                            password = value;
                          },
                          obscureText: showPassword,
                          iconColor: Colors.grey,
                          insertedHint: "Password",
                          insertedIcon: Icons.vpn_key,
                          iconFunction: () {
                            if(showPassword == true){
                              setState(() {
                                showPassword = false;
                              });
                            } else {
                              setState(() {
                                showPassword = true;
                              });
                            }
                          }),
                      // TextFieldContainer(containerColor: Color(0xfff5f8fd),
                      //     onChanged: (value) {
                      //       password = value;
                      //     },
                      //     obscureText: true,
                      //     iconColor: Colors.grey,
                      //     insertedHint: "Password",
                      //     insertedIcon: Icons.vpn_key),
                    ],
                  ),
                ),
                SizedBox(height: 25,),
                Container(
                  alignment: Alignment.centerRight,
                  child: Container(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, ResetPassword.id);
                        },
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                              color: Colors.lightBlue[900],
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                  ),
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SignUpBotton(
                        buttonColor: Color(0xFF01579B),
                        onPressed:  () async {
                          try {
                            final user = await _auth.signInWithEmailAndPassword(email: email, password: password);
                            if (user != null ) {
                              Navigator.pushNamed(context, PrincipalPage.id);
                            }
                          } on FirebaseAuthException catch (e) {
                            if (e.code == 'user-not-found') {
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      content: Text(
                                        'No user found for that email.',
                                        style: TextStyle(
                                            color: Colors.red
                                        ),),
                                    );
                                  }
                              );
                            } else if (e.code == 'wrong-password') {
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      content: Text(
                                          'Wrong password provided for that user.',
                                          style: TextStyle(
                                          color: Colors.red
                                      ),),
                                    );
                                  }
                              );
                            }
                          }
                          catch (e) {
                            print(e);
                          }
                        },
                        buttonChild: Text(
                          "Log In",
                          style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.w700
                          ),
                        ),
                    ),
                    SizedBox(width: 10),
                    SignUpBotton(buttonColor: Color(0xfff5f8fd),
                        onPressed: () {
                          _googleSignIn();
                        },
                        buttonChild:  Row(
                          children: [
                            Text(
                              "Sign Up With",
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.blueGrey,
                                  fontWeight: FontWeight.w700),
                            ),
                            Image.asset('images/google.png',
                              height: 20,),
                          ],
                        ),
                    ),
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
