import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/show_doctors.dart';
import 'package:my_web_app/screens/show_guests.dart';
import 'package:my_web_app/screens/drug_screen.dart';

class UserName {
  String name1 = '';
  UserName(String name){
    this.name1 = name;
  }
}

class PrincipalPage extends StatefulWidget {

  static String id = 'principal_screen';
  // final String user;

  const PrincipalPage({Key? key}) : super(key: key);

  @override
  State<PrincipalPage> createState() => _PrincipalPageState();
}

class _PrincipalPageState extends State<PrincipalPage> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome'),
        leading: PopupMenuButton(
          icon: Icon(
            FontAwesomeIcons.bars,
          ),
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 1,
              child: Row(
                children: [
                  Container(
                    child: Icon(
                      FontAwesomeIcons.users,
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                  SizedBox(width: 10.0,),
                  Text('The guests',
                    style: TextStyle(
                      color: Colors.lightBlueAccent,
                    ),),
                ],
              ),
            ),
            PopupMenuItem(
              value: 2,
              child: Row(
                children: [
                  Container(
                    child: Icon(
                      FontAwesomeIcons.userDoctor,
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                  SizedBox(width: 10.0,),
                  Text('The Doctors',
                    style: TextStyle(
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                ],
              ),
            ),
            PopupMenuItem(
              value: 3,
              child: Row(
                children: [
                  Container(
                    child: Icon(
                      FontAwesomeIcons.pills,
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                  SizedBox(width: 10.0,),
                  Text('The Drugs',
                    style: TextStyle(
                      color: Colors.lightBlueAccent,
                    ),
                  ),
                ],
              ),
            ),

          ],
          onSelected: (int menu) {
            if(menu == 1) {
              Navigator.pushNamed(context, ShowGuests.id);
            } else if (menu == 2) {
              Navigator.pushNamed(context, ShowDoctors.id);
            } else if (menu == 3) {
              Navigator.pushNamed(context, DrugsSheet.id);
            }
          },
        ),
      ),
    );
  }
}
