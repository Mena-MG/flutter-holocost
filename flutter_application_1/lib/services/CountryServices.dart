import 'package:dio/dio.dart';
import 'package:flutter_application_1/model/Country.dart';

class CountryServices {
  // https://iats.runasp.net/api/Country/GetCountries

  Future<CountryList> GetCountries() async {
    Response res = await Dio().get(
      "https://iats.runasp.net/api/Country/GetCountries",
    );
    return CountryList.fromJson(res.data);
  }
}
