import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PetsListScreen extends StatefulWidget {
  const PetsListScreen({super.key});

  @override
  State<PetsListScreen> createState() => _PetsListScreenState();
}

class _PetsListScreenState extends State<PetsListScreen> {
  List breeds = [];

  Future getBreeds() async {
    final response = await http.get(
      Uri.parse("https://dog.ceo/api/breeds/list/all"),
    );

    final data = jsonDecode(response.body);

    setState(() {
      breeds = data["message"].keys.toList();
    });
  }

  @override
  void initState() {
    super.initState();
    getBreeds();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dog Breeds 🐶"),
        backgroundColor: Colors.pinkAccent,
      ),

      body: breeds.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: breeds.length,
              itemBuilder: (context, index) {
                final breed = breeds[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.network(
                      "https://images.dog.ceo/breeds/hound-afghan/n02088094_1003.jpg",
                      width: 60,
                      fit: BoxFit.cover,
                    ),

                    title: Text(
                      breed.toUpperCase(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: const Text("Dog Breed"),
                  ),
                );
              },
            ),
    );
  }
}
