
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditThisDoctor extends StatefulWidget {

  static String id = 'edit_this_doctor';

  const EditThisDoctor({Key? key, required this.thisDoctor, required this.DocItem, this.ItemId}) : super(key: key);

  final Map<String, dynamic> thisDoctor;
  final String DocItem;
  final String? ItemId;

  @override
  State<EditThisDoctor> createState() => _EditThisDoctorState();
}

late var controllerDoctorName = TextEditingController();
late var controllerDoctorSpecialist = TextEditingController();
late var controllerDoctorAddress = TextEditingController();
late var controllerDoctorContacts = TextEditingController();

class _EditThisDoctorState extends State<EditThisDoctor> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controllerDoctorName = TextEditingController(text: widget.thisDoctor['Name: ']);
    controllerDoctorSpecialist = TextEditingController(text: widget.thisDoctor['Speciality: ']);
    controllerDoctorAddress = TextEditingController(text: widget.thisDoctor['Address: ']);
    controllerDoctorContacts = TextEditingController(text: widget.thisDoctor['Contacts: ']);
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
      appBar: AppBar(
        backgroundColor: Colors.cyan.shade900,
        title: Text(
          'Edit ${widget.thisDoctor['Name: ']}\'s Information'
        ),
      ),
      body: Container(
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 350,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      controller: controllerDoctorName,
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
                      controller: controllerDoctorSpecialist,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Speciality',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: 10,),
                  SizedBox(
                    width: 350,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      controller: controllerDoctorAddress,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Address ',
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  SizedBox(
                    width: 350,
                    height: 50,
                    child: TextField(
                      style: TextStyle(color: Colors.brown.shade900),
                      controller: controllerDoctorContacts,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'The contacts (Separate them by (as 01.. - 01..) ) ',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24,),
              Expanded(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: StadiumBorder(),
                            primary: Colors.cyan[900],
                            onPrimary: Colors.white,
                            onSurface: Colors.blueGrey,
                          ),
                            onPressed: ()async{
                              if(widget.ItemId!=null){
                                try{
                                  await FirebaseFirestore.instance.collection('Guests')
                                      .doc(widget.ItemId).collection('Doctors').doc(widget.DocItem).update({
                                    'Name: ': controllerDoctorName.text,
                                    'Speciality: ': controllerDoctorSpecialist.text,
                                    'Address: ': controllerDoctorAddress.text,
                                    'Contacts: ': controllerDoctorContacts.text,
                                  });
                                  print('Done');
                                  Navigator.pop(context);
                                }catch(e){
                                  print(e);
                                }
                              } else{
                                try{
                                  await FirebaseFirestore.instance.collection('Doctors').doc(widget.DocItem).update({
                                    'Name: ': controllerDoctorName.text,
                                    'Speciality: ': controllerDoctorSpecialist.text,
                                    'Address: ': controllerDoctorAddress.text,
                                    'Contacts: ': controllerDoctorContacts.text,
                                  });
                                  print('Done');
                                  Navigator.pop(context);
                                } catch(e){
                                  print(e);
                                }
                              }
                            },
                            child: Text(
                              'save the update',
                              style: TextStyle(color: Colors.brown.shade50),
                            ),
                        )
                      ],
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
