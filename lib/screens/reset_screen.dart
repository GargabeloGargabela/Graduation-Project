import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/used_components/textField_container.dart';
import 'package:my_web_app/used_components/signup_button.dart';


class ResetPassword extends StatefulWidget {

  static String id = 'reset_password_page';

  const ResetPassword({Key? key}) : super(key: key);

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {

  late String _email;
  final _auth = FirebaseAuth.instance;

  Future passwordReset() async {
    try{
      await _auth.sendPasswordResetEmail(email: _email);
      showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              content: Text('Password reset link sent! check your email'),
            );
          }
      );
    } catch (e) {
      print(e);
      showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              content: Text(e.toString()),
            );
          }
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back
          ),
          onPressed: (){
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'Reset page',
        ),
      ),
      body: Column(
        children: [
          TextFieldContainer(containerColor: Color(0xFFE1F5FE),
              onChanged: (value) {
            _email = value;
              },
              iconColor: Colors.black45,
              insertedHint: 'insert the confirmed email',
              insertedIcon: Icons.email),
          SizedBox(height: 10,),
          SignUpBotton(
              buttonColor: Colors.cyan,
              onPressed: passwordReset,
              // onPressed: () async {
              //   await _auth.sendPasswordResetEmail(email: _email);
              //
              //   Navigator.of(context).pop();
              // },
              buttonChild: Text(
                'Send Request'
              )
          ),
        ],
      ),
    );
  }
}
