Layout Decisions
As a fresher, I focused on keeping the UI simple, user-friendly, and intuitive. Here’s how I structured it:

Models:
created PetCenter Model consists of name ,type,rating......
Data:
for storing the mockdata i created Pet_Ceneter_Mock.dart.

Home Screen:
Clean design with navigation to different service categories like Grooming, Vet, Boarding, etc.
Each service is shown as a card for easy tapping and navigation.

Service Listing Screen:
Displays all pet centers offering the selected service.
Each card shows the image, name, service type, rating, availability badge (Open/Closed), and pet types supported.
Used ListView with horizontal scrolling for better UX.

Pet Center Detail Screen:
Includes a banner/header image.
Clearly shows name, address, contact info.
Lists all services offered with prices.
Shows available professionals with their images and titles (e.g., "Dr. Jane - Veterinarian").
A “Book Appointment” button is included (currently non-functional) to indicate future feature support.


Reasoning:
I wanted the app to feel calm, professional, and trustworthy, especially since it involves care for pets.
Icons and images are used to make it easy for users to recognize services without needing to read a lot.
I’ve used Flutter’s built-in widgets and applied proper padding, border radius, and shadows for a modern, card-based UI look.


Color Choices:
Accent Color: Light gray and white for backgrounds to keep the interface clean and minimal.
Badge Colors:Green for "Open",Red for "Closed"
Colors were chosen to ensure good contrast and accessibility.