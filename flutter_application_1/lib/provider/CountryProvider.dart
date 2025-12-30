import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/Country.dart';
import 'package:flutter_application_1/services/CountryServices.dart';

class CountryProvider extends ChangeNotifier {
  List<Country>? con;
  Future<void> getCountrys() async {
    con = (await CountryServices().GetCountries()).countries;
    notifyListeners();
  }
}
