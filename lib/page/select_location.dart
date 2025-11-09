import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gumnamse/methods/registerredirect.dart';
import 'package:gumnamse/services/authservice.dart';
import 'package:gumnamse/widget/text_field.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:gumnamse/widget/top_banner.dart';
import 'package:localstorage/localstorage.dart';

class SelectLocation extends StatefulWidget {
  @override
  _SelectLocationState createState() => _SelectLocationState();
}

class _SelectLocationState extends State<SelectLocation> {
  LocalStorage storage = LocalStorage('survey');

  var data = {"city": "", "district": "", "state": "", "surveyType": ""};
  bool loading = true;
  List<String> reqFields, _categories;
  String _category;
  dynamic _fields;

  bool validForm() {
    reqFields = ["city", "district", "state", "surveyType"];
    for (String x in reqFields) {
      if ((data[x].toString()).length == 0) {
        Fluttertoast.showToast(
          msg: "Invalid Form",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red[800],
          textColor: Colors.white,
          fontSize: 10,
        );
        return false;
      }

      storage.setItem(x, data[x]);
    }
    return true;
  }

  void logoutHandler() {
    storage.clear();
    Navigator.of(context).popAndPushNamed('/select_language');
  }

  void navigatorFuntion() {
    storage.setItem('fields', _fields[_category]);
    if (validForm()) {
      Navigator.of(context).pushNamed('/survey');
    }
  }

  void loadVars() async {
    var forms = await AuthService().getForms();
    print("loc forms: $forms");
    setState(() {
      _categories = [];
      _fields = {};
      for (var i = 1; i < forms.length; i++) {
        print(forms[i]["name"]);
        if (forms[i]["name"] != null) {
          if (!_categories.contains(forms[i]["surveyType"])) {
            _categories.add(forms[i]["name"]);
            var cfields = [];
            for (int j = 0; j < forms[i]["fields"][0]["title"].length; j++) {
              cfields.add({
                "title": forms[i]["fields"][0]["title"][j],
                "type": forms[i]["fields"][0]["type"][j],
              });
            }
            _fields[forms[i]["name"]] = cfields;
          }
          // print(forms[i]["fields"][0]);
          // print(forms[i]["fields"][0]["title"]);
          // print(forms[i]["fields"][0]["type"]);
          // _categories = forms[i]["fields"][0]["title"];
          // _fields[forms[i]["fields"][0]["title"]] =
          //     forms[i]["fields"][0]["type"];
        }
      }
      // forms.forEach((k, v) => {
      //   if (forms[0][k]["surveyType"] != null) {
      //     if (!_categories.contains(forms[i]["surveyType"])) {
      //       _categories.add(forms[i]["surveyType"]);
      //       _fields[forms[i]["surveyType"]] = forms[i]["fields"];
      //     }
      //   }
      // });
      print("cats: $_categories");
      print("fields: $_fields");
      _category = _categories[0];
      loading = false;
    });
  }

  void initState() {
    loadVars();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: <Widget>[
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.5,
                padding: EdgeInsets.all(30),
                alignment: Alignment.bottomLeft,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.teal,
                      Colors.teal[200],
                    ],
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      "Select Locations and survey",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                      ),
                    ),
                    GestureDetector(
                      onTap: logoutHandler,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.teal,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        child: Icon(
                          Icons.logout,
                          size: 15,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              loading
                  ? Container(
                      margin: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.1),
                      width: 30,
                      height: 30,
                      alignment: Alignment.center,
                      child: CircularProgressIndicator(color: Colors.teal),
                    )
                  : Container(
                      margin:
                          EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                      child: Column(
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                "Survey Type: ",
                                style: TextStyle(fontSize: 15),
                              ),
                              DropdownButton<String>(
                                style: TextStyle(color: Colors.black),
                                underline: Container(
                                  height: 2,
                                  color: Colors.black,
                                ),
                                items: _categories.map((String e) {
                                  return DropdownMenuItem<String>(
                                    value: e,
                                    child: Text(e),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  setState(() {
                                    print("object $val");
                                    _category = val;
                                    data["surveyType"] = _category;
                                  });
                                },
                                value: _category,
                              ),
                            ],
                          ),

                          SizedBox(height: 30),

                          CustomTextField(
                            (AppLocalizations.of(context).city + "*")
                                .toString(), // labeltext
                            "", // hinttext
                            false, // isPassword
                            (val) {
                              // onChnaged
                              data["city"] = val;
                            },
                          ),

                          SizedBox(height: 30),

                          // district  of User

                          CustomTextField(
                            (AppLocalizations.of(context).district + "*")
                                .toString(), // labeltext
                            "", // hinttext
                            false, // isPassword
                            (val) {
                              // onChnaged
                              data["district"] = val;
                            },
                          ),

                          SizedBox(height: 30),

                          // state  of User

                          CustomTextField(
                            (AppLocalizations.of(context).state + "*")
                                .toString(), // labeltext
                            "", // hinttext
                            false, // isPassword
                            (val) {
                              // onChnaged
                              data["state"] = val;
                            },
                          ),

                          SizedBox(height: 30),

                          new Align(
                            alignment: Alignment.topRight,
                            child: new Container(
                              width: 70,
                              height: 70,
                              margin: EdgeInsets.fromLTRB(0, 0, 0, 10),
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(70)),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.teal,
                                    Colors.teal[200],
                                  ],
                                ),
                              ),
                              child: new IconButton(
                                icon: Icon(
                                  Icons.keyboard_arrow_right,
                                  color: Colors.white,
                                ),
                                iconSize: 40.0,
                                onPressed: navigatorFuntion,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
