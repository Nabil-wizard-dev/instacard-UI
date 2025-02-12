// ignore_for_file: file_names, camel_case_types

import 'package:flutter/material.dart';
import 'package:instacart/thirdTemplate.dart';

class secondTemplate extends StatefulWidget {
  const secondTemplate({super.key});

  @override
  State<secondTemplate> createState() => _secondTemplateState();
}

class _secondTemplateState extends State<secondTemplate> {
  // Index de la catégorie sélectionnée
  int selectedIndex = 0;

  // Liste des catégories
  final List<String> categories = ['Fruits', 'Vegetables', 'Bakery', 'Drinks'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Categories"),
        toolbarHeight: 80,
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search),
              tooltip: "search",
              iconSize: 30.0,
              color: Colors.black),
        ],
      ),
      body: Column(
        children: [
          // Première ligne : catégories
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(categories.length, (index) {
                bool isSelected = selectedIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      categories[index],
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),

          // Deuxième ligne : titre "Popular Items"
          Container(
            height: 50,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Popular Items',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
                Icon(
                  Icons.tune_outlined,
                  color: Colors.grey,
                  size: 26,
                ),
              ],
            ),
          ),

          // Troisième partie : liste des produits
          Expanded(
            child: productList(), // Pas besoin d'un autre `Expanded` ici
          ),
        ],
      ),
    );
  }
  //autre widgets

  Widget productList() {
    return GridView.count(
      // physics: const NeverScrollableScrollPhysics(),
      scrollDirection: Axis.vertical,
      padding: const EdgeInsets.only(bottom: 50),
      crossAxisCount: 2,
      // crossAxisSpacing: 10, // Espacement horizontal entre les colonnes
      mainAxisSpacing: 50,
      children: const [
        ProductCard(
            'Organic Hass Avocado', '\$23.65', 'assets/images/avocat.jpg'),
        ProductCard('Organic of Banana', '\$15.00', 'assets/images/banana.png'),
        ProductCard(
            'Peeled Baby Carrots', '\$16.00', 'assets/images/carotte.png'),
        ProductCard(
            'Peeled Baby Carrots', '\$16.00', 'assets/images/orange.jpg'),
        ProductCard(
            'Peeled Baby Carrots', '\$16.00', 'assets/images/strawberry.jpeg'),
      ],
    );
  }
}

//autre classesa
class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const ProductCard(this.title, this.price, this.image, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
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
        child: Align(
          alignment: Alignment.center,
          child: SizedBox(
            height: 300,
            child: Wrap(
              alignment: WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 0,
              children: [
                ProductImage(image),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  price,
                  style: const TextStyle(color: Colors.green, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class ProductImage extends StatelessWidget {
  final String image;

  const ProductImage(this.image, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0),
        child: Card(
            elevation: 10,
            child: SizedBox(
              width: 160,
              height: 170,
              child: Container(
                // padding: const EdgeInsets.all(8),
                // margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  // boxShadow: [
                  //   BoxShadow(
                  //     color: const Color.fromARGB(255, 201, 200, 200)
                  //         .withOpacity(0.1),
                  //     spreadRadius: 2,
                  //     blurRadius: 10,
                  //     offset: const Offset(1, 3),
                  //   ),
                  // ],
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Image.asset(image, fit: BoxFit.cover, height: 150),
                    ),
                    const Positioned(
                      top: 8,
                      right: 8,
                      child: Icon(Icons.favorite_border,
                          size: 18, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            )));
  }
}
