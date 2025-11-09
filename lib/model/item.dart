import 'dart:convert';

/*

  var data = {
    "name": "",
    "adhaar": "",
    "age": "",
    "gender": "",
    "education": "",
    "address": "",
    "city": "",
    "maritalStatus": "",
    "district": "",
    "state": "",
  };

*/

class Item {
  dynamic fields;
  Item({
    this.fields,
  });

  Map<String, dynamic> toJson() {
    return {
      'fields': fields,
    };
  }

  factory Item.fromJson(Map<String, dynamic> map) {
    return Item(
      fields: map['fields'],
    );
  }
}

// class Item {
//   String surveyType;
//   String adhaar;
//   String name;
//   String age;
//   String gender;
//   String education;
//   String address;
//   String city;
//   String maritalStatus;
//   String district;
//   String state;

//   Item(
//       {this.surveyType,
//       this.adhaar,
//       this.name,
//       this.age,
//       this.gender,
//       this.education,
//       this.address,
//       this.city,
//       this.maritalStatus,
//       this.district,
//       this.state});

//   Map<String, dynamic> toJson() {
//     return {
//       'surveytype': this.surveyType,
//       'adhaar': this.adhaar,
//       'name': this.name,
//       'age': this.age,
//       'gender': this.gender,
//       'education': this.education,
//       'address': this.address,
//       'city': this.city,
//       'maritalStatus': this.maritalStatus,
//       'district': this.district,
//       'state': this.state
//     };
//   }

//   static Item fromJson(Map<String, dynamic> map) {
//     return Item(
//         surveyType: map['surveyType'],
//         adhaar: map['adhaar'],
//         name: map['name'],
//         age: map['age'],
//         gender: map['gender'],
//         education: map['education'],
//         address: map['address'],
//         city: map['city'],
//         maritalStatus: map['maritalStatus'],
//         district: map['district'],
//         state: map['state']);
//   }
// }
