import 'package:flutter/material.dart';

class CustomTextForm extends StatelessWidget {
   CustomTextForm({
    super.key,
    required this.hintText,
    this.onChanged,
    this.inputType,
  });
  final String hintText;
  final void Function(String)? onChanged;
  TextInputType? inputType;
  @override
  Widget build(BuildContext context) {
    return TextField(

      keyboardType: inputType,
      style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),
      onChanged: onChanged,


      decoration: InputDecoration(


        hint: Text(hintText, style: TextStyle(color: Colors.black)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),


          borderSide: BorderSide( width: 2,color: Colors.blue),
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(width: 2,color: Colors.blue)),
      ),
    );
  }
}
