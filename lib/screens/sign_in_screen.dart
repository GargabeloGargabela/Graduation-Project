import 'package:flutter/material.dart';
import 'package:my_web_app/constants.dart';
import 'package:my_web_app/screens/principal_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/log_in_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_web_app/components_widgets/sign_in_with_google.dart';

class SignUpPage extends StatefulWidget {

  static String id = 'sign_up_screen';



  const SignUpPage({Key? key}) : super(key: key);

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  final _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  late String email;
  late String password;
  late String userName;
  late String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE1F5FE),
      body: SingleChildScrollView(
        //we are adding this so that we can scroll when KeyBoard PopsUp.
        child: Container(
          //height: MediaQuery.of(context).size.height,
          alignment: Alignment.topCenter,
          child: Container(
            padding: EdgeInsets.all(30),
            child: Column(
                mainAxisSize: MainAxisSize.min,
              children: [
                Form(
                    child: Column(
                      children: [
                        Stack(
                          //I added stack so that i can position it anywhere i want with the coordinates like left ,right,bottom.
                          children: [
                            Positioned(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: Image.asset('images/talking.png'),
                                ),
                            ),
                          ],
                        ),
                        //The Username,Email,Password Input fields.
                        SizedBox(height: 20),
                        Container(
                          padding: EdgeInsets.all(10),
                          margin: EdgeInsets.symmetric(horizontal: 300),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color(0xffe1e2e3),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 5,
                                  blurRadius: 7,
                                  offset: Offset(0, 3),
                                ),
                              ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 5),
                                decoration: BoxDecoration(
                                    color: Color(0xfff5f8fd),
                                    borderRadius: BorderRadius.all(Radius.circular(20),
                                    ),
                                ),
                                child: TextFormField(
                                  textAlign: TextAlign.center,
                                  keyboardType: TextInputType.text,
                                  onChanged: (value) {
                                    userName = value;
                                  },
                                  decoration: InputDecoration(
                                      hintText: "Username",
                                      border: InputBorder.none
                                  ),
                                ),
                              ),
                              SizedBox(height: 10.0,),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Color(0xfff5f8fd),
                                  borderRadius: BorderRadius.all(Radius.circular(20),
                                  ),
                                ),
                                child: TextFormField(
                                  keyboardType: TextInputType.emailAddress,
                                  textAlign: TextAlign.center,
                                  onChanged: (value) {
                                    email = value;
                                  },
                                  decoration: InputDecoration(
                                      hintText: "Your email",
                                      border: InputBorder.none
                                  ),
                                ),
                              ),
                              SizedBox(height: 10.0,),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Color(0xfff5f8fd),
                                  borderRadius: BorderRadius.all(Radius.circular(20),
                                  ),
                                ),
                                child: TextFormField(
                                  textAlign: TextAlign.center,
                                  obscureText: true,
                                  onChanged: (value) {
                                    password = value;
                                  },
                                  decoration: InputDecoration(
                                      hintText: "Your password",
                                      border: InputBorder.none
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                ),
                SizedBox(height: 30.0,),
                //Raised Buttons of sigup will appear.
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                        style:ElevatedButton.styleFrom(
                          elevation: 13,
                          padding: EdgeInsets.symmetric(
                              vertical: 15, horizontal: 55),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Colors.white70),
                            borderRadius:
                            BorderRadius.all(Radius.circular(20)),
                          ),
                          backgroundColor: Colors.lightBlue[900],
                        ),
                      onPressed: () async {
                        try{
                          final newUser = await _auth.createUserWithEmailAndPassword(email: email, password: password);
                          if(newUser != null){
                             Navigator.pushNamed(context, PrincipalPage.id);
                            //Navigator.push(context, MaterialPageRoute(builder: (context) => PrincipalPage()));
                          }
                        } catch (e) {
                          print(e);
                        }
                      },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.w700),
                        ),
                    ),
                    SizedBox(width: 5,),
                    ElevatedButton(
                      style:ElevatedButton.styleFrom(
                        elevation: 13,
                        padding: EdgeInsets.symmetric(
                            vertical: 15, horizontal: 55),
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: Colors.white70),
                          borderRadius:
                          BorderRadius.all(Radius.circular(20)),
                        ),
                        backgroundColor: Colors.lightBlue[900],
                      ),
                      onPressed: () {

                      },
                      child: Row(
                        children: [
                          Text(
                            "Sign Up With",
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.lightBlueAccent[700],
                                fontWeight: FontWeight.w700),
                          ),
                          Image.asset('images/google.png',
                          height: 40,),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account?'),
                    SizedBox(width: 10),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, LogInPage.id);
                      },
                      child: Container(
                        child: Text('Log in',
                        style: TextStyle(
                            fontWeight: FontWeight.w900,
                            color: Colors.lightBlueAccent[700],
                            fontSize: 18
                        ),
                        ),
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


// class SignUpPage extends StatefulWidget {
//
//   static String id = 'sign_up_screen';
//
//   const SignUpPage({Key? key}) : super(key: key);
//
//   @override
//   State<SignUpPage> createState() => _SignUpPageState();
// }
//
// class _SignUpPageState extends State<SignUpPage> {
//   final _auth = FirebaseAuth.instance;
//
//   late String email;
//   late String password;
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Sign up',
//           style: TextStyle(
//             fontSize: 30.0,
//           ),
//         ),
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           TextField(
//               keyboardType: TextInputType.emailAddress,
//               textAlign: TextAlign.center,
//               onChanged: (value) {
//                 email = value;
//               },
//               decoration: InputDecoration(hintText: 'Enter your Email')
//           ),
//           SizedBox(
//             height: 8.0,
//           ),
//           TextField(
//             textAlign: TextAlign.center,
//             obscureText: true,
//             onChanged: (value) {
//               password = value;
//             },
//             decoration: InputDecoration(hintText: 'Enter your password'),
//           ),
//           SizedBox(
//             height: 24.0,
//           ),
//           Material(
//             elevation: 5.0,
//             color: Colors.lightBlueAccent,
//             borderRadius: BorderRadius.circular(30.0),
//             child: MaterialButton(
//               minWidth: 200.0,
//               height: 42.0,
//               onPressed: () async {
//                 try{
//                   final newUser = await _auth.createUserWithEmailAndPassword(email: email, password: password);
//                   if(newUser != null){
//                     Navigator.pushNamed(context, PrincipalPage.id);
//                   }
//                 } catch (e) {
//                   print(e);
//                 }
//               },
//               child: Text(
//                 'Sign Up'
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
