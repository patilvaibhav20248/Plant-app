class Data {
  String? plantName;
  String? plantImage;
  String? lightRequirement; // New field for light requirement
  String? waterRequirement; // New field for water requirement
  String? temperatureRequirement; // New field for temperature requirement
  String? plantType; // New field for plant type
  String? plantCategory; // New field for plant category
  List<Plant> plantPrice; // This should be a list of Plant objects
  
  Data({
    this.plantName,
    this.plantImage,
    this.lightRequirement,
    this.waterRequirement,
    this.temperatureRequirement,
    this.plantType,
    this.plantCategory,
    required this.plantPrice,
    
  });
}

class Plant {
  double plantPrice;
  String plantDescription;
   // Added price property

  Plant({
     required this.plantPrice, // Ensure price is required
    required this.plantDescription,
    
    
  });
}

// Sample data
List<Data> datalist = [
  Data(
    plantName: "Palm",
    plantImage: "https://m.media-amazon.com/images/I/816wj+eaa+L._UF894,1000_QL80_.jpg",
    lightRequirement: "Bright, indirect light",
    waterRequirement: "Every 2-3 weeks",
    temperatureRequirement: "35°F to 45°F",
    plantType: "Big",
    plantCategory: "Outdoor",
    plantPrice: [
      Plant(
        plantPrice: 100.0,
        plantDescription: "Palm trees are characterized by their tall, unbranched trunks (though some have branching stems or are even vines) and large, often evergreen leaves, which can be either palmate (fan-shaped) or pinnate (feather-shaped).",
      ),
    ],
    
  ),
  // Add other plants similarly...

  Data(
    plantName: "Rose",
    plantImage: "https://bouqs.com/blog/wp-content/uploads/2024/02/shutterstock_368490641-min-1080x719.jpg",
    lightRequirement: "Bright, indirect light",
    waterRequirement: "Daily",
    temperatureRequirement: "65°F to 75°F",
    plantType: "Small",
    plantCategory: "Outdoor",
    plantPrice: [
      Plant(
        plantPrice: 150.0,
        plantDescription: "A rose is a woody perennial flowering plant of the genus Rosa, in the family Rosaceae. They are known for their beautiful, often fragrant flowers, which come in a wide array of colors.",
      ),
    ],
  ),
  Data(
    plantName: "Bonsai",
    plantImage: "https://static.toiimg.com/thumb/resizemode-4,width-1200,height-900,msid-74203450/74203450.jpg",
    lightRequirement: "Bright, indirect light",
    waterRequirement: "Daily",
    temperatureRequirement: "60°F to 75°F",
    plantType: "Small",
    plantCategory: "Indoor",
    plantPrice: [
      Plant(
        plantPrice: 80.0,
        plantDescription: "Bonsai is the Japanese art of growing and shaping miniature trees in containers, with a long documented history of influences and native Japanese development over a thousand years, and with unique aesthetics, cultural history, and terminology derived from its evolution in Japan.",
      ),
    ],
  ),
  Data(
    plantName: "Tulasi",
    plantImage: "https://media.istockphoto.com/id/843955686/photo/thai-holy-basil-flowering-shining-over-dark-background.jpg?s=612x612&w=0&k=20&c=0ss20SutAmY6JNrxdLoWGAEgs5-SI-VKFUXyjzkW1ZA=",
    lightRequirement:"Bright, indirect light",
    waterRequirement: "Daily",
    temperatureRequirement: "35°F to 40°F",
    plantType: "Small",
    plantCategory: "Outdoor",
    plantPrice: [
      Plant(
        plantPrice: 80.0,
        plantDescription: "Tulsi is an aromatic shrub in the basil family Lamiaceae.Ayurveda, traditional system of Indian medicine. Ayurvedic medicine is an example of a well-organized system of traditional health care.",
      ),
    ],
  ),
  // Add other plants similarly...
];
