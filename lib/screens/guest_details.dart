import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:my_web_app/screens/editGuest/edit_personal_data.dart';
import 'package:my_web_app/screens/editGuest/edit_relative_data.dart';
import 'package:my_web_app/screens/editGuest/edit_drugs_data.dart';
import 'package:my_web_app/screens/editGuest/edit_doctors_data.dart';
import 'package:intl/intl.dart';

class GuestDetails extends StatelessWidget {

  static String id = 'guests_details';

  const GuestDetails({Key? key, required this.guestDetails, required this.docId}) : super(key: key);

  final Map<String, dynamic> guestDetails;
  final String docId;
  //final Map drugs;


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

    DateTime today = DateTime.now();
    String guestBirthDate = guestDetails['Age'];
    DateTime birthDate = DateFormat('yyyy-MM-dd').parse(guestBirthDate);
    int guestAge = today.year - birthDate.year;
    
    return Scaffold(
      backgroundColor: Colors.brown[50],
      appBar: AppBar(
        backgroundColor: Colors.cyan[900],
        title: Text(
            '${guestDetails['Name']}\'s Information',
                style: TextStyle(color:Colors.brown[50]),
        ),
      ),
      body: ListView(
          padding: EdgeInsets.all(16),
          children : [
            Container(
              padding: EdgeInsets.all(10),
              child: InputDecorator(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'guest Info',
                  floatingLabelStyle:
                  MaterialStateTextStyle.resolveWith((Set<MaterialState> states) {
    final Color color = states.contains(MaterialState.error)
    ? Theme.of(context).colorScheme.error
        : Colors.brown.shade900;
    return TextStyle(color: color, letterSpacing: 1.3);}),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // Text('Name: ',style: TextStyle(color: Colors.cyan[900]),),
                        // SizedBox(width: 5,),
                        Column(
                          children: [
                            Container(
                              width: width * .3 * .3,
                              // height: height * .35,
                              child: CircleAvatar(
                                // backgroundImage: AssetImage('images/p1.jpg'),
                                backgroundImage: NetworkImage(guestDetails['Image']),
                                minRadius: 35,
                                maxRadius: 57,),
                            ),
                            Text(
                              guestDetails['Name'],
                              style: TextStyle(
                                  color: Colors.brown.shade900,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        // SizedBox(width: 10,),
                        Column(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('Gender',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                SizedBox(width: 5,),
                                Text(
                                  guestDetails['Gender'],
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 10,),
                                Text('Age: ',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                SizedBox(width: 5,),
                                Text(
                                  '$guestAge',
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              children: [

                                Text('Room number: ',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                SizedBox(width: 5,),
                                Text(
                                  guestDetails['Room number'],
                                  style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 10,),
                          ],
                        ),

                      ],
                    ),
                    SizedBox(height: 15,),
                    SizedBox(height: 10,),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                            PersonalEdit(personalData: guestDetails, docID: docId)));
                      },
                      child: Text('Edit the personal Info',style: TextStyle(color: Colors.brown.shade50),),
                      style: ElevatedButton.styleFrom(
                        shape: StadiumBorder(),
                        primary: Colors.cyan[900],
                        onPrimary: Colors.white,
                        onSurface: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24,),
            Container(
              padding: EdgeInsets.all(10),
              child: InputDecorator(
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Relatives Info',
                  floatingLabelStyle:
                  MaterialStateTextStyle.resolveWith((Set<MaterialState> states) {
                    final Color color = states.contains(MaterialState.error)
                        ? Theme.of(context).colorScheme.error
                        : Colors.brown.shade900;
                    return TextStyle(color: color, letterSpacing: 1.3);}),
                ),
                child: Column(
                  children: [
                    StreamBuilder<QuerySnapshot> (
                      stream: FirebaseFirestore.instance.collection('Guests').doc(docId).collection('Relatives').snapshots(),
                      builder: (context, snapshots) {
                        return (snapshots.connectionState == ConnectionState.waiting)
                            ? Center(
                          child: CircularProgressIndicator(),
                        ) : ListView.builder(
                          shrinkWrap: true,
                          primary: false,
                          itemCount: snapshots.data!.docs.length,
                          itemBuilder: (context, val) {
                            var relativeData = snapshots.data!.docs[val].data() as Map<String, dynamic>;

                            return Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      children: [
                                        Container(child: CircleAvatar(child: Image.asset('images/person.jpg'),radius: 35,),),
                                        Text(
                                          relativeData['Name: '],
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                              color: Colors.black54,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold),
                                        ),
                                    ],),
                                    SizedBox(width: 20,),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 15,),
                                        // SizedBox(width: 10,),
                                        Row(
                                          children: [
                                            Text('Relation: ',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                            SizedBox(width: 5,),
                                            Text(
                                              relativeData['Relation: '],
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colors.black54,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10,),
                                        Row(
                                          children: [
                                            Text('Contacts: ',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                            SizedBox(width: 5,),
                                            Text(
                                              relativeData['Contacts: '],
                                              style: TextStyle(
                                                  color: Colors.black54,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 15,)
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20,),
                              ],
                            );
                          },
                        );
                      },
                    ),
                    SizedBox(height: 10,),
                    ElevatedButton(
                      onPressed: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                            RelativeEdit(docID: docId)));
                      },
                      child: Text('Edit the relative Info',style: TextStyle(color: Colors.brown.shade50),),
                      style: ElevatedButton.styleFrom(
                        shape: StadiumBorder(),
                        primary: Colors.cyan[900],
                        onPrimary: Colors.white,
                        onSurface: Colors.blueGrey,
                      ),
                    ),

                  ],
                ),
              ),
            ),
            SizedBox(height: 24,),
            Container(
              padding: EdgeInsets.all(10),
              child: InputDecorator(
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Drugs Info',
                  floatingLabelStyle:
                  MaterialStateTextStyle.resolveWith((Set<MaterialState> states) {
                    final Color color = states.contains(MaterialState.error)
                        ? Theme.of(context).colorScheme.error
                        : Colors.brown.shade900;
                    return TextStyle(color: color, letterSpacing: 1.3);}),
                ),
                child: Column(
                  children: [
                    StreamBuilder<QuerySnapshot> (
                      stream: FirebaseFirestore.instance.collection('Guests').doc(docId).collection('Drugs').snapshots(),
                      builder: (context, snapshots) {
                        return (snapshots.connectionState == ConnectionState.waiting)
                            ? Center(
                          child: CircularProgressIndicator(),
                        ) : ListView.builder(
                          shrinkWrap: true,
                          primary: false,
                          itemCount: snapshots.data!.docs.length,
                          itemBuilder: (context, val) {
                            var drugData = snapshots.data!.docs[val].data() as Map<String, dynamic>;

                            return Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                    children: [
                                      Container(
                                      width: width * .3 ,
                                      // height: height * .35,
                                      child: Image.network(drugData['DrugImage']),
                                    ),
                                      // Text('Drug name:',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                      SizedBox(height: 5,),
                                      Text(
                                        drugData['Drug Name'],
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            color: Colors.black54,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(width: 15,),
                                      // Text('Image'),
                                      // SizedBox(width: 5,),

                                    ],
                                  ),
                                    SizedBox(width: 15,),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height:10,),
                                        Row(
                                          children: [
                                            Text('Serial Number:',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                            SizedBox(width: 5,),
                                            Text(
                                              drugData['Drug Serial Number'],
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colors.black54,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10,),
                                        Row(
                                          children: [
                                            Text('Drug dose:',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                            SizedBox(width: 5,),
                                            Text(
                                              drugData['Drug Dose'],
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  color: Colors.black54,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 10,),

                                  ],
                                ),
                                SizedBox(height: 15,)
                              ],
                            );
                          },
                        );
                      },
                    ),
                    SizedBox(height: 10,),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                            DrugsData(docId: docId)));
                      },
                      child: Text('Edit the drugs Info',style: TextStyle(color: Colors.brown.shade50),),
                      style: ElevatedButton.styleFrom(
                        shape: StadiumBorder(),
                        primary: Colors.cyan[900],
                        onPrimary: Colors.white,
                        onSurface: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24,),
            Container(
              padding: EdgeInsets.all(10),
              child: InputDecorator(
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Doctor Info'
                ),
                child: Column(
                  children: [
                    StreamBuilder<QuerySnapshot> (
                      stream: FirebaseFirestore.instance.collection('Guests').doc(docId).collection('Doctors').snapshots(),
                      builder: (context, snapshots) {
                        return (snapshots.connectionState == ConnectionState.waiting)
                            ? Center(
                          child: CircularProgressIndicator(),
                        ) : ListView.builder(
                          shrinkWrap: true,
                          primary: false,
                          itemCount: snapshots.data!.docs.length,
                          itemBuilder: (context, val) {
                            var doctorData = snapshots.data!.docs[val].data() as Map<String, dynamic>;

                            return Column(
                              children: [
                                SizedBox(height: 15,),
                                Row(
                                  children: [
                                    Text('Name:',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                    SizedBox(width: 5,),
                                    Text(
                                      doctorData['Name: '],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 10,),
                                    Text('Speciality: ',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                    SizedBox(width: 5,),
                                    Text(
                                      doctorData['Speciality: '],
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10,),
                                Row(
                                  children: [
                                    Text('Address: ',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                    SizedBox(width: 5,),
                                    Text(
                                      doctorData['Address: '],
                                      style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 15,),
                                  ],
                                ),
                                SizedBox(height: 10,),
                                Row(
                                  children: [
                                    Text('Contacts: ',style: TextStyle(color: Colors.cyan[900],fontWeight: FontWeight.bold),),
                                    SizedBox(width: 5,),
                                    Text(
                                      doctorData['Contacts: '],
                                      style: TextStyle(
                                          color: Colors.black54,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 15,),
                                  ],
                                )
                              ],
                            );
                          },
                        );
                      },
                    ),
                    SizedBox(height: 10,),
                    ElevatedButton(
                      onPressed: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                            DoctorsData(docId: docId)));
                      },
                      child: Text('Edit the doctors Info',style: TextStyle(color: Colors.brown.shade50),),
                      style: ElevatedButton.styleFrom(
                        shape: StadiumBorder(),
                        primary: Colors.cyan[900],
                        onPrimary: Colors.white,
                        onSurface: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ]
      ),
    );
  }
}
