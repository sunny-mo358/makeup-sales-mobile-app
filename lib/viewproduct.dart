import 'package:flutter/material.dart';
import 'cart.dart'; 

class ViewProduct extends StatelessWidget {
  final String productName;
  final String category;
  final String price;
  final String imagePath;

  const ViewProduct({
    super.key,
    required this.productName,
    required this.category,
    required this.price,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // العودة للصفحة السابقة
          },
        ),
        title: const Text(
          'Product Details',
          style: TextStyle(color: Colors.black),
        ),
        elevation: 0, 
      ),
      body: Stack(
        children: [
          // الصورة الرئيسية للمنتج
          Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: double.infinity,
              height: 450,
              child: Image.asset(
                imagePath, // ← الصورة بتتغير
                fit: BoxFit.cover,
              ),
            ),
          ),
          // الفريم بأسفل الصورة
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: 400,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              decoration: const BoxDecoration(
                color: Color(0xFFF6EDED),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  SizedBox(
                    width: 380,
                    height: 250,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 150,
                          child: Text(
                            productName, // ← اسم المنتج
                            style: const TextStyle(
                              color: Color.fromARGB(255, 29, 28, 28),
                              fontSize: 44,
                              fontFamily: 'Sulphur Point',
                              height: 0,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          category, // ← نوع المنتج
                          style: const TextStyle(
                            color: Color(0xFFAA9E9E),
                            fontSize: 20,
                            fontFamily: 'Sulphur Point',
                            height: 1.2,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          price, 
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Sulphur Point',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Cart(
                              cartItem: {
                                'productName': productName,
                                'category': category,
                                'price': price,
                                'imagePath': imagePath,
                              },
                            ), 
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE49E96), 
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Add to Cart',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
