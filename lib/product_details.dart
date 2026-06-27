import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp( 
      home: ProductDetails(), 
    ),
  ); 
}

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, this.product}); 
  
  final Map<String, dynamic>? product; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details", style: TextStyle(fontSize: 24)),
        centerTitle: true,
      ), 
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          spacing: 2, 
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.grey, width: 2
                ),
              ),
              child: Image.network('https://arabhardware.net/storage/uploads/2026-04/69e521e41e18c.macbook-neo-a18-pro.jpgmedium_large69e521e42712b.webp')
            ),
        
            Text(
              "Apple",
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            RichText(
              text: const TextSpan(
                text: '\$580.99 ',
                 style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                children: [
                  TextSpan(
                    text: '\$599.99',
                  style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                ),
                  ),
                TextSpan(
                  text: '  Save \$19 ',
                  style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
                ),
                  
                ]
              ),
            ),
            Row(
              children: [
                Icon(Icons.star, color: Colors.orange, size: 18),
                Icon(Icons.star, color: Colors.orange, size: 18),
                Icon(Icons.star, color: Colors.orange, size: 18),
                Icon(Icons.star, color: Colors.orange, size: 18),
                Icon(Icons.star, color: Colors.grey, size: 18),
              ],
            ),
            const SizedBox(height: 25),
            Text(
              "Description",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              "The MacBook Neo is Apple's newest budget-friendly laptop, announced on March 4, 2026. Priced at a record-low starting point of 599, it is designed primarily for students and everyday users looking for an affordable entry into the macOS ecosystem.",
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    ); 
  }
}