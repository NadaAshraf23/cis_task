import 'package:cis_task/details%20screen/color_dots.dart';
import 'package:cis_task/details%20screen/custom_option.dart';
import 'package:cis_task/details%20screen/custom_product_container.dart';
import 'package:flutter/material.dart';

import 'bottom_bar.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.only(left: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 480,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Padding(
                      padding:  EdgeInsets.only(top: 16, right: 20),
                      child: Column(
                        children: [
                          CustomProductContainer(

                            isSelected: false,
                            widget: IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon:  Icon(Icons.arrow_back),
                            ),
                          ),
                           SizedBox(height: 30),
                          CustomProductContainer(
                            isSelected: true,
                            widget: Image.asset('assets/head_phone1.png'),
                          ),
                           SizedBox(height: 16),
                          CustomProductContainer(
                            isSelected: false,
                            widget: Image.asset('assets/head_phone1.png'),
                          ),
                           SizedBox(height: 16),
                          CustomProductContainer(
                            isSelected: false,
                            widget: Image.asset('assets/head_phone1.png'),
                          ),
                        ],
                      ),
                    ),

                     SizedBox(width: 16),


                    Expanded(
                      child: Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.pink.shade50,
                              borderRadius:  BorderRadius.only(
                                bottomLeft: Radius.circular(40),
                              ),
                            ),
                            child: Padding(
                              padding:  EdgeInsets.all(50.0),
                              child: Image.asset(
                                'assets/head_phone1.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 35,
                            right: 16,
                            child: Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey,
                                    blurRadius: 4,

                                  ),
                                ],
                              ),
                              child: IconButton(
                                onPressed: () {},
                                icon:  Icon(
                                  Icons.favorite_border,
                                  color: Colors.black,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

               SizedBox(height: 24),

              /// ==================== details ====================
              Padding(
                padding:  EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 15,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         Text(
                          'Sony WH-1000XM4',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: Colors.grey.shade200,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              SizedBox(width: 4),
                              Text(
                                '4.9',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                     SizedBox(height: 16),

                    Text(
                      'Wireless Over-ear Industry Leading Noise Canceling Headphones with Microphone',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 20,
                        fontWeight: .bold,
                      ),
                    ),
                    SizedBox(height: 30),
                    CustomOption(
                      icon: Icons.assignment,
                      title: 'Product Specifications',
                      rightWidget: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 20,),
                    Divider(height: 2),SizedBox(height: 20,),
                    CustomOption(
                      icon: Icons.color_lens_outlined,
                      title: 'Colors',
                      rightWidget: Row(
                        children: [
                          ColorDots(
                            color: Colors.grey.shade600,
                            isSelected: true,
                          ),
                          ColorDots(
                            color: Colors.grey.shade300,
                            isSelected: false,
                          ),
                          ColorDots(
                            color: Colors.white,
                            isSelected: false,
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomBarWidget(
        price: r'$349',
        cents: '.99',
        onAddToCart: () {},
      ),
    );
  }
}
