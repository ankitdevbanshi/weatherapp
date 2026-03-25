

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppSearchFieldWidget extends StatelessWidget {
   AppSearchFieldWidget({super.key,required this.controller, this.onSubmitted});
   TextEditingController controller;
   void Function(String)? onSubmitted;
  @override
  Widget build(BuildContext context) {
    return  Padding(padding: EdgeInsets.symmetric(horizontal: 8,
        vertical: 4),
    child: TextField(controller: controller,
      onSubmitted: onSubmitted,
     decoration: InputDecoration(
       hintText: "Add City",
       border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
           borderSide: BorderSide())
     ),
    ),
    );
  }
}
