import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  String name;
  String title;
  double price;
  String image;
  int addTocart;

  final Function(int quantity)? onAddToCart;
  // String titledetail;
  // String imagedetail;
  DetailPage(
      {super.key,
      required this.name,
      required this.price,
      required this.title,
      required this.image,
      required this.onAddToCart,
      required this.addTocart});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int localQuantity = 1;

  List<Map<String, dynamic>> detailofcategory = [
    {
      'image_detail': 'https://cdn-icons-png.flaticon.com/128/8845/8845103.png',
      'title_detail': 'Vegon'
    },
    {
      'image_detail': 'https://cdn-icons-png.flaticon.com/128/3556/3556723.png',
      'title_detail': 'Natural'
    },
    {
      'image_detail': 'https://cdn-icons-png.flaticon.com/128/65/65596.png',
      'title_detail': 'C+ Natural',
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Padding(
        padding: const EdgeInsets.only(top: 60),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                child: Padding(
                  padding: const EdgeInsets.only(right: 20, left: 20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: Icon(Icons.arrow_back_ios)),
                          Icon(
                            Icons.grid_view,
                            size: 25,
                          )
                        ],
                      ),
                      Image.network(
                        widget.image,
                        height: 400,
                        width: 400,
                        fit: BoxFit.fill,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 35),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 5,
                          children: List.generate(
                            3,
                            (index) {
                              return Container(
                                height: 10,
                                width: 10,
                                decoration: BoxDecoration(
                                    color:
                                        index == 1 ? Colors.black : Colors.grey,
                                    shape: BoxShape.circle),
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 90,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: detailofcategory.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.only(right: 20, left: 13),
                              child: Container(
                                height: 80,
                                width: 90,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(27),
                                  color: Colors.white,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(17),
                                  child: Column(
                                    children: [
                                      Image.network(
                                        detailofcategory[index]['image_detail'],
                                        fit: BoxFit.cover,
                                        height: 40,
                                        width: 40,
                                      ),
                                      Text(
                                        detailofcategory[index]['title_detail'],
                                        style: TextStyle(
                                            fontSize: 10,
                                            color:
                                                Colors.black.withOpacity(0.5)),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
                child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40))),
              child: Padding(
                padding: const EdgeInsets.only(top: 40, left: 25, right: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.name,
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            Row(
                                children: List.generate(
                              4,
                              (index) => Icon(
                                Icons.star,
                                size: 17,
                              ),
                            )),
                            Icon(
                              Icons.star_half_outlined,
                              size: 17,
                            )
                          ],
                        ),
                      ],
                    ),
                    Text(widget.title,
                        style: TextStyle(
                            fontSize: 13,
                            color: Colors.black.withOpacity(0.5),
                            fontWeight: FontWeight.w500)),
                    SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${widget.price}",
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w800),
                        ),
                        Row(
                          spacing: 20,
                          children: [
                            Container(
                              height: 30,
                              width: 80,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border:
                                      Border.all(width: 1, color: Colors.grey)),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (localQuantity > 0) {
                                            localQuantity--;
                                          }
                                        });
                                      },
                                      child: Icon(
                                        Icons.remove,
                                        size: 17,
                                      )),
                                  Text('$localQuantity'),
                                  GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          localQuantity++;
                                        });
                                      },
                                      child: Icon(
                                        Icons.add,
                                        size: 17,
                                      ))
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                widget.onAddToCart!(localQuantity);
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
                              child: Container(
                                height: 50,
                                width: 70,
                                decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(20)),
                                child: Center(
                                    child: Text(
                                  'Cart',
                                  style: TextStyle(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w600),
                                )),
                              ),
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}
