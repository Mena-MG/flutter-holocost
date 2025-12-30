class Country {
  int? id;
  String? name;
  String? temperature;
  String? weatherImageUrl;
  String? countryImageUrl;
  String? weatherCondition;

  Country({
    this.id,
    this.name,
    this.temperature,
    this.weatherImageUrl,
    this.countryImageUrl,
    this.weatherCondition,
  });

  Country.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    temperature = json['tempreature'];
    weatherImageUrl = json['weatherImageUrl'];
    countryImageUrl = json['countryImageUrl'];
    weatherCondition = json['weatherCondition'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['tempreature'] = this.temperature;
    data['weatherImageUrl'] = this.weatherImageUrl;
    data['countryImageUrl'] = this.countryImageUrl;
    data['weatherCondition'] = this.weatherCondition;
    return data;
  }
}

class CountryList {
  List<Country> countries;
  CountryList({required this.countries});

  factory CountryList.fromJson(Map<String, dynamic> json) {
    var list = json['country'] as List;
    List<Country> countries = list.map((i) => Country.fromJson(i)).toList();
    return CountryList(countries: countries);
  }
}





