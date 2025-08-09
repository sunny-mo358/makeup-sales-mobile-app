import 'package:first_project/viewproduct.dart';
import 'package:flutter/material.dart';

class Productes extends StatefulWidget {
  const Productes({super.key});

  @override
  State<Productes> createState() => _ProductesState();
}

class _ProductesState extends State<Productes> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    }
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Home',
          style: TextStyle(
            color: Color(0xFF504949),
            fontSize: 16,
            letterSpacing: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // الجزء العلوي
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Buy Makeup Products',
                        style: TextStyle(
                          color: Color(0xFF121212),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'See More',
                        style: TextStyle(
                          color: Color(0xFFE49E96),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _customPromoImage(path: 'assets/images/Rectangle 26.png'),
                        _customPromoImage(path: 'assets/images/Rectangle 27.png'),
                        _customPromoImage(path: 'assets/images/Rectangle 28.png'),
                        _customPromoImage(path: 'assets/images/Frame 407.png'),
                        _customPromoImage(path: 'assets/images/Frame 408.png'),
                        _customPromoImage(path: 'assets/images/Frame 409.png'),
                        _customPromoImage(path: 'assets/images/Frame 410.png'),
                        _customPromoImage(path: 'assets/images/Frame 411.png'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFFF6F6F6),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Popular Products',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildProductCard(
                    imagePath: 'assets/images/Frame 396.png',
                    name: 'Rare Beauty Warm Wishes Bronzer',
                    price: '12.99',
                  ),
                  _buildProductCard(
                    imagePath: 'assets/images/Frame 396 (1).png',
                    name: 'Positive blush rare beauty',
                    price: '25.00',
                  ),
                  _buildProductCard(
                    imagePath: 'assets/images/Rectangle 8 (1).png',
                    name: 'Rare beauty makeup set',
                    price: '9.50',
                  ),
                  _buildProductCard(
                    imagePath: 'assets/images/Frame 396 (3).png',
                    name: 'Blush',
                    price: '15.75',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFE49E96),
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _customPromoImage({required String path}) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 150,
      height: 180,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(path, fit: BoxFit.cover),
      ),
    );
  }

  Widget _buildProductCard({
    required String imagePath,
    required String name,
    required String price,
  }) {
    return GestureDetector(
      onTap: () {
        
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ViewProduct(
              productName: name,
              price: price,
              imagePath: imagePath,
              category: "Makeup", 
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '\$$price',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
