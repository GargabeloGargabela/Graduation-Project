import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/show_doctors.dart';
import 'package:my_web_app/screens/show_guests.dart';
import 'package:my_web_app/screens/drug_screen.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:resizable_widget/resizable_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/home_screen.dart';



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
        actions: [
          TextButton(
              onPressed: () {
                signOut();
              },
              child: Icon(
                Icons.logout_outlined,
                color: Colors.white,
              ),
          )
        ],
      ),
        body: Center(
          child: ListView(
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: width * .32,
                        height: height * .3,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(50),
                                  )
                              )),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: width * .3 * .3,
                                height: height * .35,
                                child: CircleAvatar(
                                  backgroundImage: AssetImage('images/p1.jpg'),
                                  minRadius: 25,
                                  maxRadius: 57,),
                                // child: Image.asset(
                                //   'images/p1.jpg',
                                //   fit: BoxFit.fill,
                                // ),
                              ),
                              // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                              Column(
                                children: [
                                  AutoSizeText(
                                    'data',
                                    minFontSize: 11,
                                    maxFontSize: 30,
                                  ),
                                  AutoSizeText('data'),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      // Container(
                      //   width: width * .32,
                      //   height: height * .3,
                      //   child: ElevatedButton(
                      //     // style: ElevatedButton.styleFrom(shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(80.0))),
                      //     onPressed: () {},
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.start,
                      //       children: [
                      //         Container(
                      //             width: width * .3 * .3,
                      //             height: height * .35,
                      //             child: CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,)
                      //           // child: Image.asset(
                      //           //   'images/p1.jpg',
                      //           //   fit: BoxFit.fill,
                      //           // ),
                      //         ),
                      //         // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                      //         Column(
                      //           children: [
                      //             AutoSizeText(
                      //               'data',
                      //               minFontSize: 11,
                      //               maxFontSize: 30,
                      //             ),
                      //             AutoSizeText('data'),
                      //           ],
                      //         )
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      Container(
                        width: width * .32,
                        height: height * .3,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(50),
                                    // topRight: Radius.elliptical(10, 40)
                                    //  bottomLeft:, bottom left
                                    // bottomRight: bottom right
                                  )
                              )),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  width: width * .3 * .3,
                                  height: height * .35,
                                  child: CircleAvatar(
                                    backgroundImage: AssetImage(
                                        'images/p1.jpg'),
                                    minRadius: 25,
                                    maxRadius: 57,)
                                // child: Image.asset(
                                //   'images/p1.jpg',
                                //   fit: BoxFit.fill,
                                // ),
                              ),
                              // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                              Column(
                                children: [
                                  AutoSizeText(
                                    'data',
                                    minFontSize: 11,
                                    maxFontSize: 30,
                                  ),
                                  AutoSizeText('data'),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: width * .32,
                        height: height * .3,
                        child: ElevatedButton(
                          // style: ElevatedButton.styleFrom(shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(80.0))),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: width * .3 * .3,
                                height: height * .35,
                                child: CircleAvatar(
                                  backgroundImage: AssetImage('images/p1.jpg'),
                                  minRadius: 25,
                                  maxRadius: 57,),
                                // child: Image.asset(
                                //   'images/p1.jpg',
                                //   fit: BoxFit.fill,
                                // ),
                              ),
                              // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                              Column(
                                children: [
                                  AutoSizeText(
                                    'data',
                                    minFontSize: 11,
                                    maxFontSize: 30,
                                  ),
                                  AutoSizeText('data'),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      // Container(
                      //   width: width * .32,
                      //   height: height * .3,
                      //   child: ElevatedButton(
                      //     // style: ElevatedButton.styleFrom(shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(80.0))),
                      //     onPressed: () {},
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.start,
                      //       children: [
                      //         Container(
                      //             width: width * .3 * .3,
                      //             height: height * .35,
                      //             child: CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,)
                      //           // child: Image.asset(
                      //           //   'images/p1.jpg',
                      //           //   fit: BoxFit.fill,
                      //           // ),
                      //         ),
                      //         // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                      //         Column(
                      //           children: [
                      //             AutoSizeText(
                      //               'data',
                      //               minFontSize: 11,
                      //               maxFontSize: 30,
                      //             ),
                      //             AutoSizeText('data'),
                      //           ],
                      //         )
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      Container(
                        width: width * .32,
                        height: height * .3,
                        child: ElevatedButton(
                          // style: ElevatedButton.styleFrom(shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(80.0))),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  width: width * .3 * .3,
                                  height: height * .35,
                                  child: CircleAvatar(
                                    backgroundImage: AssetImage(
                                        'images/p1.jpg'),
                                    minRadius: 25,
                                    maxRadius: 57,)
                                // child: Image.asset(
                                //   'images/p1.jpg',
                                //   fit: BoxFit.fill,
                                // ),
                              ),
                              // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                              Column(
                                children: [
                                  AutoSizeText(
                                    'data',
                                    minFontSize: 11,
                                    maxFontSize: 30,
                                  ),
                                  AutoSizeText('data'),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.0,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: width * .32,
                        height: height * .3,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(50),
                                  )
                              )),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: width * .3 * .3,
                                height: height * .35,
                                child: CircleAvatar(
                                  backgroundImage: AssetImage('images/p1.jpg'),
                                  minRadius: 25,
                                  maxRadius: 57,),
                                // child: Image.asset(
                                //   'images/p1.jpg',
                                //   fit: BoxFit.fill,
                                // ),
                              ),
                              // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                              Column(
                                children: [
                                  AutoSizeText(
                                    'data',
                                    minFontSize: 11,
                                    maxFontSize: 30,
                                  ),
                                  AutoSizeText('data'),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      // Container(
                      //   width: width * .32,
                      //   height: height * .3,
                      //   child: ElevatedButton(
                      //     // style: ElevatedButton.styleFrom(shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(80.0))),
                      //     onPressed: () {},
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.start,
                      //       children: [
                      //         Container(
                      //             width: width * .3 * .3,
                      //             height: height * .35,
                      //             child: CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,)
                      //           // child: Image.asset(
                      //           //   'images/p1.jpg',
                      //           //   fit: BoxFit.fill,
                      //           // ),
                      //         ),
                      //         // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                      //         Column(
                      //           children: [
                      //             AutoSizeText(
                      //               'data',
                      //               minFontSize: 11,
                      //               maxFontSize: 30,
                      //             ),
                      //             AutoSizeText('data'),
                      //           ],
                      //         )
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      Container(
                        width: width * .32,
                        height: height * .3,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(50,),
                                  )
                              )),
                          onPressed: () {},
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  width: width * .3 * .3,
                                  height: height * .35,
                                  child: CircleAvatar(
                                    backgroundImage: AssetImage(
                                        'images/p1.jpg'),
                                    minRadius: 25,
                                    maxRadius: 57,)
                                // child: Image.asset(
                                //   'images/p1.jpg',
                                //   fit: BoxFit.fill,
                                // ),
                              ),
                              // CircleAvatar(backgroundImage: AssetImage('images/p1.jpg'),minRadius: 25,maxRadius: 57,),
                              Column(
                                children: [
                                  AutoSizeText(
                                    'data',
                                    minFontSize: 11,
                                    maxFontSize: 30,
                                  ),
                                  AutoSizeText('data'),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}