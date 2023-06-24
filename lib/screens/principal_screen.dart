import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/show_doctors.dart';
import 'package:my_web_app/screens/show_guests.dart';
import 'package:my_web_app/screens/drug_screen.dart';
import 'package:my_web_app/screens/add_guest.dart';
import 'package:curved_drawer_fork/curved_drawer_fork.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:resizable_widget/resizable_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/home_screen.dart';
import 'package:my_web_app/screens/home_screen.dart';
import 'package:my_web_app/screens/about_us_screen.dart';
import 'package:my_web_app/screens/sign_in_screen.dart';



class UserName {
  String name1 = '';
  UserName(String name) {
    this.name1 = name;
  }
}

class PrincipalPage extends StatefulWidget {
  // final String user;
  static String id = 'principal_screen';
  const PrincipalPage({Key? key}) : super(key: key);

  @override
  State<PrincipalPage> createState() => _PrincipalPageState();
}

class _PrincipalPageState extends State<PrincipalPage> {

  final _auth = FirebaseAuth.instance;

  signOut() async {
    await _auth.signOut();
    Navigator.pushNamed(context, HomePage.id);
  }
  late String name;
  late String email;
  late String phone;
  late String message;
  int index = 4;
  double leftWidth = 75.0;
  int leftTextColor = 1;
  int leftBackgroundColor = 0;
  final List<Color> colorPallete = <Color>[
    Colors.brown.shade50,
    Colors.cyan.shade900,
  ];
  List<DrawerItem> _drawerItems = <DrawerItem>[
    DrawerItem(icon: Icon(Icons.people_alt_outlined), label: "guests"),
    DrawerItem(icon: Icon(Icons.add_comment_outlined),label: "add guest"),
    DrawerItem(icon: Icon(Icons.medical_information_outlined), label: "doctors"),
    DrawerItem(icon: Icon(Icons.vaccines),label:"drugs"),
    DrawerItem(icon: Icon(Icons.assignment_ind_outlined),label:"help"),
  ];
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery
        .of(context)
        .size
        .height;
    double width = MediaQuery
        .of(context)
        .size
        .width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, HomePage.id);
              },
              child: Text(
                'Home',
                style: TextStyle(color: Colors.amber.shade100),
              ),
            ),
            SizedBox(
              width: 10.0,
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AboutUsPage.id);
              },
              child: Text(
                'About us',
                style: TextStyle(color: Colors.amber.shade100),
              ),
            ),
            SizedBox(
              width: 10.0,
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'Contact Us',
                style: TextStyle(color: Colors.amber.shade100),
              ),
            ),
            SizedBox(
              width: 10.0,
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, SignUpPage.id);
              },
              child: Text(
                'sign in',
                style: TextStyle(color: Colors.amber.shade100),
              ),
            ),
          ],
        ),
      ),
      drawer: CurvedDrawer(
        index: index,
        width: leftWidth,
        color: colorPallete[leftBackgroundColor],
        buttonBackgroundColor: colorPallete[leftBackgroundColor],
        labelColor: colorPallete[leftTextColor],
        items: _drawerItems,
        onTap: (newIndex) {
          setState(() {
            index = newIndex ;
            if(index == 2){
              Navigator.pushNamed(context, ShowDoctors.id);
            }
            else if(index==4){
              Navigator.pushNamed(context, PrincipalPage.id);
            }
            else if(index==3){
              Navigator.pushNamed(context, DrugsSheet.id);
            }
            else if(index==0){
              Navigator.pushNamed(context, ShowGuests.id);
            }
            else if(index==1){
              Navigator.pushNamed(context, AddGuest.id);
            }
          });


        },
      ),
      body: ListView(
        children: [
          Column(
            // mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // SizedBox(height:50),
              // Text('Message Us',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 50.0,color: Colors.indigoAccent),),
              Container(
                    height: height * .8,
                    width: width * .9,
                    child: Image.asset('images/try1.jpg'),
                  ),

              Container(
                height: height * .7,
                width: width * .8,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.amber[100],
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                      ),
                      child: TextFormField(
                        textAlign: TextAlign.start,
                        keyboardType: TextInputType.text,
                        onChanged: (value) {
                          name = value;
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          labelText: 'Name',
                          floatingLabelStyle:
                          MaterialStateTextStyle.resolveWith(
                                  (Set<MaterialState> states) {
                                final Color color =
                                states.contains(MaterialState.error)
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.blueGrey.shade700;
                                return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                );
                              }),
                          labelStyle: MaterialStateTextStyle.resolveWith(
                                  (Set<MaterialState> states) {
                                final Color color =
                                states.contains(MaterialState.error)
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.blueGrey.shade700;
                                return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                );
                              }),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.amber[100],
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                      ),
                      child: TextFormField(
                        textAlign: TextAlign.start,
                        keyboardType: TextInputType.text,
                        onChanged: (value) {
                          email = value;
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          labelText: 'Email',
                          floatingLabelStyle:
                          MaterialStateTextStyle.resolveWith(
                                  (Set<MaterialState> states) {
                                final Color color =
                                states.contains(MaterialState.error)
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.blueGrey.shade700;
                                return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                );
                              }),
                          labelStyle: MaterialStateTextStyle.resolveWith(
                                  (Set<MaterialState> states) {
                                final Color color =
                                states.contains(MaterialState.error)
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.blueGrey.shade700;
                                return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                );
                              }),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.amber[100],
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                      ),
                      child: TextFormField(
                        textAlign: TextAlign.start,
                        keyboardType: TextInputType.text,
                        onChanged: (value) {
                          phone = value;
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          labelText: 'Phone Number',
                          floatingLabelStyle:
                          MaterialStateTextStyle.resolveWith(
                                  (Set<MaterialState> states) {
                                final Color color =
                                states.contains(MaterialState.error)
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.blueGrey.shade700;
                                return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                );
                              }),
                          labelStyle: MaterialStateTextStyle.resolveWith(
                                  (Set<MaterialState> states) {
                                final Color color =
                                states.contains(MaterialState.error)
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.blueGrey.shade700;
                                return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                );
                              }),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.amber[100],
                        borderRadius: BorderRadius.all(
                          Radius.circular(20),
                        ),
                      ),
                      child: TextFormField(
                        maxLines: 7,
                        textAlign: TextAlign.start,
                        keyboardType: TextInputType.text,
                        onChanged: (value) {
                          message = value;
                        },
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          labelText: 'Message',
                          floatingLabelStyle:
                          MaterialStateTextStyle.resolveWith(
                                  (Set<MaterialState> states) {
                                final Color color =
                                states.contains(MaterialState.error)
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.blueGrey.shade700;
                                return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                );
                              }),
                          labelStyle: MaterialStateTextStyle.resolveWith(
                                  (Set<MaterialState> states) {
                                final Color color =
                                states.contains(MaterialState.error)
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.blueGrey.shade700;
                                return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                );
                              }),
                        ),
                      ),
                    ),
                    // SizedBox(height:100),
                  ],
                ),
              ),
              SizedBox(width:30.0,),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top:10.0,bottom:10.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape:
                      StadiumBorder(),
                      primary: Colors.blueGrey[700],
                      onPrimary: Colors.white,
                      onSurface: Colors.amber[100],
                    ),
                    // Within the `FirstRoute` widget
                    onPressed: () {
                      Navigator.pushNamed(context, PrincipalPage.id);
                    },
                    child: Text(
                      'Send',
                      style: TextStyle(color: Colors.amber.shade100),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}