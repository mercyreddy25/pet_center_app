import 'package:flutter/material.dart';
import 'package:pet_services_app/Data/pet_center_mock.dart';
import 'package:pet_services_app/app_colors.dart';

class ServiceListingScreen extends StatelessWidget {
  final String category;

  const ServiceListingScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {

    final filteredCenters = mockPetCenters.where((center) {
      return center.services.any((service) => service.type == category);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('$category Services'),
        backgroundColor: AppColors.greycolor,
        foregroundColor: Colors.white,
      ),
      body: filteredCenters.isEmpty
          ? const EmptyServicesWidget()
       :
      ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filteredCenters.length,
        itemBuilder: (context, index) {
          final center = filteredCenters[index];

          
          final matchedService = center.services.firstWhere(
            (service) => service.type == category,
            orElse: () => center.services.first,
          );

          return  Container(
  margin: const EdgeInsets.only(bottom: 16),
  padding: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: const [
      BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(2, 2)),
    ],
  ),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
     
      ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          center.imagePath.isNotEmpty ? center.imagePath : 'assets/images/default.png',
          height: 120,
          width: 120,
          fit: BoxFit.cover,
        ),
      ),

      const SizedBox(width: 12),

      
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              center.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              matchedService.type,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(center.rating.toString()),
                const Spacer(),
                Chip(
                  label: Text(
                    center.isOpen ? 'Open' : 'Closed',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: center.isOpen ? Colors.green : AppColors.redPrimary,
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: matchedService.petTypes.map((petType) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.pets, size: 20),
                    const SizedBox(width: 4),
                    Text(petType),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    ],
  ),
);

        },
      ),
    );
  }
}

class EmptyServicesWidget extends StatelessWidget {
  const EmptyServicesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.info_outline, size: 60, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No Services Available',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

