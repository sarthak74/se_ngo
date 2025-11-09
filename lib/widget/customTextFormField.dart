import 'package:flutter/material.dart';

import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    this.labelText,
    this.hintText,
    this.onchanged,
    this.inputType,
  });
  final String labelText, hintText, inputType;
  final onchanged;

  @override
  _CustomTextFormFieldState createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: new Theme(
        data: new ThemeData(
          primaryColor: Colors.black87,
        ),
        child: new TextFormField(
          obscureText: false,
          keyboardType:
              (widget.inputType == "num" || widget.inputType == "number")
                  ? TextInputType.number
                  : TextInputType.text,
          onChanged: widget.onchanged,
          decoration: new InputDecoration(
            border: OutlineInputBorder(
              borderSide: new BorderSide(
                color: Colors.black,
              ),
            ),
            contentPadding: new EdgeInsets.symmetric(
              horizontal: 10.0,
            ),
            labelText: widget.labelText,
            prefixStyle: new TextStyle(
              color: Colors.black,
            ),
            hintText: widget.hintText,
          ),
        ),
      ),
    );
  }
}
