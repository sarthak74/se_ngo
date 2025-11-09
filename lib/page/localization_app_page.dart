import 'dart:async';

import 'package:gumnamse/coral/gatewayclient.dart';
import 'package:gumnamse/coral/queues.dart';
import 'package:gumnamse/coral/syncexecutor.dart';
import 'package:gumnamse/datastore/dbhelper.dart';
import 'package:gumnamse/model/item.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:sembast/sembast.dart';
import 'package:gumnamse/datastore/itemstore.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:gumnamse/widget/language_picker_widget.dart';

class LocalizationAppPage extends StatefulWidget {
  @override
  _LocalizationAppPageState createState() => _LocalizationAppPageState();
}

class _LocalizationAppPageState extends State<LocalizationAppPage> {
  static const PERIODIC_TIMEOUT = const Duration(minutes: 1);
  Timer _timer;
  bool toLoc = true;

  void initGateway() {
    _timer = new Timer.periodic(PERIODIC_TIMEOUT, SyncExecutor.execute);
  }

  LocalStorage storage = LocalStorage('survey');

  bool checkAuth() {
    toLoc = ((storage.getItem('city') != null) &&
        (storage.getItem('district') != null) &&
        (storage.getItem('state') != null));
    print(
        "auth --  ${storage.getItem('contact')} ${storage.getItem('isregistered')}");
    return (storage.getItem('contact') != null &&
        storage.getItem('isregistered'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            height: MediaQuery.of(context).size.height,
            margin: EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.2,
                ),
                new Text(
                  "Choose Your Language",
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.teal,
                  ),
                ),
                SizedBox(height: 10),
                new Text(
                  "अपनी भाषा चुनें",
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.teal[300],
                  ),
                ),
                SizedBox(height: 32),
                LanguagePickerWidget(),
                SizedBox(height: MediaQuery.of(context).size.height * 0.15),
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
                      onPressed: () {
                        String next = checkAuth()
                            ? (toLoc ? "/survey" : "/select_locations")
                            : "/login";
                        Navigator.of(context).pushNamed(next);
                      },
                    ),
                  ),
                ),
                SizedBox(height: 10),
                FutureBuilder<Database>(
                  future: DbHelper.getInstance().getDatabase(),
                  builder:
                      (BuildContext context, AsyncSnapshot<Database> snapshot) {
                    if (snapshot.hasData) {
                      var db = snapshot.data;
                      ItemStore(db);
                      Queue(db);
                      SyncExecutor.initExecutor(db, "token");
                      initGateway();
                    }
                    return SizedBox(
                      height: 1,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
