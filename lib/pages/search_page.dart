import 'package:flutter/material.dart';
import 'package:skincare_project/data/data.dart';
import 'package:skincare_project/pages/detail_page.dart';

class SearchPage extends StatefulWidget {
  SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<Map<String, dynamic>> cartItems = [];

  void addToCart(Map<String, dynamic> product) {
    int existingIndex = cartItems.indexWhere((item) => item['id'] == product['id']);
    setState(() {
      if (existingIndex != -1) {
        cartItems[existingIndex]['cart_qty']++;
      } else {
        cartItems.add({...product, 'cart_qty': 1});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Light grey background like image
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          )),
        centerTitle: true,
        title: const Text(
          'Search Product',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircleAvatar(
              backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ9ZmA6h9g_CfqpM9p1nktGoDkgcjSYaR2xGA&s'),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              // Search Bar Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                          color: Colors.white, borderRadius: BorderRadius.circular(15)),
                      child: const TextField(
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 15),
                            prefixIcon: Icon(Icons.search, color: Colors.grey),
                            hintText: 'Cleansers',
                            hintStyle: TextStyle(color: Colors.black, fontWeight: FontWeight.w700,fontSize: 15),
                            border: InputBorder.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                        color: Colors.white, borderRadius: BorderRadius.circular(15)),
                    child: const Icon(Icons.tune_rounded, color: Colors.black),
                  )
                ],
              ),
              const SizedBox(height: 30),
              
              Stack(
                children: [
                  SizedBox(
                    height: 2000,
                    child: GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      padding: const EdgeInsets.only( bottom: 20),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.6,
                        mainAxisSpacing: 0, // Handled by Padding logic for staggered look
                        crossAxisSpacing: 20,
                      ),
                      itemCount: skincareProducts.length,
                      itemBuilder: (context, index) {
                        // This Transform creates the "Staggered" offset look
                        // Even indexes (left column) are pushed down slightly
                        return Transform.translate(
                          offset: Offset(0, index.isEven ? 90 : 0),
                          child: _buildProductCard(index),
                        );
                      },
                    ),
                  ),
                  Text(
                "Found\n${skincareProducts.length} Results",
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.2),
              ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(int index) {
    final product = skincareProducts[index];
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(
          addTocart: product['cart_qty'] ?? 1,
          onAddToCart: (qty) => addToCart(product),
          image: product['image_show'],
          name: product['name'],
          title: product['title'],
          price: product['price'],
        )));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Center(
                      child: Image.network(
                        product['image_show'],
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Text(
                    product['title'],
                    style: TextStyle(fontSize: 11, color: Colors.black.withOpacity(0.4)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$${product['price']}",
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                ],
              ),
            ),
            // The black circle icon button from the image
            Positioned(
              bottom: 0,
              right: 3,
              child: Container(
                height: 25,
                width: 25,
                decoration: const BoxDecoration(
                  color: Color(0xFF1A1A1A),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.favorite, color: Colors.white, size: 15),
              ),
            )
          ],
        ),
      ),
    );
  }
}