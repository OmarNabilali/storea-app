import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.buttonName, this.onPressed});
  final String buttonName;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 45,
      minWidth: 200,
      color: Colors.pink,
      textColor: Colors.white,
      onPressed: onPressed,
      child: Text(buttonName, style: TextStyle(fontSize: 18)),
    );
  }
}
