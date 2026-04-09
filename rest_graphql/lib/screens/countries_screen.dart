import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

const String getCountries = """
query {
  countries {
    code
    name
    capital
  }
}
""";

class CountriesScreen extends StatelessWidget {
  const CountriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Countries Explorer 🌍"),
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),

      body: Query(
        options: QueryOptions(document: gql(getCountries)),

        builder: (result, {fetchMore, refetch}) {
          if (result.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (result.hasException) {
            return Center(child: Text(result.exception.toString()));
          }

          List countries = result.data!["countries"];

          return GridView.builder(
            padding: const EdgeInsets.all(20),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.8,
            ),
            itemCount: countries.length,

            itemBuilder: (context, index) {
              var country = countries[index];
              String code = country["code"];

              return Container(
                decoration: BoxDecoration(
                  color: Colors.pink.shade50,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),

                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// FLAG
                      Image.network(
                        "https://flagsapi.com/$code/flat/64.png",
                        height: 50,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.flag, size: 40),
                      ),

                      const SizedBox(height: 10),

                      /// COUNTRY NAME
                      Text(
                        country["name"],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 5),

                      /// CAPITAL
                      Text(
                        country["capital"] ?? "No capital",
                        style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
