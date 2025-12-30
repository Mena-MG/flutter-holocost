// CountryPage
import 'package:flutter_application_1/pages/CountryDetail.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/provider/CountryProvider.dart';
import 'package:provider/provider.dart';

class CountryPage extends StatefulWidget {
  const CountryPage({super.key});

  @override
  State<CountryPage> createState() => _CountryPageState();
}

class _CountryPageState extends State<CountryPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CountryProvider>(context, listen: false).getCountrys();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 230, 88, 88),
      ),
      body: Consumer<CountryProvider>(
        builder: (context, value, child) {
          var contry = value.con;
          if (contry == null) {
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, i) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CountryDetail(Countrys: contry[i]),
                          ),
                        );
                      },
                      leading: Image.network(
                        contry[i].countryImageUrl ?? "",
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.image),
                        width: 50,
                        height: 50,
                      ),
                      title: Text(contry[i].name ?? "Unknown"),
                      subtitle: Text("${contry[i].temperature ?? ""}*"),
                      trailing: Icon(Icons.arrow_forward_ios),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
