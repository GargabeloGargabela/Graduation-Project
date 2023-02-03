import 'package:flutter/material.dart';

class DoctorDetails extends StatelessWidget {

  static String id = 'doctors_details';

  const DoctorDetails({Key? key, required this.doctorDetails}) : super(key: key);

  final Map<String, dynamic> doctorDetails;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${doctorDetails['Name: ']}\'s Information'
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Container(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('Name: '),
                    SizedBox(width: 5,),
                    Text(
                      doctorDetails['Name: '],
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 15,),
                    Text('Speciality'),
                    SizedBox(width: 5,),
                    Text(
                      doctorDetails['Speciality: '],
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
                    Text(
                      'Address: '
                    ),
                    SizedBox(width: 5,),
                    Text(
                      doctorDetails['Address: '],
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
                    Text('Contacts:'),
                    SizedBox(width: 5,),
                    Text(
                      doctorDetails['Contacts: '],
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
