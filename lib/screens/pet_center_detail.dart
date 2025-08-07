import 'package:flutter/material.dart';
import 'package:pet_services_app/Models/pet_center.dart';
import 'package:pet_services_app/app_colors.dart';

class PetCenterDetailScreen extends StatelessWidget {
  final PetCenter petCenter;

  const PetCenterDetailScreen({super.key, required this.petCenter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(petCenter.name),
        backgroundColor: AppColors.greycolor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
             ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 12 / 9, 
              child: Image.asset(
                petCenter.imagePath.isNotEmpty
            ? petCenter.imagePath
            : 'assets/images/default.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          
          
              const SizedBox(height: 16),
          
              // Name, location and contact
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      petCenter.name,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [  
                        Icon(
                        Icons.location_on,
                      ),
                      Text(petCenter.location, style: const TextStyle(fontSize: 16)),
                      ] 

                      
                      
                    ),
                    
                    const SizedBox(height: 4),

                   Row(
                      children: [  
                        Icon(
                        Icons.phone,
                      ),
                      Text(petCenter.phoneNumber, style: const TextStyle(fontSize: 16)),
                      ] 

                      
                      
                    ),
                  ],
                ),
              ),
          
              const SizedBox(height: 20),
          
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Services Offered",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    ...petCenter.services.map((service) => ListTile(
                          title: Text(service.type),
                          subtitle: Text("For: ${service.petTypes.join(', ')}"),
                          trailing: Text("₹${service.price.toStringAsFixed(0)}"),
                        )),
                  ],
                ),
              ),
          
              const SizedBox(height: 20),
          
              // Professional info
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Available Professional",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        ClipOval(
  child: Image.asset(
    petCenter.professional.imagePath,
    width: 50, 
    height: 50,
    fit: BoxFit.contain, 
  ),
),

                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              petCenter.professional.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            Text(
                              petCenter.professional.expertise,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
          
              const SizedBox(height: 30),
          
             
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                     
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Book Appointment",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                  ),
                ),
              ),
          
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
