import 'package:flutter/material.dart';

class CustomButtonWidget extends StatelessWidget {
  final VoidCallback onClick;
  CustomButtonWidget({super.key, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10)
              )
          ),
          onPressed: onClick,
          child: Text(
            "Save",
            style: TextStyle(
                fontSize: 25,
              color: Colors.black
            ),
          )),
    );
  }
}
