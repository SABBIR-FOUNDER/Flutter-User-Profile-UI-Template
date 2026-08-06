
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
              horizontal: 16.0, vertical: 16.0),
          child: Column(
            children: [ //Main Profile View],
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18.0),
                  border: Border.all(
                      color: const Color(0xFFD88FC9), width: 1),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                      blurStyle: BlurStyle.normal,
                    ),
                  ],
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
                                borderRadius: BorderRadius.circular(8.0),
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

              const SizedBox(height: 24), //Lower Section Starts here
              Row(
                children: [
                  Expanded(child: Divider(color: Color(0xDBCBD5E1),thickness: 1),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "Interests",
                      style: TextStyle(
                        color: Color(0xFF1E293B),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  Expanded(
                      child: Divider(color: Color(0xFFCBD5E1),thickness: 1),
                  ),
                ],
              ),
              const SizedBox(height: 19), //Double Card Section
              Row(
                children: [ //Wild card number 1
                  Expanded(
                    child: _InterestCard(
                      imageUrl:"https://scontent.fdac41-2.fna.fbcdn.net/v/t39.30808-6/467993326_535769862698521_5609609772775628891_n.jpg?stp=dst-jpg_tt6&cstp=mx958x960&ctp=s958x960&_nc_cat=103&ccb=1-7&_nc_sid=a5f93a&_nc_ohc=eNoUhwW9RP8Q7kNvwGsWyvd&_nc_oc=AdqvVeVpEl6JPGLIsdvDHsP6KtK5RV6Adv7KXHu4hmFTu4Igm46B6Z-J3FV152u3Udc&_nc_zt=23&_nc_ht=scontent.fdac41-2.fna&_nc_gid=8PpgwcDgzbeXKbx8LwaTfg&_nc_ss=7b2a8&oh=00_AQFInOIUOCoSfJTpHC4n_mjyYjMhyUxieIvI3YQ73dVnIg&oe=6A7A9078",
                      title: "Modeling",
                      description: "Champion Title Holder 'Top Model Bangladesh 2022'",
                      onPressed: (){},
                    ),
                  ),
                  const SizedBox( width: 12), //Card number 2
                  Expanded(
                      child: _InterestCard(
                        imageUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRY-N7DUC5H0mh4y_dgMTNOXaOOEEJZfBS_4V8im0sS2ECoVXFzotsIrU&s=10",
                        title: "App Development",
                          description: "Brining Ideas to Life!",
                          onPressed: (){},
                      ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InterestCard extends StatelessWidget{
  final String imageUrl;
  final String title;
  final String description;
  final VoidCallback onPressed;
  
  const _InterestCard({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.onPressed,
});
  @override
  Widget build(BuildContext context) {
   return Container(
     decoration: BoxDecoration(
       color: Colors.white,
       borderRadius: BorderRadius.circular(12.0),
       border:  Border.all(color: const Color(0xFFE2E8F0), width: 1),
     ),
     child: Padding(
         padding:const EdgeInsets.all(10),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           ClipRRect(
             borderRadius: BorderRadius.circular(8.0),
             child: Image.network(
               imageUrl,
               height: 100,
               width: double.infinity,
               fit: BoxFit.cover,
             ),
           ),
           
           const SizedBox(height: 12),
           Text(
             title,
             style: const TextStyle(
               color: Color(0xFF1E293B),
                 fontSize: 16,
                 fontWeight: FontWeight.bold,
             ),
           ),
           //De eee double s
           SizedBox(
             height: 36,
             child: Text(
               description,
               style: const TextStyle(
                 color: Color(0xFF64748B),
                 fontSize: 12,
                 height:1.3,
               ),
               maxLines: 2,
               overflow: TextOverflow.ellipsis,
             ),
           ),
           const SizedBox(height: 12),

           //But on on and on
           SizedBox(
             width: double.infinity,
             child: ElevatedButton(
                 onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF1F5F9),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                ),
               child: const Text(
                 "View More and More",
                 style: TextStyle(
                   color: Color(0xFF0066FF),
                   fontSize: 13,
                   fontWeight: FontWeight.w600,
                 ),
               ),
             ),
             
           ),

         ],


       ),


     ),
     
     
   );
    
    
  }
  
  
  
}


