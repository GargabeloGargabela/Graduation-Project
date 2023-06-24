import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_web_app/screens/add_guest.dart';
import 'package:my_web_app/screens/principal_screen.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:curved_drawer_fork/curved_drawer_fork.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:my_web_app/screens/show_guests.dart';
import 'package:my_web_app/screens/drug_screen.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:my_web_app/screens/doctor_details.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_web_app/screens/home_screen.dart';
import 'package:my_web_app/screens/editGuest/edit_drugs_data.dart';
class ShowDoctors extends StatefulWidget {
  static String id = 'show_doctors';

  const ShowDoctors({Key? key}) : super(key: key);

  @override
  State<ShowDoctors> createState() => _ShowDoctorsState();
}

class _ShowDoctorsState extends State<ShowDoctors> {
  String name = '';
  final List<String> items = [
    'Name: ',
    'Speciality'
  ];
  final navigationKey = GlobalKey<CurvedNavigationBarState>();
  int index = 2;
  double leftWidth = 75.0;
  int leftTextColor = 1;
  int leftBackgroundColor = 0;
  String selectedValue = 'Name: ';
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
    columnRation: 0.2;
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60.0),
        child: AppBar(
          centerTitle: true,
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
                child: Text('Doctors',style: TextStyle(color: Colors.brown.shade50,fontWeight: FontWeight.bold,fontSize: 20.0),),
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
      body:
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 10.0),
          Row(
            children: [
              SizedBox(width: (width-80)*.02,height: 1,child: ColoredBox(color: Colors.brown.shade800),),
              SizedBox( width: 80,child: Text('Doctors List',style: TextStyle(fontSize: 15,color:Colors.brown.shade800),)),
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
            title:
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // SizedBox(width: 50,),
                SizedBox(
                  width: .2*(width-48),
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
                  width: .2*(width-48),
                  child: Text(
                    'Speciality',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(width:15),
                SizedBox(
                  width: .23*(width-48),
                  child: AutoSizeText(
                    'Address',
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                        color: Colors.brown.shade900,
                        fontSize: 19,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  width: .23*(width-48),
                  child: AutoSizeText(
                    'Contacts',
                    maxLines: 1,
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
              stream: FirebaseFirestore.instance.collection('Doctors').snapshots(),
              builder: (context, snapshots) {
                return (snapshots.connectionState == ConnectionState.waiting)
                    ? Center(
                  child: CircularProgressIndicator(),)
                    : ListView.builder(
                    itemCount: snapshots.data!.docs.length,
                    itemBuilder: (context, index){
                      var data = snapshots.data!.docs[index].data() as Map<String,dynamic>;

                      if(name.isEmpty) {
                        return Column(
                          children: [
                            ListTile(
                              onTap: (){
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                    DoctorDetails(doctorDetails: data,),),);
                              },
                              // leading: CircleAvatar(foregroundImage: AssetImage('images/person.jpg'),),
                              title:
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: .2*(width-48),
                                    child: AutoSizeText(
                                      data['Name: '],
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
                                    width: .2*(width-48),
                                    child: AutoSizeText(
                                      data['Speciality: '],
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
                                  SizedBox(width: 10),
                                  SizedBox(
                                    width: .24*(width-48),
                                    child: AutoSizeText(
                                      data['Address: '],
                                      maxLines: 3,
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
                                  SizedBox(width: 10),
                                  SizedBox(
                                    width: .24*(width-60),
                                    child: AutoSizeText(
                                      data['Contacts: '],
                                      maxLines: 5,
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
                              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.edit_outlined,color: Colors.brown.shade900,)),
                            ),
                            SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),

                          ],
                        );
                      }
                      if((data['Name: '].toString().toLowerCase().startsWith(name.toLowerCase()))||
                          (data['Speciality: '].toString().toLowerCase().startsWith(name.toLowerCase()))){
                        return Column(
                          children: [
                            ListTile(
                              onTap: (){
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                    DoctorDetails(doctorDetails: data,),),);
                              },
                              title:
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: .2*(width-48),
                                    child: Text(
                                      data['Name: '],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.brown.shade900,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  SizedBox(
                                    width: .2*(width-48),
                                    child: Text(
                                      data['Speciality: '],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.brown.shade900,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  SizedBox(
                                    width: .25*(width-48),
                                    child: AutoSizeText(
                                      data['Address: '],
                                      maxLines: 2,
                                      overflow: TextOverflow.visible,
                                      style: TextStyle(
                                          color: Colors.brown.shade900,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  SizedBox(
                                    width: .25*(width-48),
                                    child: AutoSizeText(
                                      data['Contacts: '],
                                      maxLines: 5,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.brown.shade900,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              // subtitle: Text(
                              //   data['Speciality: '],
                              //   maxLines: 1,
                              //   overflow: TextOverflow.ellipsis,
                              //   style: TextStyle(
                              //       color: Colors.black54,
                              //       fontSize: 16,
                              //       fontWeight: FontWeight.bold),
                              // ),
                            ),
                            SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.cyan.shade900),),

                          ],
                        );
                      }
                      return Container();
                    }
                );
              },
            ),

            // StreamBuilder<QuerySnapshot>(
            //   stream: FirebaseFirestore.instance
            //       .collection('Doctors')
            //       .orderBy(selectedValue)
            //       .snapshots(),
            //   builder: (context, snapshots) {
            //     return (snapshots.connectionState == ConnectionState.waiting)
            //         ? Center(
            //             child: CircularProgressIndicator(),
            //           )
            //         : ListView.builder(
            //             itemCount: snapshots.data!.docs.length,
            //             itemBuilder: (context, index) {
            //               var data = snapshots.data!.docs[index].data()
            //                   as Map<String, dynamic>;
            //
            //               if (name.isEmpty) {
            //                 return
            //                   Table(
            //                   border: TableBorder(
            //                     top: BorderSide(
            //                       width: 1.0,
            //                       color: Colors.orangeAccent,
            //                     ),
            //                     bottom: BorderSide.none,
            //                     left: BorderSide.none,
            //                     right: BorderSide.none,
            //                     verticalInside: BorderSide(
            //                       width: 1,
            //                       color: Colors.orangeAccent.shade100,
            //                     ),
            //                     horizontalInside: BorderSide(
            //                       width: 1,
            //                       color: Colors.orangeAccent.shade100,
            //                     ),
            //                   ),
            //                   // border: TableBorder(horizontalInside: BorderSide(width: 1, color: Colors.blue, style: BorderStyle.solid)),
            //                   children: [
            //                     TableRow(
            //                       children: [
            //                         Text(
            //                           data['Name: '],
            //                           style: TextStyle(color: Colors.brown.shade900),
            //                         ),
            //                         Text(data['Speciality: '],
            //                             style:
            //                                 TextStyle(color: Colors.brown.shade900)),
            //                         Text(data['Address: '],
            //                             style:
            //                                 TextStyle(color: Colors.brown.shade900)),
            //                         Text(data['Contacts: '],
            //                             style:
            //                                 TextStyle(color: Colors.brown.shade900)),
            //                         Text('edit',
            //                             style:
            //                             TextStyle(color: Colors.brown.shade900)),
            //                       ],
            //                     ),
            //                   ],
            //                 );
            //               }
            //               if ((data['Name: ']
            //                       .toString()
            //                       .toLowerCase()
            //                       .startsWith(name.toLowerCase())) ||
            //                   (data['Speciality: ']
            //                       .toString()
            //                       .toLowerCase()
            //                       .startsWith(name.toLowerCase()))) {
            //                 return ListTile(
            //                   title: Text(
            //                     data['Name: '],
            //                     maxLines: 1,
            //                     overflow: TextOverflow.ellipsis,
            //                     style: TextStyle(
            //                         color: Colors.black54,
            //                         fontSize: 16,
            //                         fontWeight: FontWeight.bold),
            //                   ),
            //                   subtitle: Text(
            //                     data['Speciality: '],
            //                     maxLines: 1,
            //                     overflow: TextOverflow.ellipsis,
            //                     style: TextStyle(
            //                         color: Colors.black54,
            //                         fontSize: 16,
            //                         fontWeight: FontWeight.bold),
            //                   ),
            //                 );
            //                 //   Table(
            //                 //   border: TableBorder(
            //                 //     top: BorderSide(
            //                 //       width: 1.0,
            //                 //       color: Colors.orangeAccent,
            //                 //     ),
            //                 //     bottom: BorderSide.none,
            //                 //     left: BorderSide.none,
            //                 //     right: BorderSide.none,
            //                 //     verticalInside: BorderSide(
            //                 //       width: 1,
            //                 //       color: Colors.orangeAccent.shade100,
            //                 //     ),
            //                 //     horizontalInside: BorderSide(
            //                 //       width: 1.0,
            //                 //       color: Colors.orangeAccent.shade100,
            //                 //     ),
            //                 //   ),
            //                 //   // border:TableBorder.symmetric(inside: BorderSide(width: 1.0, color: Color(0xFFFF7F7F7F)),
            //                 //   //   outside: BorderSide(width: 1.0, color: Color(0xFFFFDFDFDF)),),
            //                 //   // border: TableBorder(horizontalInside: BorderSide(width: 1, color: Colors.blue, style: BorderStyle.solid)),
            //                 //   children: [
            //                 //     TableRow(
            //                 //       children: [
            //                 //         Text(
            //                 //           data['Name: '],
            //                 //           textScaleFactor: 1.5,
            //                 //         ),
            //                 //         Text(data['Speciality: '],
            //                 //             textScaleFactor: 1.5),
            //                 //         Text(data['Address: '],
            //                 //             textScaleFactor: 1.5),
            //                 //         Text(data['Contacts: '],
            //                 //             textScaleFactor: 1.5),
            //                 //       ],
            //                 //     ),
            //                 //   ],
            //                 // );
            //               }
            //               return Container();
            //             });
            //   },
            // ),
          ),
          SizedBox(width: width,height: 1,child: ColoredBox(color: Colors.grey),),
        ],
      ),
    );
  }
}

// class MySearchDelegate extends SearchDelegate {
//   List<String> nameList = [
//     'Ahmed',
//     'Mohamed',
//     'ibrahim',
//     'mostafa',
//     'Filobater',
//     'youssef',
//   ];
//   @override
//   List<Widget>? buildActions(BuildContext context) {
//     return[
//       IconButton(
//           onPressed: (){
//             query='';
//           },
//           icon: const Icon(Icons.clear),),
//     ];
//   }
//
//   @override
//   Widget? buildLeading(BuildContext context) {
//     return
//         IconButton(
//           onPressed: (){
//             close(context, null);
//           },
//           icon: const Icon(Icons.arrow_back),);
//   }
//
//   @override
//   Widget buildResults(BuildContext context) {
//     List<String> matchQuery=[];
//     for(var name in nameList){
//       if(name.toLowerCase().contains(query.toLowerCase())){
//         matchQuery.add(name);
//       }
//     }
//     return ListView.builder(
//       itemCount: matchQuery.length,
//         itemBuilder: (context,index){
//           return ListTile(
//             title: Text(matchQuery[index]),
//           );
//         }
//     );
//   }
//
//   @override
//   Widget buildSuggestions(BuildContext context) {
//     // TODO: implement buildResults
//     // throw UnimplementedError();
//     List<String> matchQuery=[];
//     for(var name in nameList){
//       if(name.toLowerCase().contains(query.toLowerCase())){
//         matchQuery.add(name);
//       }
//     }
//     return ListView.builder(
//         itemCount: matchQuery.length,
//         itemBuilder: (context,index){
//           return ListTile(
//             title: Text(matchQuery[index]),
//           );
//         }
//     );
//   }
//
// }
