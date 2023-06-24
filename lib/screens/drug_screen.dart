import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_web_app/screens/drug_details.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/principal_screen.dart';
import 'package:my_web_app/screens/add_guest.dart';
import 'package:curved_drawer_fork/curved_drawer_fork.dart';
import 'package:my_web_app/screens/show_guests.dart';
import 'package:my_web_app/screens/show_doctors.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/home_screen.dart';
// import 'package:my_web_app/screens/drug_details.dart';
import 'package:my_web_app/screens/editGuest/edit_specific_drug.dart';
class DrugsSheet extends StatefulWidget {

  static String id = 'drugs_screen';

  DrugsSheet({Key? key}) : super(key: key){
    _stream = _reference.snapshots();
  }

  CollectionReference _reference = FirebaseFirestore.instance.collection('Drugs');

  late Stream<QuerySnapshot> _stream;

  @override
  State<DrugsSheet> createState() => _DrugsSheetState();
}

class _DrugsSheetState extends State<DrugsSheet> {

  String name = '';
  int index = 3;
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
    // DrawerItem(icon: Icon(Icons.assignment_ind_outlined),label:"help"),
  ];
  final _auth = FirebaseAuth.instance;
  signOut() async {
    await _auth.signOut();
    Navigator.pushNamed(context, HomePage.id);
  }
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.0),
        child: AppBar(
          backgroundColor: Colors.cyan[900],
          title: Row(
            children: [
              TextButton(
                onPressed: (){
                  Navigator.pushNamed(context, ShowGuests.id);
                },
                child: Text('Guests',style: TextStyle(color: Colors.brown.shade50,fontWeight: FontWeight.bold),),
              ),
              SizedBox(width: 10.0,),
              TextButton(
                onPressed: (){
                  Navigator.pushNamed(context, ShowDoctors.id);
                },
                child: Text('Doctors',style: TextStyle(color: Colors.brown.shade50,fontWeight: FontWeight.bold),),
              ),
              SizedBox(width: 10.0,),
              TextButton(
                onPressed: (){
                  Navigator.pushNamed(context, DrugsSheet.id);
                },
                child: Text('Drugs',style: TextStyle(color: Colors.brown.shade50,fontWeight: FontWeight.bold,fontSize: 20.0),),
              ),
              SizedBox(width: 10.0,),
              TextButton(
                onPressed: (){
                  Navigator.pushNamed(context, AddGuest.id);
                },
                child: Text('Add Guest',style: TextStyle(color: Colors.brown.shade50,fontWeight: FontWeight.bold),),
              ),
            ],),
          actions: [
            Center(
              child: Row(
                children: [
                  SizedBox(
                    width: 200,
                    height: 40,
                    child: TextField(
                      style: TextStyle(fontSize: 15,color: Colors.brown.shade900),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.brown.shade50,
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.brown.shade900,
                        ),
                        hintText: 'Search',
                        border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(40))),
                        floatingLabelStyle: MaterialStateTextStyle.resolveWith(
                                (Set<MaterialState> states) {
                              final Color color = states.contains(MaterialState.error)
                                  ? Theme.of(context).colorScheme.error
                                  : Colors.brown.shade900;
                              return TextStyle(
                                  color: color, letterSpacing: 1.3, fontSize: 15);
                            }),
                        labelStyle: MaterialStateTextStyle.resolveWith(
                                (Set<MaterialState> states) {
                              final Color color = states.contains(MaterialState.error)
                                  ? Theme.of(context).colorScheme.error
                                  : Colors.brown.shade900;
                              return TextStyle(
                                  color: color,
                                  letterSpacing: 1.3,
                                  height: 80,
                                  fontSize: 20);
                            }),
                      ),
                      onChanged: (value) {
                        setState(() {
                          name = value;
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 10,),
                  SizedBox(
                    // width: 200,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: StadiumBorder(),
                        primary: Colors.brown.shade50,
                        onPrimary: Colors.white,
                        onSurface: Colors.amber.shade50,
                      ),
                      onPressed: () {
                        signOut();
                      },
                      child: Row(
                        children: [
                          Text('Sign out',style: TextStyle(color: Colors.cyan.shade900),),
                          Icon(
                            Icons.logout_outlined,
                            color: Colors.cyan.shade900,
                          ),
                        ],
                      ),
                    ),),
                ],
              ),
            ),
          ],
        ),
      ),
      body:Column(
        children: [
          SizedBox(height:10.0),
          Row(
            children: [
              SizedBox(width: (width-80)*.02,height: 1,child: ColoredBox(color: Colors.brown.shade800),),
              SizedBox( width: 80,child: Text('Drugs List',style: TextStyle(fontSize: 15,color:Colors.brown.shade800),)),
              SizedBox(width: (width-80)*.98,height: 1,child: ColoredBox(color: Colors.brown.shade800),),

            ],
          ),
          SizedBox(height:10.0),
          SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),
          // Table(
          //   columnWidths: {
          //     0: FlexColumnWidth(3),
          //     1: FlexColumnWidth(2),
          //     2: FlexColumnWidth(4),
          //   },
          //   border: TableBorder(
          //     top: BorderSide.none,
          //     bottom: BorderSide.none,
          //     left: BorderSide.none,
          //     right: BorderSide.none,
          //     verticalInside: BorderSide(
          //       width: 1,
          //       color: Colors.orangeAccent.shade100,
          //     ),
          //     horizontalInside: BorderSide(
          //       width: 1,
          //       color: Colors.orangeAccent.shade100,
          //     ),
          //   ),
          //   children: [
          //     TableRow(children: [
          //       Text(
          //         'Name',
          //         textScaleFactor: 2,
          //         style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blueGrey.shade700),
          //       ),
          //       Text('Serial number', textScaleFactor: 2,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blueGrey.shade700),),
          //       Text('Image', textScaleFactor: 2,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blueGrey.shade700),),
          //       // Text('Contacts', textScaleFactor: 2,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blueGrey.shade700),),
          //     ]),
          //   ],
          // ),
          ListTile(
            title:
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // SizedBox(width: 50,),
                SizedBox(
                  width: .25*width,
                  child: Text(
                    'Name',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  width: .25*width,
                  child: Text(
                    'Serial Number',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  width: .3*width,
                  child: Text(
                    'Drug Image',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),
          Expanded(
            child: StreamBuilder<QuerySnapshot> (
              stream: FirebaseFirestore.instance.collection('Drugs').orderBy('Drug Name').snapshots(),
              builder: (context, snapshots) {
                return (snapshots.connectionState == ConnectionState.waiting)
                    ? Center(
                  child: CircularProgressIndicator(),)
                    : ListView.builder(
                    itemCount: snapshots.data!.docs.length,
                    itemBuilder: (context, index){
                      var data = snapshots.data!.docs[index].data() as Map<String,dynamic>;

                      if(name.isEmpty){
                        return Column(
                          children: [
                            ListTile(
                              onTap: (){
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                    DrugsDetails(drugsDetails: data,),),);
                              },
                              // leading: CircleAvatar(foregroundImage: AssetImage('images/person.jpg'),),
                              title:
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: .25*width,
                                    child: AutoSizeText(
                                      data['Drug Name'],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.brown.shade800,
                                        fontSize: 16,
                                        // fontWeight: FontWeight.bold
                                      ),
                                      minFontSize: 10,

                                    ),
                                  ),
                                  SizedBox(
                                    width: .25*width,
                                    child: AutoSizeText(
                                      data['Drug Serial Number'],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.brown.shade800,
                                        fontSize: 16,
                                        // fontWeight: FontWeight.bold
                                      ),
                                      minFontSize: 10,
                                      // maxFontSize: 20,
                                    ),
                                  ),
                                  Container(
                                child: Image.network('${data['DrugImage']}',fit: BoxFit.fitHeight),
                                height: .25*height,
                                width: .3*width,
                              ),
                                ],
                              ),
                              trailing: IconButton(
                                onPressed: (){
                                  // Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                  //     EditThisDrug(thisDrug: data, DocItem:docItem, ItemId: itemID)));
                                },
                                icon: Icon(Icons.edit_outlined,color: Colors.brown.shade900,),alignment: Alignment.bottomLeft,),
                            ),
                            SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),

                          ],
                        );
                          // Table(
                          //   columnWidths: {
                          //     0: FlexColumnWidth(3),
                          //     1: FlexColumnWidth(2),
                          //     2: FlexColumnWidth(4),
                          //   },
                          //   border: TableBorder(
                          //     top: BorderSide(
                          //       width: 1.0,
                          //       color: Colors.orangeAccent,
                          //     ),
                          //     bottom: BorderSide.none,
                          //     left: BorderSide.none,
                          //     right: BorderSide.none,
                          //     verticalInside: BorderSide(
                          //       width: 1,
                          //       color: Colors.orangeAccent.shade100,
                          //     ),
                          //     horizontalInside: BorderSide(
                          //       width: 1,
                          //       color: Colors.orangeAccent.shade100,
                          //     ),
                          //   ),
                          //   // border: TableBorder(horizontalInside: BorderSide(width: 1, color: Colors.blue, style: BorderStyle.solid)),
                          //   children: [
                          //     TableRow(
                          //       children: [
                          //         Text(data['Drug Name'],
                          //             textScaleFactor: 1.5),
                          //         Text(data['Drug Serial Number'],
                          //             textScaleFactor: 1.5),
                          //         Container(
                          //
                          //           child: Image.network('${data['DrugImage']}',fit: BoxFit.cover,),
                          //           height: .25*height,
                          //         )
                          //
                          //       ],
                          //     ),
                          //   ],
                          // );
                      }
                      if(data['Drug Name'].toString().toLowerCase().startsWith(name.toLowerCase())){
                        return Column(
                          children: [
                            ListTile(
                              onTap: (){
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                    DrugsDetails(drugsDetails: data,),),);
                              },
                              // leading: CircleAvatar(foregroundImage: AssetImage('images/person.jpg'),),
                              title:
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: .25*width,
                                    child: AutoSizeText(
                                      data['Drug Name'],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.brown.shade800,
                                        fontSize: 16,
                                        // fontWeight: FontWeight.bold
                                      ),
                                      minFontSize: 10,

                                    ),
                                  ),
                                  SizedBox(
                                    width: .25*width,
                                    child: AutoSizeText(
                                      data['Drug Serial Number'],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.brown.shade800,
                                        fontSize: 16,
                                        // fontWeight: FontWeight.bold
                                      ),
                                      minFontSize: 10,
                                      // maxFontSize: 20,
                                    ),
                                  ),
                                  Container(
                                    child: Image.network('${data['DrugImage']}',fit: BoxFit.cover,),
                                    height: .25*height,
                                    width: .3*width,
                                  ),
                                ],
                              ),
                              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.edit_outlined,color: Colors.brown.shade900,)),
                            ),
                            SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),

                          ],
                        );
                          // Table(
                          //   border: TableBorder(
                          //     top: BorderSide(
                          //       width: 1.0,
                          //       color: Colors.orangeAccent,
                          //     ),
                          //     bottom: BorderSide.none,
                          //     left: BorderSide.none,
                          //     right: BorderSide.none,
                          //     verticalInside: BorderSide(
                          //       width: 1,
                          //       color: Colors.orangeAccent.shade100,
                          //     ),
                          //     horizontalInside: BorderSide(
                          //       width: 1,
                          //       color: Colors.orangeAccent.shade100,
                          //     ),
                          //   ),
                          //   // border: TableBorder(horizontalInside: BorderSide(width: 1, color: Colors.blue, style: BorderStyle.solid)),
                          //   children: [
                          //     TableRow(
                          //       children: [
                          //         Text(data['Drug Name'],
                          //             textScaleFactor: 1.5),
                          //         Text(data['Drug Serial Number'],
                          //             textScaleFactor: 1.5),
                          //         Text('photo',textScaleFactor: 1.5),
                          //       ],
                          //     ),
                          //   ],
                          // );
                        //   ListTile(
                        //   title: Text(
                        //     data['Drug Name'],
                        //     maxLines: 1,
                        //     overflow: TextOverflow.ellipsis,
                        //     style: TextStyle(
                        //         color: Colors.black54,
                        //         fontSize: 20,
                        //         fontWeight: FontWeight.bold),
                        //   ),
                        //   subtitle: Text(
                        //     data['Drug Serial Number'],
                        //     maxLines: 1,
                        //     overflow: TextOverflow.ellipsis,
                        //     style: TextStyle(
                        //         color: Colors.black54,
                        //         fontSize: 16,
                        //         fontWeight: FontWeight.bold),
                        //   ),
                        //   onTap: (){
                        //     Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                        //         DrugsDetails(drugsDetails: data)));
                        //   },
                        // );
                      }
                      return Container();
                    }
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
