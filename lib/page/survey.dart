import 'dart:async';
import 'package:gumnamse/coral/gatewayclient.dart';
import 'package:gumnamse/coral/queues.dart';
import 'package:gumnamse/coral/syncexecutor.dart';
import 'package:gumnamse/datastore/dbhelper.dart';
import 'package:gumnamse/model/item.dart';
import 'package:flutter/material.dart';
import 'package:gumnamse/services/authservice.dart';
import 'package:gumnamse/widget/customTextFormField.dart';
import 'package:gumnamse/widget/noLocations.dart';
import 'package:localstorage/localstorage.dart';
import 'package:sembast/sembast.dart';
import 'package:gumnamse/datastore/itemstore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gumnamse/widget/text_field.dart';
import 'package:gumnamse/widget/dropdown.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Survey extends StatefulWidget {
  @override
  _SurveyState createState() => _SurveyState();
}

class _SurveyState extends State<Survey> {
  LocalStorage storage = LocalStorage('survey');
  bool loading = true;

  dynamic data = {}, _fields;

  List<String> reqFields;

  bool validForm() {
    reqFields = [];
    print("fields $_fields");
    for (int i = 0; i < _fields.length; i++) {
      reqFields.add(_fields[i]["title"]);
    }
    for (String x in reqFields) {
      if ((data[x].toString()).length == 0) {
        Fluttertoast.showToast(
          msg: "Invalid Form",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 10,
        );
        return false;
      }
    }
    return true;
  }

  void navigatorFuntion() {
    if (!validForm()) {
      return;
    }
    data["surveyType"] = storage.getItem("surveyType");
    Map<String, dynamic> temp = {"fields": data};
    var item = Item.fromJson(temp);
    ItemStore.getInstance().save(item);
    SyncExecutor.drainQueue();
    // storage.setItem('persons', persons);
    // print("persons: " + persons.toString());
    Navigator.of(context).popAndPushNamed('/survey');
  }

  Future<void> initializeVariables() async {
    var form = await storage.getItem('fields');
    print("surveypage fields - $form");

    setState(() {
      if (data == null) {
        data = {};
      }
      _fields = form;

      data["city"] = storage.getItem('city');
      data["district"] = storage.getItem('district');
      data["state"] = storage.getItem('state');
      loading = false;
    });
  }

  bool checkInitials() {
    print("storage city - ${storage.getItem('city')}");
    if (storage.getItem('city') == null) {
      return false;
    }
    if (storage.getItem('district') == null) {
      return false;
    }
    if (storage.getItem('state') == null) {
      return false;
    }
    return true;
  }

  // socket.connect();

  void initState() {
    super.initState();
    GatewayClient.getInstance().connect();
    if (!checkInitials()) {
      WidgetsBinding.instance
          .addPostFrameCallback((_) => NoLocations().show(context));
    } else {
      WidgetsBinding.instance
          .addPostFrameCallback((_) async => await initializeVariables());
    }
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(30),
          child: loading
              ? Container(
                  margin: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.1),
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  child: CircularProgressIndicator(color: Colors.teal),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // ------------ Form Started --------------- //

                    SizedBox(height: 30),

                    new Text(
                      AppLocalizations.of(context).fillDetails,
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 30,
                      ),
                    ),

                    // implement list view
                    ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: _fields.length,
                      itemBuilder: (BuildContext context, int i) {
                        return CustomTextFormField(
                          labelText: _fields[i]["title"],
                          hintText: "Enter" + " " + _fields[i]["title"] + "*",
                          onchanged: (val) {
                            setState(() {
                              data[_fields[i]['title']] = val;
                            });
                          },
                          inputType: _fields[i]['type'],
                        );
                      },
                    ),

                    SizedBox(height: 30),

                    SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context)
                            .popAndPushNamed("/select_language");
                      },
                      child: Text(
                        "Change Language",
                      ),
                      style: ElevatedButton.styleFrom(
                        textStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                        primary: Colors.teal[500],
                        padding: EdgeInsets.symmetric(horizontal: 25),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context)
                            .popAndPushNamed('/select_locations');
                      },
                      child: Text(
                        "Change Location or survey type",
                      ),
                      style: ElevatedButton.styleFrom(
                        textStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                        primary: Colors.teal[500],
                        padding: EdgeInsets.symmetric(horizontal: 25),
                      ),
                    ),

                    SizedBox(height: 30),

                    new Align(
                      alignment: Alignment.topRight,
                      child: new Container(
                        width: 70,
                        height: 70,
                        margin: EdgeInsets.fromLTRB(0, 0, 0, 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(70)),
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

                    // ------------ Form Ended --------------- //

                    ///////////////////////////////////
                    ///                             ///
                    ///   Future Data Sync Helper   ///
                    ///                             ///
                    ///////////////////////////////////

                    // FutureBuilder<Database>(
                    //   future: DbHelper.getInstance().getDatabase(),
                    //   builder:
                    //       (BuildContext context, AsyncSnapshot<Database> snapshot) {
                    //     if (snapshot.hasData) {
                    //       var db = snapshot.data;
                    //       ItemStore(db);
                    //       Queue(db);
                    //       SyncExecutor.initExecutor(db, "token");
                    //       initGateway();
                    //     }
                    //     return SizedBox(
                    //       height: 1,
                    //     );
                    //   },
                    // ),
                  ],
                ),
        ),
      ),
    );
  }
}
