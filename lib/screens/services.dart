import 'package:flutter/material.dart';
import 'package:pet_services_app/app_colors.dart';
import 'package:pet_services_app/screens/service_list.dart';

class ServicesPage extends StatelessWidget {
  final List<Map<String, String>> services = [
    {
      'title': 'Pet Boarding',
      'description': 'Perfect if your pet needs overnight pet care.',
      'image': 'lib/assets/pet_boarding.png',
      'category':'Boarding'
    },
    {
      'title': 'Pet Day Care',
      'description': 'Daytime pet care in your pet sitter’s pet-friendly home.',
      'image': 'lib/assets/pet_care_1.png',
      'category':'Day Care'
    },
    {
      'title': 'Pet Sitting',
      'description': 'For pets that need drop ins at their home or house-sitting overnight.',
      'image': 'lib/assets/pet_sitting.png',
      'category':'Sitting'
    },
    {
      'title': 'Dog Walking',
      'description': 'For dogs that need a walk or two.',
      'image': 'lib/assets/dog_walking.png',
      'category':'Walking'
    },
   
    {
      'title': 'Pet Grooming',
      'description': 'Give your pet a new look.',
      'image': 'lib/assets/pet_care_2.png',
      'category':'Grooming'
    },
    {
      'title': 'Pet Training',
      'description': 'For training pets to be in their best behavior.',
      'image': 'lib/assets/pet_training.png',
      'category':'Training'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        title: Text('Services'),
        backgroundColor: AppColors.greycolor, 
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: services.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 3 / 4, 
          ),
          itemBuilder: (context, index) 
          {
            final service = services[index];
            return GestureDetector(
              onTap: () {
               Navigator.push(
  context,
  PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 300), 
    pageBuilder: (context, animation, secondaryAnimation) =>
        ServiceListingScreen(category: service['category']!),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0); 
      const end = Offset.zero;
      const curve = Curves.ease;

      var tween = Tween(begin: begin, end: end)
          .chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  ),
);

              },
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: Colors.grey.shade300),
                ),
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Expanded(
                        child: service['image'] != null
                            ? Image.asset(
                                service['image']!,
                                fit: BoxFit.contain,
                                
                                colorBlendMode: BlendMode.saturation,
                              )
                            : Icon(Icons.pets, size: 80, color: Colors.grey),
                      ),
                      SizedBox(height: 12),
                      Text(
                        service['title'] ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 6),
                      Text(
                        service['description'] ?? '',
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
