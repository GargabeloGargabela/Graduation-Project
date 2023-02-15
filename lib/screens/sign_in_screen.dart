import 'package:flutter/material.dart';
import 'package:my_web_app/constants/constants.dart';
import 'package:my_web_app/screens/principal_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/log_in_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_web_app/components_widgets/sign_in_with_google.dart';
import 'package:my_web_app/used_components/main_Button.dart';
import 'package:my_web_app/used_components/textField_container.dart';
import 'package:my_web_app/used_components/signup_button.dart';
import 'package:my_web_app/used_components/password_textField_container.dart';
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

  bool showPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFd6dcff),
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
                              color: Color(0xFFd6dcff),
                          ),
                          child: Column(
                            children: [
                              TextFieldContainer(containerColor: Color(0xFFE1F5FE),
                                  insertedtype: TextInputType.text,
                                  onChanged:  (value) {
                                    userName = value;
                                  },
                                  iconColor: Colors.black45,
                                  insertedHint: 'Please Enter Your Username',
                                  insertedIcon: Icons.supervised_user_circle),
                              SizedBox(height: 10.0,),
                              TextFieldContainer(containerColor: Color(0xFF9FA8DA),
                                  insertedtype: TextInputType.emailAddress,
                                  onChanged:  (value) {
                                    email = value;
                                  },
                                  iconColor: Colors.black45,
                                  insertedHint: 'Please Enter Your Email',
                                  insertedIcon: Icons.email),
                              SizedBox(height: 10.0,),
                              PasswordTextFieldContainer(
                                  containerColor: Color(0xFFE0E0E0),
                                  obscureText: showPassword,
                                  onChanged: (value) {
                                    password = value;
                                  },
                                  iconColor: Colors.black45,
                                  insertedHint: 'Please Enter Your Password',
                                  insertedIcon: Icons.password,
                                  iconFunction:  () {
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
                    SignUpBotton(
                        buttonColor: Color(0xFF9FA8DA),
                        onPressed:  () async {
                          try{
                            final newUser = await _auth.createUserWithEmailAndPassword(email: email, password: password);
                            if(newUser != null){
                              Navigator.pushNamed(context, PrincipalPage.id);
                              //Navigator.push(context, MaterialPageRoute(builder: (context) => PrincipalPage()));
                            }
                          } on FirebaseException catch (e) {
                            print(e);
                            if(e.code == 'weak-password'){
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    content: Text(
                                    'The password provided is too weak.',
                                      style: TextStyle(
                                          color: Colors.red
                                      ),
                                    ),
                                  );
                                }
                              );
                            } else if(e.code == 'email-already-in-use'){
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      content: Text(
                                        'The account already exists for that email.',
                                        style: TextStyle(
                                            color: Colors.red
                                        ),
                                      ),
                                    );
                                  }
                              );
                            }
                          }
                        },
                        buttonChild: Text(
                          'Sign up',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.w700
                          ),
                        ),),
                    SizedBox(width: 5,),
                    SignUpBotton(
                        buttonColor: Color(0xFF9FA8DA),
                        onPressed:  () {

                        },
                        buttonChild: Row(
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