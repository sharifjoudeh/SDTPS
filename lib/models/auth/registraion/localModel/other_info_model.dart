import 'package:get/get.dart';

class OtherInfoModel {
  var firstname = ''.obs;
  var fathername = ''.obs;
  var idnumber = ''.obs;
  var gender = ''.obs;
  var country = ''.obs;
  var idType = ''.obs;

  bool get isValid {
    return firstname.value.isNotEmpty &&
        fathername.value.isNotEmpty &&
        idnumber.value.isNotEmpty &&
        gender.value.isNotEmpty &&
        country.value.isNotEmpty &&
        idType.value.isNotEmpty;
  }

  String getMissingFields() {
    String missing = '';
    if (firstname.value.isEmpty) missing += '• First Name\n';
    if (fathername.value.isEmpty) missing += '• Father Name\n';
    if (gender.value.isEmpty) missing += '• Gender\n';
    if (country.value.isEmpty) missing += '• Country\n';
    if (idType.value.isEmpty) missing += '• ID Type\n';
    if (idnumber.value.isEmpty) missing += '• ID Number\n';
    return missing;
  }

  void reset() {
    firstname.value = '';
    fathername.value = '';
    idnumber.value = '';
    gender.value = '';
    country.value = '';
    idType.value = '';
  }
}