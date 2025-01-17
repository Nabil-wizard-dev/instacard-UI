

import 'package:flutter/material.dart';
import 'package:instacart/thirdTemplate.dart';

class firstTemplate extends StatefulWidget {
  const firstTemplate({super.key});


  @override
  State<firstTemplate> createState() => _firstTemplateState();
}

class _firstTemplateState extends State<firstTemplate> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const Drawer(
        
      ),
      appBar: AppBar(
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Home',
          style: TextStyle(
              fontSize: 26.0, fontWeight: FontWeight.w400, color: Colors.white),
        ),
        backgroundColor: Colors.green[400],
        toolbarHeight: 80,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            tooltip: "search",
            iconSize: 30.0,
            color: const Color.fromARGB(255, 253, 253, 253),
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            height: 48,
            color: const Color.fromARGB(255, 250, 250, 249),
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'All categories',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
                Text(
                  'View more',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          categoryList(),
          Container(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: const Text(
              "Offers",
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            color: const Color.fromARGB(255, 255, 255, 255),
            height: 50,
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Fresh Produce',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
                Text(
                  'View more',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          productList(),
          Container(
            color: const Color.fromARGB(255, 255, 255, 255),
            height: 50,
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Snacks',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
                Text(
                  'View more',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          
          productList2(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
          iconSize: 30,
          selectedIconTheme: const IconThemeData(color: Colors.green),
          unselectedIconTheme: const IconThemeData(color: Colors.grey),
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'home',
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag), label: 'shop'),
            BottomNavigationBarItem(
                icon: Icon(Icons.factory_outlined), label: 'store'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile'),
          ]),
    );
  }

  Widget categoryList() {
    return SizedBox(
      height: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          CategoryCard('Fruits', Icons.local_florist),
          CategoryCard('Vegetables', Icons.eco),
          CategoryCard('Drink', Icons.local_drink),
          CategoryCard('Bakery', Icons.local_dining),
        ],
      ),
    );
  }

  Widget productList() {
    return SizedBox(
      height: 210,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          ProductCard(
              'Organic Hass Avocado', '\$23.65', 'assets/images/avocat.jpg'),
          ProductCard(
              'Organic of Banana', '\$15.00', 'assets/images/banana.png'),
          ProductCard(
              'Peeled Baby Carrots', '\$16.00', 'assets/images/carotte.png'),
          ProductCard('juiceful oranges', '\$6.00', 'assets/images/orange.jpg'),
        ],
      ),
    );
  }
  Widget productList2() {
    return SizedBox(
      height: 210,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          ProductCard(
              'Organic Hass Avocado', '\$23.65', 'assets/images/lays.png'),
          ProductCard(
              'Organic of Banana', '\$15.00', 'assets/images/lays2.png'),
          ProductCard(
              'lays Baby Carrots', '\$16.00', 'assets/images/lays.png'),
          ProductCard('juiceful oranges', '\$6.00', 'assets/images/lays2.png'),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const ProductCard(this.title, this.price, this.image, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GestureDetector(
        onTap: () {
          // Navigation avec passage de données
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => thirdtemplate(
                image: image,
                title: title,
                price: price,
              ),
            ),
          );
        },
        child: SizedBox(
        width: 130,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductImage(image),
            const SizedBox(height: 6),
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(price,
                style: const TextStyle(color: Colors.green, fontSize: 14)),
          ],
        ),
      ),
      // child: Container(
      //   width: 130,
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //       ProductImage(image),
      //       const SizedBox(height: 6),
      //       Text(title,
      //           style:
      //               const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      //       Text(price,
      //           style: const TextStyle(color: Colors.green, fontSize: 14)),
      //     ],
      //   ),
      // ),
    ));
  }
}

class ProductImage extends StatelessWidget {
  final String image;

  const ProductImage(this.image, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Card(
            elevation: 10,
            child: Container(
              width: 130,
              height: 130,
              // padding: const EdgeInsets.all(8),
              // margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 201, 200, 200)
                        .withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(1, 3),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Center(
                    child: Image.asset(image, fit: BoxFit.cover, height: 100),
                  ),
                  const Positioned(
                    top: 8,
                    right: 8,
                    child: Icon(Icons.favorite_border,
                        size: 18, color: Colors.grey),
                  ),
                ],
              ),
            )));
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const CategoryCard(this.title, this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/secondTemplate'),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              child: Container(
                width: 70,
                height: 70,
                alignment: Alignment.center,
                child: Icon(icon, size: 40, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
                fontSize: 13, color: Colors.black, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
