import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class userReports extends StatefulWidget {
  const userReports({Key? key, required this.userData, required this.userId}) : super(key: key);

  final Map<String, dynamic> userData;
  final String userId;

  @override
  State<userReports> createState() => _userReportsState();
}

class _userReportsState extends State<userReports> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.userData['Name']}\'s Reports',
        ),
        actions: [
          TextButton(
              onPressed: (){

              },
              child: Text(
                'add new Report'
                )
          ),
        ],
      ),
    );
  }
}
