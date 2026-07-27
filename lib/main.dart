import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Contact List",
      home: ContactPage(),
    );
  }
}

class ContactPage extends StatelessWidget {
  ContactPage({super.key});

  final List<Map<String, String>> contacts = [
    {
      "name": "Jawad",
      "phone": "01877-777777",
    },
    {
      "name": "Ferdous",
      "phone": "01673-777777",
    },
    {
      "name": "Hasan",
      "phone": "01745-777777",
    },
    {
      "name": "Hasan",
      "phone": "01745-777777",
    },
    {
      "name": "Hasan",
      "phone": "01745-777777",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact List"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [

            TextFormField(
              decoration: const InputDecoration(
                hintText: "Hasan",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextFormField(
              decoration: const InputDecoration(
                hintText: "01745-777777",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Add"),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,

                itemBuilder: (context, index) {

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),

                    child: ListTile(

                      leading: const Icon(
                        Icons.person,
                        size: 35,
                      ),

                      title: Text(
                        contacts[index]["name"]!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Text(
                        contacts[index]["phone"]!,
                      ),

                      trailing: const Icon(
                        Icons.call,
                        color: Colors.blue,
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}