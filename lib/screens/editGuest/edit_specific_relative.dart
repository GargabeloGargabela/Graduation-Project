import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class EditThisRelative extends StatefulWidget {

  static String id = 'specific_relatve';

  const EditThisRelative({Key? key, required this.theirRelative, required this.DocItem, required this.ItemId}) : super(key: key);

  final Map<String, dynamic> theirRelative;
  final String DocItem;
  final String ItemId;

  @override
  State<EditThisRelative> createState() => _EditThisRelativeState();
}

late var controllerRelativeName = TextEditingController();
late var controllerRelativeRelationship = TextEditingController();
late var controllerRelativeContacts = TextEditingController();

class _EditThisRelativeState extends State<EditThisRelative> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controllerRelativeName = TextEditingController(text: widget.theirRelative['Name: ']);
    controllerRelativeRelationship = TextEditingController(text: widget.theirRelative['Relation: ']);
    controllerRelativeContacts = TextEditingController(text: widget.theirRelative['Contacts: ']);

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        backgroundColor: Colors.cyan.shade900,
          title: Text(
              'edit ${widget.theirRelative['Name: ']}\'s Information'
          )
      ),
      body: Container(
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 350,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      controller: controllerRelativeName,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Name ',
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  SizedBox(
                    width: 350,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      controller: controllerRelativeRelationship,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'The Relationship ',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 350,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      controller: controllerRelativeContacts,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'The contacts (Separate them by (as 01.. - 01..) ) ',
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      primary: Colors.cyan[900],
                      onPrimary: Colors.white,
                      onSurface: Colors.blueGrey,
                    ),
                    onPressed: () async {
                      try{
                        await FirebaseFirestore.instance.collection('Guests')
                            .doc(widget.ItemId).collection('Relatives').doc(widget.DocItem).update({
                          'Name: ' : controllerRelativeName.text,
                          'Relation: ': controllerRelativeRelationship.text,
                          'Contacts: ' : controllerRelativeContacts.text,
                        });
                        print('Done');
                        Navigator.pop(context);
                      }catch(e){
                        print(e);
                      }
                    },
                    child: Text(
                      'save the Update',
                      style: TextStyle(color: Colors.brown.shade50),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
