import 'package:flutter/material.dart';
import 'package:myapp/models/%20model.dart';
//import 'package:myapp/models/model.dart'; // Corrected import path
import 'detailPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch:  Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(221, 245, 241, 241),
      appBar: AppBar(
        title: Text('Plant Shop'),
        backgroundColor: const Color.fromARGB(255, 147, 236, 150),
        actions: [
          IconButton(
            icon: Icon(Icons.menu),
            onPressed: () {
              // Handle menu action
            },
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              // Handle cart action
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for plants...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          // Horizontal ListView for Categories
          Container(
            height: 70, // Set a fixed height for the horizontal list
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildCategoryButton("Popular"),
                _buildCategoryButton("Outdoor"),
                _buildCategoryButton("Indoor"),
                _buildCategoryButton("Top Pick"),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 15, top: 20),
            child: Text("Plant Gallery", style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: datalist.length,
              itemBuilder: (BuildContext context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(plant: datalist[index]),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      width: 150, 
                      color:  Colors.blueGrey, // Set a fixed width for each plant item
                      child: Column(
                        children: [
                          Hero(
                            tag: datalist[index].plantName.toString(),
                            child: Image.network(
                              datalist[index].plantImage.toString(),
                              height: 150,
                              width: 150,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.error, size: 50);
                              },
                            ),
                          ),
                          SizedBox(height: 4), // Add space between image and text
                          Center(
                            child: Text(
                              datalist[index].plantName.toString(),
                              style: TextStyle(color: Colors.black, fontSize: 20),
                            ),
                          ),
                          Center(
                            child: Text(
                              '\$${datalist[index].plantPrice[0].plantPrice.toString()}', // Accessing the first Plant object in the list
                              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(10),
            color: Colors.yellow[100],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Free Shipping on Orders Over \$50!'),
                Icon(Icons.local_shipping),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper method to build category buttons
  Widget _buildCategoryButton(String title) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 50,
        width: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.blue,
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }
}