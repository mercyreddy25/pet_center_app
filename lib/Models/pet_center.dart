

class PetCenter {
  final String name;
  final String location;
  final double rating;
  final String imagePath;
   final List<Service> services;
  final bool isOpen;
  final String phoneNumber; 
  final Professional professional;

  PetCenter({
    required this.name,
    required this.location,
    required this.rating,
    required this.imagePath,
    required this.services,
    required this.isOpen,
    required this.phoneNumber,
    required this.professional,
  });
}
class Service {
  final String type;
  final List<String> petTypes;
  final int price; 

  Service({
    required this.type,
    required this.petTypes,
    required this.price,
  });
}
class Professional {
  final String name;
  final String expertise;
  final String imagePath;

  Professional({
    required this.name,
    required this.expertise,
    required this.imagePath,
  });
}