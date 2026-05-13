import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  List<Map<String, dynamic>> showcartItems = [];

  // String name;
  // String title;
  // double price;

  CartPage({super.key, required this.showcartItems,});
  
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  double discount = 0;
  TextEditingController proControler = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double subtotal = widget.showcartItems.fold(
      0,
      (sum, item) => sum + (item['price'] * item['cart_qty']),
    );
    // Calculate total quantity of all items combined
int totalItems = widget.showcartItems.fold(
  0, 
  (sum, item) => sum + (item['cart_qty'] as int)
);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade200,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Stack(
              children: [
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: IconButton(
                      onPressed: () {}, icon: Icon(Icons.shopping_bag)),
                ),
                widget.showcartItems.isNotEmpty ?
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    height: 17,
                    width: 17,
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(5)),
                    child: Center(
                        child: Text(
                      widget.showcartItems.length.toString(),
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    )),
                  ),
                ) : SizedBox.shrink()
              ],
            ),
          )
        ],
        title: Text('Shopping Bag'),
      ),
      backgroundColor: Colors.grey.shade200,
      body: widget.showcartItems.isNotEmpty 
      ? ListView.builder(
        itemCount: widget.showcartItems.length,
        itemBuilder: (context, index) {
          final items = widget.showcartItems[index]['cart_qty'];
          return Padding(
            padding: const EdgeInsets.only(left: 20,top: 10),
            child: Container(
              height: 100,
              width: 300,
              child: Row(
                children: [
                  Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                    ),
                    child: Image.network(
                      widget.showcartItems[index]['image_show'],
                      fit: BoxFit.cover,
                    ),
                  ),
                  Stack(
                    children: [
                      Container(
                        height: 90,
                        width: 292,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              left: 20, top: 10, right: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.showcartItems[index]['name'],
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 17),
                              ),
                              Text(
                                widget.showcartItems[index]['title'],
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black.withOpacity(0.5)),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "\$${widget.showcartItems[index]['price']}",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 17),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    spacing: 10,
                                    children: [
                                      Container(
                                        height: 25,
                                        width: 25,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              width: 1,
                                            )),
                                        child: IconButton(
                                            padding: EdgeInsets.zero,
                                            onPressed: () {
                                              setState(() {
                                                if (widget.showcartItems[index]
                                                        ['cart_qty'] >
                                                    1) {
                                                  widget.showcartItems[index]
                                                      ['cart_qty']--;
                                                } else {
                                                  widget.showcartItems
                                                      .removeAt(index);
                                                }
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                      content: Text(
                                                          'Remove cart 🛒'),
                                                      duration:
                                                          Duration(seconds: 2),
                                                      behavior: SnackBarBehavior
                                                          .floating,
                                                      backgroundColor:
                                                          Colors.black),
                                                );
                                              });
                                            },
                                            icon: Icon(
                                              Icons.remove,
                                              size: 17,
                                            )),
                                      ),
                                      Text(
                                        "0${items.toString()}",
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700),
                                      ),
                                      Container(
                                        height: 25,
                                        width: 25,
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              width: 1,
                                            )),
                                        child: IconButton(
                                            padding: EdgeInsets.zero,
                                            onPressed: () {
                                              setState(() {
                                                if (widget.showcartItems[index]
                                                        ['cart_qty'] >=
                                                    1) {
                                                  widget.showcartItems[index]
                                                      ['cart_qty']++;
                                                }
                                              });
                                            },
                                            icon: Icon(
                                              Icons.add,color: Colors.white,
                                              size: 17,
                                            )),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: -5,
                        right: 8,
                        child: IconButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    icon: Icon(
                                      Icons.delete_rounded,
                                      color: Colors.red,
                                      size: 30,
                                    ),
                                    title: Text('Comfirm Deletion?',style: TextStyle(fontWeight: FontWeight.w500),),
                                    content: Text(
                                        'Are you sure you want to delete carts?'),
                                    actions: [
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Container(
                                          height: 40,
                                          width: 120,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(20),
                                            border: Border.all(width: 1,color: Colors.red)
                                          ),
                                          child: Center(
                                            child: Text("Cancel"),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                     
                                         GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              widget.showcartItems
                                                  .removeAt(index);
                                                  Navigator.pop(context,widget.showcartItems);
                                            });
                                          },
                                          child: Container(
                                            height: 40,
                                            width: 120,
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              borderRadius: BorderRadius.circular(20)
                                            ),
                                            
                                            child: Center(
                                              child: Text("Ok"),
                                            ),
                                          ),
                                        ),
                      
                                    ],
                                  );
                                },
                              );
                            },
                            icon: Icon(
                              Icons.close,
                              size: 15,
                            )),
                      )
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ): Padding(
        padding: const EdgeInsets.only(left: 60,bottom: 90),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 18),
              child: Image.network('https://cdn-icons-png.flaticon.com/128/2331/2331970.png'),
            ),
            SizedBox(height: 10,),
            Text('Hungry?',style: TextStyle(fontSize: 23,fontWeight: FontWeight.w800),),
            Text("You haven't added anything to your cart!")
          ],
        ),
      ),

      
        bottomSheet: widget.showcartItems.isNotEmpty ? Container(
        height: 350,
        color: Colors.grey.shade200,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(left: 20,right: 20),
          child: Column(
            children: [
              Stack(
                children: [
                   Container(
                          height: 60,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                         
                            borderRadius: BorderRadius.circular(15)),
                            child: TextField(
                              controller: proControler,
                              onChanged: (value) {
                                if(value == '2026' ){
                                }
                              },
                                   decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 17
                    ),
                    hintText: 'Promo Code',
                    hintStyle: TextStyle(fontSize: 17,fontWeight: FontWeight.w500,
                      color: Colors.grey.withOpacity(0.7,)
                    ),
                    border: InputBorder.none
                                   ),
                            ),
                            
                   ),
                   Positioned(
                    top: 10,
                    right: 20,
                     child: Container(
                      height: 41,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15)
                      ),
                      child: Center(child: Text("Apply",style: TextStyle(color: Colors.white.withOpacity(0.8),fontWeight: FontWeight.w700),)),
                     ),
                   )
                 ],
              ),
              SizedBox(height: 20,),
               _buildtexttotal('Subtotal', subtotal.toStringAsFixed(2),'USD',''),
               _buildtexttotal('Shipping', '${4.99}', 'USD',''),
               _buildBagtotal('Bag Total', (subtotal + 4.99).toStringAsFixed(2),'USD','(${(totalItems)} items)'),
               SizedBox(height: 40,),
               Container(
                height: 60,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.black,
                ),
                child: Center(child: Text('Proceed To Checkuot',style: TextStyle(color: Colors.white.withOpacity(0.7),fontSize: 17,fontWeight: FontWeight.w600),)),
               )

             
              
            ],
          ),
        ),
             ): SizedBox.shrink()
    );
    
  }
  Widget _buildBagtotal(
    [String? title,String? price,String? currency, String? items]){
    return Padding(
      padding: const EdgeInsets.all(3),
      child: Column(
        children: [
          Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title!,style: TextStyle(fontWeight: FontWeight.w700),),
                    Row(
                      children: [
                        Text(items.toString()),
                        SizedBox(width: 10,),
                        Text('\$$price',style: TextStyle(fontWeight: FontWeight.w800,fontSize: 17),),
                        SizedBox(width: 5,),
                        Text(currency!,style: TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: Colors.grey),)
                      ],
                    ),
                    
                  ],
                )
        ]
      )
    );
  }
  
  Widget _buildtexttotal([String? title,String? price,String? currency, String? items]){
    return Padding(
      padding: const EdgeInsets.all(3),
      child: Column(
        children: [
          Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title!,style: TextStyle(fontWeight: FontWeight.w700),),
                    Row(
                      children: [
                        Text(items.toString()),
                        SizedBox(width: 10,),
                        Text('\$$price',style: TextStyle(fontWeight: FontWeight.w800,fontSize: 17),),
                        SizedBox(width: 5,),
                        Text(currency!,style: TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: Colors.grey),)
                      ],
                    ),
                    
                  ],
                ),
                SizedBox(height: 5,),
                Divider(
                  thickness: 1.5,
                  
                  color: Colors.white,
                )
        ],
      ),
    );
  }
}
