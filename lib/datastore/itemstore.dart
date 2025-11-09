import 'package:gumnamse/coral/queues.dart';
import 'package:gumnamse/model/item.dart';
import 'package:sembast/sembast.dart';

class ItemStore {
  String itemStoreName = "items";
  var db;
  static final ItemStore _instance = ItemStore._internal();

  ItemStore._internal();

  factory ItemStore(var db) {
    _instance.db = db;
    return _instance;
  }
  static ItemStore getInstance() {
    return _instance;
  }

  Future<void> save(Item item) async {
    print("Save the order " + item.toJson().toString());
    var store = stringMapStoreFactory.store(itemStoreName);
    var fields = item.toJson();
    var id = fields['fields']['Adhaar'];

    if (id == null) {
      id = fields['fields']['adhaar'];
    }
    if (id == null) {
      id = fields['fields']['Adhar'];
    }
    if (id == null) {
      id = fields['fields']['adhar'];
    }
    if (id == null) {
      id = fields['fields']['aAdhar'];
    }
    if (id == null) {
      id = fields['fields']['aadhar'];
    }
    if (id == null) {
      id = fields['fields']['AAdhar'];
    }
    if (id == null) {
      id = fields['fields']['Aadhar'];
    }
    if (id == null) {
      id = fields['fields']['Name'];
    }
    await store.record(id).put(db, item.toJson());
    QueueCommand queueCommand =
        new QueueCommand(id: id, name: "UpdateItem", data: id);
    print("q cmd: " + queueCommand.toString());
    await Queue.getInstance().saveCmd(queueCommand);
  }
}
