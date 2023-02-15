import 'package:flutter/material.dart';



class PasswordTextFieldContainer extends StatelessWidget {

  TextInputType ? insertedtype;
  bool obscureText ;
  void Function(String) onChanged;
  String insertedHint;
  IconData insertedIcon;
  Color iconColor;
  Color containerColor;
  void Function() iconFunction;

  // const EmailContainer({Key? key}) : super(key: key);

  PasswordTextFieldContainer({required this.containerColor,
    this.insertedtype,
    this.obscureText = false,
    required this.onChanged,
    required this.iconColor,
    required this.insertedHint,
    required this.insertedIcon,
    required this.iconFunction});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              keyboardType: insertedtype,
              textAlign: TextAlign.start,
              onChanged: onChanged,
              obscureText: obscureText,
              decoration: InputDecoration(
                labelText: insertedHint,
                border: InputBorder.none,
                prefixIcon: Icon(
                  insertedIcon,
                  color: iconColor,
                ),
                floatingLabelStyle: MaterialStateTextStyle.resolveWith((Set<MaterialState> states) {
                  final Color color = states.contains(MaterialState.error)
                      ? Theme.of(context).colorScheme.error
                      : Colors.black;
                  return TextStyle(color: color, letterSpacing: 1.3);
                }),
                labelStyle:
                MaterialStateTextStyle.resolveWith((Set<MaterialState> states) {
                  final Color color = states.contains(MaterialState.error)
                      ? Theme.of(context).colorScheme.error
                      : Colors.black;
                  return TextStyle(color: color, letterSpacing: 1.3);
                }),
              ),
            ),
          ),
          SizedBox(width:5),
          IconButton(
              onPressed: iconFunction,
              icon: Icon(
                  Icons.remove_red_eye_outlined
              ))
        ],
      ),
    );
  }
}
