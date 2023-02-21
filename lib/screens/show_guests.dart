import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:my_web_app/screens/add_guest.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:my_web_app/screens/guest_details.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_web_app/screens/principal_screen.dart';


class ShowGuests extends StatefulWidget {

  static String id = 'show_guests_screen';

  const ShowGuests({Key? key}) : super(key: key);

  @override
  State<ShowGuests> createState() => _ShowGuestsState();
}

class _ShowGuestsState extends State<ShowGuests> {

  String name = '';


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
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, PrincipalPage.id);
          },
          icon: Icon(
              FontAwesomeIcons.home,
          ),
        ),
        title: Card(
          child: TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search...',
            ),
            onChanged: (value){
              setState(() {
                name = value;
              });
            },
          ),
        ),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AddGuest.id);
              },

              child: Text(
                'New guest',
                style: TextStyle(
                  color: Colors.white
                ),
              ),
          ),
        ],
      ),


      body: StreamBuilder<QuerySnapshot> (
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

              if(name.isEmpty) {
                return Container(
                  width: width * .3 * .3,
                  height: height * .35,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(50),
                            )
                        )),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: width * .3 * .3,
                          height: height * .35,
                          child: CircleAvatar(
                            // backgroundImage: AssetImage('images/p1.jpg'),
                            backgroundImage: NetworkImage(data['Image']),
                            minRadius: 25,
                            maxRadius: 57,),
                        ),
                        Column(
                          children: [
                            AutoSizeText(
                              data['Name'],
                              minFontSize: 11,
                              maxFontSize: 30,
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                            SizedBox(height: 5,),
                            AutoSizeText(
                                data['Room number'],
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    onPressed: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                          GuestDetails(guestDetails: data, docId: docItem,)));
                    },
                  ),
                );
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
    );
  }
}