

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main (){
  runApp(const ContactListApp());

}

class ContactListApp extends StatelessWidget {
  const ContactListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: ContactListScreen(),
    );
  }
}

class ContactListScreen extends StatelessWidget {
  const ContactListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> contacts = [
      {"name" : "Jawad", "Number" : "01877-777777"},
      {"name" : "Fredous", "Number" : "01673-777777"},
      {"name" : "Hasan", "Number" : "01745-777777"},
      {"name" : "Hasan", "Number" : "01745-777777"},
      {"name" : "Hasan", "Number" : "01745-777777"},
    ];


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Contact List",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),),

        centerTitle: true,
        backgroundColor: const Color(0xFF607D88),
        elevation: 0,
      ),
      body: Padding(padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              initialValue: "Hasan",
              style: const TextStyle(fontSize: 18),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
            const SizedBox (height: 12),

            //Phone number
            TextFormField(
              initialValue: "01745-000000",
              style: const TextStyle(fontSize: 18),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12 ,vertical: 14),
              ),

            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF607D8B),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(4),
                  ),
                ),

                child: const Text(
                  "Add",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),


            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index){
                  return Card(
                    color: const Color(0xFFF2F4F5),
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 8.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),

                    child: ListTile(
                      leading: const Icon(
                        Icons.person_2,
                        size: 38,
                        color: Color(0xFF6D4C41),
                      ),

                      title: Text(
                        contacts[index]["name"]!,
                        style: const TextStyle(
                          color: Color(0xFFE57373),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),


                      subtitle: Text(
                        contacts[index]["Number"]!,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 15,
                        ),
                      ),

                      trailing: const Icon(
                        Icons.phone,
                        color: Colors.blue,
                      ),
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );

  }

}