
import 'package:flutter/material.dart';

void main (){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Profile UI",
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFFFFFFF),
        useMaterial3: true,

      ),
      darkTheme: ThemeData(scaffoldBackgroundColor: Color (0x594A4A55),
          useMaterial3: true,
      ),

      home: const ProfileScreen(),

    );
  }
}
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
              horizontal: 16.0, vertical: 24.0),
          child: Column(
            children: [ //Main Prifile View],
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18.0),
                  border: Border.all(
                      color: const Color(0xFFC847BA), width: 1),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                      blurStyle: BlurStyle.normal,
                    ),
                  ]
                ),
                child: Column( //This is for profile Image
                  children: [
                    const CircleAvatar(
                      radius: 80,
                      backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-upbhxWFJEsgeXDCevt5LmWFO0hN6UrkZSYyMltLQMg&s'
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text("SABBIR AHAMMED (Founder)", //Name
                     textAlign: TextAlign.center,
                      style: TextStyle(

                        fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF000000),
                    ),
                    ),

                    const Text(
                      "Flutter Developer",
                      style: TextStyle(
                        fontSize: 20,
                      color: Colors.black,
                      fontWeight: FontWeight.w800
                      ),
                    ),

                    //Bio
                    const Text(
                      "Passionate about creating user-friendly and engaging digital experiences.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),

                    //Devider Line
                    const SizedBox(height: 14),
                    const Divider(color: Color(0x40B6B6D3), thickness: 2),
                    const SizedBox(height: 20),
                    //Contact Information
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row (
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.email_rounded,
                              size: 20,
                                color: Color(0xFF334155),
                              ),

                              SizedBox(width: 12),
                              Text ("sabbir@flutter.com",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                              ),
                            ],
                          ),
                          SizedBox( height: 10),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.phone,
                                  size: 20,
                                  color: Color(0xFF334155)
                              ),
                              SizedBox(width: 12),
                              Text ("+44 77 08XXXXXX",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20), //Creating space For Follow Button
                    Row(
                      children: [
                        Expanded(
                        child: ElevatedButton(

                            onPressed: (){},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0066FF),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(8.0),
                            ),
                          ),
                          child: const Text("Follow",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          ),
                        ),
                        ),

                        const SizedBox(height: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: (){},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              side: const BorderSide(color: Color(0xFFCBD5E1)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(8.0),
                              ),
                            ),
                            child: const Text(
                              "Message",
                              style: TextStyle(
                                color: Color(0xFF1E293B),
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),



            ],
          ),

        ),
      ),


    );
  }

}


