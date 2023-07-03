import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_web_app/screens/editGuest/edit_personal_data.dart';
import 'package:my_web_app/screens/editGuest/edit_relative_data.dart';
import 'package:my_web_app/screens/editGuest/edit_drugs_data.dart';
import 'package:my_web_app/screens/editGuest/edit_doctors_data.dart';
import 'package:my_web_app/screens/show_guests.dart';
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
      body: Row(
        children: [
          Container(
            width: .2*width,
            color: Colors.white,
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  width: width*.2,
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: (){
                          Navigator.pushNamed(context, ShowGuests.id);
                        },
                        icon: Icon(Icons.arrow_back,color: Colors.green.shade900,),
                      ),
                      SizedBox(
                        width: width * .05,
                        child: Image.asset('images/OIG.png')
                      ),
                      Text(
                        'CURA',
                        style: TextStyle(
                          color: Colors.green.shade900,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.bottomCenter,
                  width: .2*width,
                  height: height*.3,
                  color:Colors.green.shade200,
                  child: Text('${guestDetails['Name']}\'s Information',style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic),),
                ),
                SizedBox(
                    width: .2*width,
                    height:40,
                    child: TextButton(
                      onPressed: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                            RelativeEdit(docID: docId)));
                      },
                      child: Row(
                        children: [
                          Icon(Icons.person_pin,color: Colors.green.shade800,),
                          Text('Relative',style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold,fontSize: 20,),),
                        ],
                      ),)),
                SizedBox(height:10.0,),
                SizedBox(
                    width: .2*width,
                    height:40,
                    child: TextButton(
                      onPressed: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                            DoctorsData(docId: docId)));
                      },
                      child: Row(
                        children: [
                          Icon(Icons.medical_information_outlined,color: Colors.green.shade800,),
                          Text('Doctors',style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold,fontSize: 20,),),
                        ],
                      ),)),
                SizedBox(height:10.0,),
                SizedBox(
                    width: .2*width,
                    height:40,
                    child: TextButton(
                      onPressed: (){
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                            DrugsData(docId: docId)));
                      },
                      child: Row(
                        children: [
                          Icon(Icons.medication_outlined,color: Colors.green.shade800,),
                          Text('Drugs',style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold,fontSize: 20,),),
                        ],
                      ),)),
              ],
            ),
          ),
          Container(
            width:width*.8,
            child: ListView(
                children : [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: width*.4,
                        height:height*.4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: height*.4,
                              child: CircleAvatar(
                                backgroundImage: NetworkImage(guestDetails['Image']),
                                minRadius: 80,
                                maxRadius: 100,),
                            ),
                            SizedBox(width: 20.0,),
                            Container(
                              width:.15*width,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Patient',
                                    style: TextStyle(
                                        color: Colors.brown.shade900,
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  SizedBox(height:5,),
                                  Text(
                                    guestDetails['Name'],
                                    style: TextStyle(
                                      color: Colors.brown.shade900,
                                      fontSize: 23,
                                      // fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  SizedBox(height:10,),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                                          PersonalEdit(personalData: guestDetails, docID: docId)));
                                    },
                                    child: Text('Edit',style: TextStyle(color: Colors.brown.shade50),),
                                    style: ElevatedButton.styleFrom(
                                      shape: StadiumBorder(),
                                      primary: Colors.grey,
                                      onPrimary: Colors.white,
                                      onSurface: Colors.grey.shade300,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: width*.3,
                        height:height*.4,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text('Gender: ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                Text(
                                  guestDetails['Gender'],
                                  style: TextStyle(
                                      color: Colors.green.shade700,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Text('Age: ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                Text(
                                  '$guestAge',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.green.shade700,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Text('Room Number: ',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.0,
                                  ),
                                ),
                                Text(
                                  guestDetails['Room number'],
                                  style: TextStyle(
                                      color: Colors.green.shade700,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: width*.25,
                        height: height*.4,
                        color: Colors.yellow,
                        child: Text('temp'),
                      ),
                      Container(
                        width: width*.25,
                        height: height*.4,
                        color: Colors.yellow.shade800,
                        child: Text('temp'),
                      ),
                      Container(
                        width: width*.25,
                        height: height*.4,
                        color: Colors.yellow.shade50,
                        child: Text('temp'),
                      ),
                    ],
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
                                              // Container(child: CircleAvatar(child: Image.asset('images/person.jpg'),radius: 35,),),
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
          ),
        ],
      ),
    );
  }
}
