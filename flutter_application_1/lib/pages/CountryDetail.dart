import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/Country.dart';

class CountryDetail extends StatelessWidget {
  final Country Countrys;

  const CountryDetail({super.key, required this.Countrys});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 230, 88, 88),
      appBar: AppBar(
        title: Text(
          Countrys.name ?? "Country Details",
          style: const TextStyle(color: Colors.black87),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(80, 226, 24, 24),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(100.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Weather Icon
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(72, 222, 213, 213),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Hero(
                      tag: "${Countrys.name}_icon",
                      child: Image.network(
                        Countrys.weatherImageUrl ?? "",
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.cloud_off_rounded,
                              size: 60,
                              color: Colors.orange,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Country Name
                  Text(
                    Countrys.name ?? "Unknown",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Temperature
                  Text(
                    "${Countrys.temperature ?? '--'}*",
                    style: const TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.w300,
                      color: Colors.black87,
                    ),
                  ),

                  // Condition
                  Text(
                    Countrys.weatherCondition ?? "Clear",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
