import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBEDED),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBEDED),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Edit Profile",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'), 
                ),
                IconButton(
                  onPressed: () {
                  },
                  icon: const Icon(Icons.upload, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text("Upload photo"),
            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Name", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const TextField(
              decoration: InputDecoration(
                hintText: "sara",
                border: UnderlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Email", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const TextField(
              decoration: InputDecoration(
                hintText: "sara@gmail.com",
                border: UnderlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Phone number", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const TextField(
              decoration: InputDecoration(
                hintText: "+20 1555555555",
                border: UnderlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Password", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const TextField(
              decoration: InputDecoration(
                hintText: "********",
                border: UnderlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC97B7B),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Save Changes",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3, 
        selectedItemColor: const Color(0xFFE49E96),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, '/Productes');
          } else if (index == 1) {
            Navigator.pushNamed(context, '/Cart');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/Wishlist');
          } else if (index == 3) {
            
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '',
          ),
        ],
      ),
    );
  }
}
