import 'package:flutter/material.dart';

class DrugsDetails extends StatelessWidget {

  static String id = 'drugs_details';

  const DrugsDetails({Key? key, required this.drugsDetails}) : super(key: key);

  final Map<String, dynamic> drugsDetails;
  //final String DocItem;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${drugsDetails['Drug Name']}\'s Information'
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Container(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                SizedBox(
                  width: 100,
                  height: 50,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                    child: Container(
                      child: Image.network('${drugsDetails['DrugImage']}',
                      fit: BoxFit.cover,),
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                Text('Name:'),
                SizedBox(width: 5,),
                Text(
                  drugsDetails['Drug Name'],
                  style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 10,),
                Text('Serial Number'),
                SizedBox(width: 5,),
                Text(
                  drugsDetails['Drug Serial Number'],
                  style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
