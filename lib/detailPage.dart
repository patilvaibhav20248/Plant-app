import 'package:flutter/material.dart';
import 'package:myapp/models/%20model.dart';
//import 'package:myapp/models/model.dart'; // Ensure this import path is correct

class DetailPage extends StatefulWidget {
  final Data plant;

  const DetailPage({Key? key, required this.plant}) : super(key: key);

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false; // State variable to track favorite status
  bool isExpanded = false; // State variable to track if the description is expanded

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      
        title: Text(widget.plant.plantName ?? ''),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.black,
            ),
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite; // Toggle favorite status
              });
            },
          ),
        ],
      ),
     
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: widget.plant.plantName.toString(),
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  Image.network(
                    widget.plant.plantImage.toString(),
                    height: 165,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Text(
              widget.plant.plantName ?? '',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              'Type: ${widget.plant.plantType ?? 'N/A'}',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 4),
            Text(
              'Category: ${widget.plant.plantCategory ?? 'N/A'}',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 4),
            Text(
              'Price: \$${widget.plant.plantPrice[0].plantPrice.toString()}',
              style: TextStyle(fontSize: 20, color: Colors.green),
            ),
            SizedBox(height: 4),
            // Description with Read More functionality
            Text(
              widget.plant.plantPrice[0].plantDescription,
              maxLines: isExpanded ? null : 2, // Expand if isExpanded is true
              overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis, // Show ellipsis if not expanded
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 1),
            TextButton(
              onPressed: () {
                setState(() {
                  isExpanded = !isExpanded; // Toggle the expanded state
                });
              },
              child: Text(isExpanded ? 'Read Less' : 'Read More'), // Change button text based on state
            ),
            SizedBox(height: 4),
            // New section for light, water, and temperature requirements
            Row(
              children: [
                Icon(Icons.wb_sunny, color: Colors.orange),
                SizedBox(width: 1),
                Text(widget.plant.lightRequirement ?? 'N/A', style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 1),
            Row(
              children: [
                Icon(Icons.opacity, color: Colors.blue),
                SizedBox(width: 1),
                Text(widget.plant.waterRequirement ?? 'N/A', style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 1),
            Row(
              children: [
                Icon(Icons.thermostat, color: Colors.red),
                SizedBox(width: 1),
                Text(widget.plant.temperatureRequirement ?? 'N/A', style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 2),
            
                      ],
                    )
                  
                )
    
              
            
   
    );
  }
}