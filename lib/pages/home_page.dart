import 'package:flutter/material.dart';
import 'package:skincare_project/data/data.dart';
import 'package:skincare_project/pages/cart_page.dart';
import 'package:skincare_project/pages/detail_page.dart';
import 'package:skincare_project/pages/search_page.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> cartItems = [];
  int _currentIndex = 0;
  void addToCart(Map<String, dynamic> product, int quantity) {
    int existingIndex =
        cartItems.indexWhere((item) => item['id'] == product['id']);

    setState(() {
      if (existingIndex != -1) {
        // Already exists → increase qty
        cartItems[existingIndex]['cart_qty']++;
      } else {
        // New item
        cartItems.add({
          ...product,
          'cart_qty': quantity,
        });
      }
    });
  }

  List categories = ['Face', 'Body', 'Hair', 'Gifts'];
  List popularProducts = skincareProducts.length >= 11
      ? skincareProducts.sublist(5, 11)
      : skincareProducts.sublist(5);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        appBar: AppBar(
          leadingWidth: 80,
          leading: Row(
            children: [
              Container(
                margin: EdgeInsets.only(left: 30),
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ9ZmA6h9g_CfqpM9p1nktGoDkgcjSYaR2xGA&s'),
                    ),
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(5)),
              ),
            ],
          ),
          backgroundColor: Colors.grey.shade200,
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchPage(),
                      ));
                },
                icon: Icon(
                  Icons.search,
                  size: 30,
                )),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CartPage(
                                showcartItems: cartItems,
                              ),
                            ));
                      },
                      icon: Icon(
                        Icons.shopping_cart_outlined,
                        size: 30,
                      )),

                  //   Positioned(
                  //   top: 6,
                  //   right: 10,
                  //   child: cartItems.isNotEmpty ? Container(
                  //     height: 13,
                  //     width: 13,
                  //     decoration: BoxDecoration(
                  //       color: Colors.black,
                  //         borderRadius: BorderRadius.circular(5)),
                  //     child: Center(
                  //         child: Text(
                  //      cartItems.length.toString(),
                  //      style: TextStyle(color: Colors.white, fontSize: 10,fontWeight: FontWeight.w600),
                  //     )
                  //     ),
                  //   ) : SizedBox.shrink(),
                  // )
                ],
              ),
            )
          ],
        ),
        backgroundColor: Colors.grey.shade200,
        body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                          spacing: 30,
                          children: List.generate(categories.length, (index) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 20),
                              child: Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _currentIndex = index;
                                      });
                                    },
                                    child: Text(
                                      categories[index],
                                      style: TextStyle(
                                        fontSize: 17,
                                        color: _currentIndex == index
                                            ? Colors.black
                                            : Colors.black.withOpacity(0.5),
                                        fontWeight: _currentIndex == index
                                            ? FontWeight.w800
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                  if (_currentIndex == index)
                                    Container(
                                      margin: const EdgeInsets.only(top: 1),
                                      height: 1,
                                      width: 45,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.7),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    )
                                ],
                              ),
                            );
                          })),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      height: 336,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: skincareProducts.length,
                        itemBuilder: (context, index) {
                          final product = skincareProducts[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetailPage(
                                        addTocart: skincareProducts[index]
                                            ['cart_qty'],
                                        onAddToCart: (int qty) {
                                          addToCart(
                                              skincareProducts[index], qty);
                                        },
                                        // imagedetail: detailofcategory[index]['image_detail'],
                                        // titledetail: detailofcategory[index]['title_detail'],
                                        image: skincareProducts[index]
                                            ['image_show'],
                                        name: skincareProducts[index]['name'],
                                        title: skincareProducts[index]['title'],
                                        price: skincareProducts[index]['price'],
                                      ),
                                    ));
                              },
                              child: Container(
                                width: 200,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(15),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Image.network(
                                        product['image_show'],
                                        height: 230,
                                        fit: BoxFit.fitHeight,
                                      ),
                                      Text(
                                        product['name'],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 17,
                                        ),
                                      ),
                                      Text(
                                        product['title'],
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "\$${product['price']}",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 17,
                                            ),
                                          ),
                                          Container(
                                              height: 35,
                                              width: 35,
                                              decoration: BoxDecoration(
                                                  color: Colors.black,
                                                  shape: BoxShape.circle),
                                              child: IconButton(
                                                  padding: EdgeInsets.zero,
                                                  onPressed: () {
                                                    setState(() {
                                                      addToCart(
                                                          skincareProducts[
                                                              index],
                                                          1);
                                                    });
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                          content: Text(
                                                              'Added to cart 🛒'),
                                                          duration: Duration(
                                                              seconds: 2),
                                                          behavior:
                                                              SnackBarBehavior
                                                                  .floating,
                                                          backgroundColor:
                                                              Colors.black),
                                                    );
                                                  },
                                                  icon: Icon(
                                                    Icons
                                                        .shopping_cart_outlined,
                                                    color: Colors.white
                                                        .withOpacity(0.8),
                                                    size: 19,
                                                  )))
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Popular",
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                    ),
                    ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: skincareProducts.sublist(5).length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Stack(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailPage(
                                          addTocart: skincareProducts[index]
                                              ['cart_qty'],
                                          onAddToCart: (int qty) {
                                            addToCart(
                                                skincareProducts[index]
                                                    ['cart_qty'],
                                                qty);
                                          },
                                          // imagedetail: detailofcategory[index]['image_detail'],
                                          // titledetail: detailofcategory[index]['title_detail'],
                                          image: skincareProducts[index]
                                              ['image_show'],
                                          name: skincareProducts[index]['name'],
                                          title: skincareProducts[index]
                                              ['title'],
                                          price: skincareProducts[index]
                                              ['price'],
                                        ),
                                      ));
                                },
                                child: Container(
                                  height: 90,
                                  child: Row(
                                    spacing: 20,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(5),
                                        height: 70,
                                        width: 70,
                                        decoration: BoxDecoration(
                                            color:
                                                Colors.white.withOpacity(0.5),
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                        child: Image.network(
                                          skincareProducts[index]['image_show'],
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 25),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              skincareProducts[index]['name'],
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w700),
                                            ),
                                            Text(
                                              skincareProducts[index]['title'],
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                  top: 32,
                                  right: 0,
                                  child: Text(
                                    "\$${skincareProducts[index]['price']}",
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600),
                                  ))
                            ],
                          ),
                        );
                      },
                    )
                  ])),
        ));
  }
}
