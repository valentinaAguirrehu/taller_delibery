import 'package:flutter/material.dart';
import '../services/rest_dog_service.dart';
import '../models/dog_model.dart';

class DogsScreen extends StatefulWidget {
  const DogsScreen({super.key});

  @override
  State<DogsScreen> createState() => _DogsScreenState();
}

class _DogsScreenState extends State<DogsScreen> {
  final RestDogService api = RestDogService();
  late Future<List<Dog>> dogs;

  @override
  void initState() {
    super.initState();
    dogs = api.getDogs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dog Breeds")),

      body: FutureBuilder<List<Dog>>(
        future: dogs,

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final dog = data[index];

              return ListTile(
                title: Text(dog.name),
                subtitle: Text(
                  "Life span: ${dog.minLife}-${dog.maxLife} years",
                ),
              );
            },
          );
        },
      ),
    );
  }
}
