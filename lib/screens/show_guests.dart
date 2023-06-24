import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:my_web_app/screens/add_guest.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:my_web_app/screens/guest_details.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/principal_screen.dart';
import 'package:curved_drawer_fork/curved_drawer_fork.dart';
import 'package:my_web_app/screens/drug_screen.dart';
import 'package:my_web_app/screens/show_doctors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/home_screen.dart';
class ShowGuests extends StatefulWidget {

  static String id = 'show_guests_screen';

  const ShowGuests({Key? key}) : super(key: key);

  @override
  State<ShowGuests> createState() => _ShowGuestsState();
}

class _ShowGuestsState extends State<ShowGuests> {

  String name = '';
  int index = 0;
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

    double height = MediaQuery
        .of(context)
        .size
        .height;
    double width = MediaQuery
        .of(context)
        .size
        .width;

    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.0),
        child: AppBar(
          // centerTitle: true,
          backgroundColor: Colors.cyan[900],
          title: Row(
            children: [
              TextButton(
                onPressed: (){
                  Navigator.pushNamed(context, ShowGuests.id);
                },
                child: Text('Guests',style: TextStyle(color: Colors.brown.shade50,fontWeight: FontWeight.bold,fontSize: 20.0),),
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
                child: Text('Drugs',style: TextStyle(color: Colors.brown.shade50,fontWeight: FontWeight.bold),),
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
                        // floatingLabelStyle: MaterialStateTextStyle.resolveWith(
                        //         (Set<MaterialState> states) {
                        //       final Color color = states.contains(MaterialState.error)
                        //           ? Theme.of(context).colorScheme.error
                        //           : Colors.brown.shade900;
                        //       return TextStyle(
                        //           color: color, letterSpacing: 1.3, fontSize: 15);
                        //     }),
                        // labelStyle: MaterialStateTextStyle.resolveWith(
                        //         (Set<MaterialState> states) {
                        //       final Color color = states.contains(MaterialState.error)
                        //           ? Theme.of(context).colorScheme.error
                        //           : Colors.brown.shade900;
                        //       return TextStyle(
                        //           color: color,
                        //           letterSpacing: 1.3,
                        //           height: 80,
                        //           fontSize: 20);
                        //     }),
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


      body: Column(
        children: [
          SizedBox(height: 10.0),
          Row(
            children: [
              SizedBox(width: (width-80)*.02,height: 1,child: ColoredBox(color: Colors.brown.shade800),),
              SizedBox( width: 80,child: Text('Guests List',style: TextStyle(fontSize: 15,color:Colors.brown.shade800),)),
              SizedBox(width: (width-80)*.98,height: 1,child: ColoredBox(color: Colors.brown.shade800),),

            ],
          ),
          SizedBox(height:10.0),
          SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),
          //       DropdownButtonHideUnderline(
          //         child: DropdownButton2(
          //           isExpanded: true,
          //           hint: Row(
          // children: const [
          // Icon(
          // Icons.list,
          // size: 16,
          // color: Colors.yellow,
          // ),
          // SizedBox(
          // width: 4,
          // ),
          // Expanded(
          // child: Text(
          // 'Select Item',
          // style: TextStyle(
          // fontSize: 14,
          // fontWeight: FontWeight.bold,
          // color: Colors.yellow,
          // ),
          // overflow: TextOverflow.ellipsis,
          // ),
          // ),
          // ],
          // ),
          //           items: items
          //               .map((item) => DropdownMenuItem<String>(
          //             value: item,
          //             child: Text(
          //               item,
          //               style: const TextStyle(
          //                 fontSize: 14,
          //                 fontWeight: FontWeight.bold,
          //                 color: Colors.white,
          //               ),
          //               overflow: TextOverflow.ellipsis,
          //             ),
          //           ))
          //               .toList(),
          //           value: selectedValue,
          //           onChanged: (value) {
          //             setState(() {
          //               selectedValue = value as String;
          //             });
          //           },
          //           icon: const Icon(
          //             Icons.arrow_forward_ios_outlined,
          //           ),
          //           iconSize: 14,
          //           iconEnabledColor: Colors.yellow,
          //           iconDisabledColor: Colors.grey,
          //           buttonHeight: 50,
          //           buttonWidth: 160,
          //           buttonPadding: const EdgeInsets.only(left: 14, right: 14),
          //           buttonDecoration: BoxDecoration(
          //             borderRadius: BorderRadius.circular(14),
          //             border: Border.all(
          //               color: Colors.black26,
          //             ),
          //             color: Colors.redAccent,
          //           ),
          //           buttonElevation: 2,
          //           itemHeight: 40,
          //           itemPadding: const EdgeInsets.only(left: 14, right: 14),
          //           dropdownMaxHeight: 200,
          //           dropdownWidth: 200,
          //           dropdownPadding: null,
          //           dropdownDecoration: BoxDecoration(
          //             borderRadius: BorderRadius.circular(14),
          //             color: Colors.redAccent,
          //           ),
          //           dropdownElevation: 8,
          //           scrollbarRadius: const Radius.circular(40),
          //           scrollbarThickness: 6,
          //           scrollbarAlwaysShow: true,
          //           offset: const Offset(-20, 0),
          //         ),
          //       ),
          //       SizedBox(height: 10.0),
          ListTile(
            leading: SizedBox(width:50),
            title:
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // SizedBox(width: 50,),
                SizedBox(
                  width: .18*(width),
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
                  width: .15*(width),
                  child: Text(
                    'Room Number',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  width: .17*(width),
                  child: Text(
                    'Temperature',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  width: .18*(width-48),
                  child: Text(
                    'Heart Rate',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  width: .18*(width-48),
                  child: Text(
                    'Spo2',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),

                // SizedBox(width:15),
                // SizedBox(
                //   width: .23*(width-48),
                //   child: AutoSizeText(
                //     'Address',
                //     maxLines: 1,
                //     overflow: TextOverflow.visible,
                //     style: TextStyle(
                //         color: Colors.brown.shade900,
                //         fontSize: 19,
                //         fontWeight: FontWeight.bold),
                //   ),
                // ),
                // SizedBox(
                //   width: .23*(width-48),
                //   child: AutoSizeText(
                //     'Contacts',
                //     maxLines: 1,
                //     overflow: TextOverflow.ellipsis,
                //     style: TextStyle(
                //         color: Colors.brown.shade900,
                //         fontSize: 19,
                //         fontWeight: FontWeight.bold),
                //   ),
                // ),
              ],
            ),
          ),
          SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),
          Expanded(
            child: StreamBuilder<QuerySnapshot> (
              stream: FirebaseFirestore.instance.collection('Guests').snapshots(),
              builder: (context, snapshots) {
                return (snapshots.connectionState == ConnectionState.waiting)
                    ? Center(
                  child: CircularProgressIndicator(),)
                    : ListView.builder(
                    itemCount: snapshots.data!.docs.length,
                    itemBuilder: (context, index){
                      var data = snapshots.data!.docs[index].data() as Map<String,dynamic>;
                      String docItem = snapshots.data!.docs[index].id;
                      Map<String, dynamic> sensors = data['sensors'] as Map<String, dynamic>;
                      if(name.isEmpty) {
                        return Column(
                          children: [
                            ListTile(
                              onTap: (){
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                    GuestDetails(guestDetails: data, docId: docItem,),),);
                              },
                              leading: CircleAvatar(
                                          backgroundImage: NetworkImage(data['Image']),
                                          minRadius: 20,
                                          maxRadius: 25,),
                              title:
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: .18*(width-48),
                                    child: AutoSizeText(
                                      data['Name'],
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
                                  // SizedBox(width: 10),
                                  SizedBox(
                                    width: .18*(width-100),
                                    child: AutoSizeText(
                                      data['Room number'],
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
                                  SizedBox(
                                    width: .18*(width-100),
                                    child: AutoSizeText(
                                      sensors['Temp'],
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
                                  SizedBox(
                                    width: .18*(width-100),
                                    child: AutoSizeText(
                                      sensors['heart rate'],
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
                                  SizedBox(
                                    width: .18*(width-100),
                                    child: AutoSizeText(
                                      sensors['spo2'],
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
                                ],
                              ),
                              // trailing: IconButton(onPressed: (){}, icon: Icon(Icons.edit_outlined,color: Colors.brown.shade900,)),
                            ),
                            SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),

                          ],
                        );
                        // return Container(
                        //   width: width * .3 * .3,
                        //   height: height * .35,
                        //   child: ElevatedButton(
                        //     style: ElevatedButton.styleFrom(
                        //         shape: RoundedRectangleBorder(
                        //             borderRadius: BorderRadius.only(
                        //               topLeft: Radius.circular(50),
                        //             )
                        //         )),
                        //     child: Row(
                        //       mainAxisAlignment: MainAxisAlignment.start,
                        //       children: [
                        //         Container(
                        //           width: width * .3 * .3,
                        //           height: height * .35,
                        //           child: CircleAvatar(
                        //             // backgroundImage: AssetImage('images/p1.jpg'),
                        //             backgroundImage: NetworkImage(data['Image']),
                        //             minRadius: 25,
                        //             maxRadius: 57,),
                        //         ),
                        //         Column(
                        //           children: [
                        //             AutoSizeText(
                        //               data['Name'],
                        //               minFontSize: 11,
                        //               maxFontSize: 30,
                        //               style: TextStyle(
                        //                   color: Colors.black54,
                        //                   fontSize: 16,
                        //                   fontWeight: FontWeight.bold
                        //               ),
                        //             ),
                        //             SizedBox(height: 5,),
                        //             AutoSizeText(
                        //               data['Room number'],
                        //               style: TextStyle(
                        //                   color: Colors.black54,
                        //                   fontSize: 16,
                        //                   fontWeight: FontWeight.bold
                        //               ),
                        //             ),
                        //           ],
                        //         )
                        //       ],
                        //     ),
                        //     onPressed: (){
                        //       Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                        //           GuestDetails(guestDetails: data, docId: docItem,)));
                        //     },
                        //   ),
                        // );
                        // return ListTile(
                        //   title: Text(
                        //     data['Name'],
                        //     maxLines: 1,
                        //     overflow: TextOverflow.ellipsis,
                        //     style: TextStyle(
                        //         color: Colors.black54,
                        //         fontSize: 16,
                        //         fontWeight: FontWeight.bold),
                        //   ),
                        //   subtitle: Text(
                        //     data['Room number'],
                        //     maxLines: 1,
                        //     overflow: TextOverflow.ellipsis,
                        //     style: TextStyle(
                        //         color: Colors.black54,
                        //         fontSize: 16,
                        //         fontWeight: FontWeight.bold),
                        //   ),
                        //   onTap: () {
                        //     Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                        //         GuestDetails(guestDetails: data, docId: docItem,)));
                        //   },
                        // );
                      }
                      if((data['Name'].toString().toLowerCase().startsWith(name.toLowerCase()))||
                          (data['Room number'].toString().toLowerCase().startsWith(name.toLowerCase()))){
                        return ListTile(
                          title: Text(
                            data['Name'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: Colors.black54,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            data['Room number'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: Colors.black54,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                GuestDetails(guestDetails: data, docId: docItem,),),);
                          },
                        );
                      }
                      return Container();
                    }
                );
              },
            ),
          ),
        ],
      )
    );
  }
}