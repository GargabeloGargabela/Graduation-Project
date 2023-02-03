import 'package:flutter/material.dart';

class ContactUsPage extends StatefulWidget {

  static String id = 'contact_us_screen';

  const ContactUsPage({Key? key}) : super(key: key);

  @override
  State<ContactUsPage> createState() => _ContactUsPageState();
}

class _ContactUsPageState extends State<ContactUsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Contact Us'),
      ),
    );
  }
}
