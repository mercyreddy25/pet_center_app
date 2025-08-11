import 'package:flutter/material.dart';
import 'package:pet_services_app/Data/pet_center_mock.dart';
import 'package:pet_services_app/Models/pet_center.dart';
import 'package:pet_services_app/app_colors.dart';
import 'package:pet_services_app/screens/pet_center_detail.dart';
import 'package:pet_services_app/screens/service_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final categories = [ 'Grooming', 'Training', 'Walking', 'Vet'];
     String? selectedCategory;
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.greycolor,
        elevation: 0,
        title: const Text(
          'Pet Care',
          style: TextStyle(color: Colors.white),
        ),
       
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for services or providers',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppColors.borderPrimary,
                    width: 1,
                  )
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppColors.grey,
                    width: 1,
                  ),
                ),
              ),
            ),
          ),

          // Category Filters
         SizedBox(
  height: 40,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    itemCount: categories.length,
    itemBuilder: (context, index) {
      final category = categories[index];
      final isSelected = selectedCategory == category;

      return Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: ChoiceChip(
          label: Text(category),
          selected: isSelected,
          selectedColor: AppColors.redPrimary, 
          onSelected: (selected) {
            setState(() {
              selectedCategory = category;
            });

           Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => ServiceListingScreen(category: category), 
  ),
);

          },
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
          backgroundColor: Colors.grey[200],
        ),
      );
    },
  ),
),


          const SizedBox(height: 16),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                const Text(
                  "Pet Centers",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1D1616),
                  ),
                ),
                const SizedBox(height: 12),

                ListView.builder(
                  shrinkWrap: true, 
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: mockPetCenters.length,
                  itemBuilder: (context, index) {
                    return _buildServiceCard(mockPetCenters[index]);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(PetCenter petCenter) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(2, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         
          ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: Image.asset(
    petCenter.imagePath.isNotEmpty
        ? petCenter.imagePath
        : 'assets/images/default.png',
    height: 200,
    width: double.infinity,
    fit: BoxFit.cover,
  ),
),

          const SizedBox(height: 8),

          Text(
            petCenter.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),

          Text(
            petCenter.services.isNotEmpty ? petCenter.services[0].type : '',
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 4),

          
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              Text(petCenter.rating.toString()),
              const Spacer(),
              Chip(
                label: Text(
                  petCenter.isOpen ? "Open" : "Closed",
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: petCenter.isOpen ? Colors.green : AppColors.redPrimary,
                padding: EdgeInsets.zero,
              )
            ],
          ),

          const SizedBox(height: 6),
      
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PetCenterDetailScreen(petCenter: petCenter),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Book Now',
              style: TextStyle(color: Colors.white),
            ),
          ),

         
        ],
      ),
    );
  }
}
