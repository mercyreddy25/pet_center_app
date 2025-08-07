

import 'package:pet_services_app/Models/pet_center.dart';

final List<PetCenter> mockPetCenters = [
  PetCenter(
    name: 'M&M Waggy Tales',
    location: 'Hyderabad',
    rating: 4.8,
    imagePath: 'lib/assets/pet_care_1.png',
    isOpen: true,
    services: [
      Service(type: 'Grooming', petTypes: ['Dog', 'Cat'],price: 500),
    ],
    phoneNumber: '09705241131',
    professional: Professional(
      name: 'Dr. John Doe',
      expertise: 'Veterinarian',
      imagePath: 'lib/assets/Vet_1.png',
    ),
  ),
  PetCenter(
    name: 'Nikkis Pet World ',
    location: 'Hyderabad',
    rating: 4.5,
    imagePath: 'lib/assets/pet_care_2.png',
    isOpen: false,
    services: [
      Service(type: 'Boarding', petTypes: ['Dog','Cat'],price: 400),
    ],
    phoneNumber: '09705241132',
    professional: Professional(
      name: 'Dr. Jane',
      expertise: 'Veterinarian',
      imagePath: 'lib/assets/Vet_2.png',
    ),

  ),
  PetCenter(
    name: 'Akshaya Pet Clinic',
    location: 'Hyderabad',
    rating: 4.7,
    imagePath: 'lib/assets/pet_care_3.png',
    isOpen: true,
    services: [
      Service(type: 'Vet', petTypes: ['Dog', 'Cat'], price: 500),
      Service(type: 'Grooming', petTypes: ['Cat'],price: 400), 
    ],
    phoneNumber: '09705241133',
    professional: Professional(
      name: 'Dr.Jane Smith',
      expertise: 'Pet Nutritionist',
      imagePath: 'lib/assets/Vet_3.png',
    ),
  ),
];
