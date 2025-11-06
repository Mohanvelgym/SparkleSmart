import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparkle_smart/common/Toast/common_toast.dart';
import 'package:sparkle_smart/utils/theme.dart';
import '../../widgets/location_sheet.dart';

@RoutePage()
class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _currentImageIndex = 0;
  int _quantity = 1;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverAppBar(
                      pinned: true,
                      backgroundColor: Colors.white,
                      scrolledUnderElevation: 0,
                      leading: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => context.pop(),
                      ),
                      actions: [
                        IconButton(
                          icon: const Icon(Icons.favorite_border,
                              color: Colors.black),
                          onPressed: () {},
                        ),
                      ],
                      title: Text(p['name'], style: AppTheme.headingStyle),
                    ),

                    // Image Carousel
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 280,
                            child: PageView.builder(
                              itemCount: p['images'].length,
                              onPageChanged: (index) {
                                setState(() {
                                  _currentImageIndex = index;
                                });
                              },
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: SvgPicture.asset(
                                      p['images'][index],
                                      fit: BoxFit.cover,
                                      width: MediaQuery.of(context).size.width *
                                          0.8,
                                      height: 280,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Container(
                                          color: Colors.grey.shade200,
                                          alignment: Alignment.center,
                                          child: const Icon(Icons.broken_image,
                                              size: 50, color: Colors.grey),
                                        );
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              p['images'].length,
                              (index) => Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _currentImageIndex == index
                                      ? Colors.blue
                                      : Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),

                    // Product Details
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Row(
                            //   children: [
                            //     if (p['is_best_seller'] == true)
                            //       const Chip(
                            //           label: Text("Best Seller"),
                            //           backgroundColor: Colors.greenAccent),
                            //     const SizedBox(width: 8),
                            //     if (p['is_limited_stock'] == true)
                            //       const Chip(
                            //           label: Text("Limited Stock"),
                            //           backgroundColor: Colors.redAccent),
                            //   ],
                            // ),
                            Row(
                              children: [
                                Text("₹${p['discount_price']}",
                                    style: AppTheme.headingStyle.copyWith(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green)),
                                const SizedBox(width: 10),
                                Text("₹${p['price']}",
                                    style: AppTheme.bodyTitle.copyWith(
                                        decoration: TextDecoration.lineThrough,
                                        color: Colors.grey)),
                                const SizedBox(width: 10),
                                Chip(
                                  label: Text("${p['discount_percent']}% OFF"),
                                  backgroundColor: Colors.orange.shade100,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(p['short_description'],
                                style: AppTheme.bodycontentStyle),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.all(16),
                              margin: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.business,
                                          size: 18, color: Colors.black54),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text("Brand ",
                                            style: AppTheme.bodyTitle),
                                      ),
                                      Expanded(
                                        child: Text(":",
                                            style: AppTheme.bodyTitle),
                                      ),
                                      Expanded(
                                        child: Text(p['brand'],
                                            style: AppTheme.bodycontentStyle),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      const Icon(Icons.category,
                                          size: 18, color: Colors.black54),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text("Category ",
                                            style: AppTheme.bodyTitle),
                                      ),
                                      Expanded(
                                        child: Text(":",
                                            style: AppTheme.bodyTitle),
                                      ),
                                      Expanded(
                                        child: Text(p['category'],
                                            style: AppTheme.bodycontentStyle),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Text("Tags:", style: AppTheme.bodyTitle),
                                  const SizedBox(height: 6),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 6,
                                    children: List.generate(
                                      p['tags']?.length ?? 0,
                                      (index) => Chip(
                                        label: Text(p['tags'][index],
                                            style: AppTheme.bodycontentStyle
                                                .copyWith(
                                              fontSize: 13,
                                            )),
                                        backgroundColor: Colors.blue.shade50,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          side: BorderSide(
                                              color: Colors.blue.shade100),
                                        ),
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),

                            // const SizedBox(height: 20),
                            Text(
                              "Specifications",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                            ),
                            const SizedBox(height: 10),
                            GridView.count(
                              shrinkWrap: true,
                              crossAxisCount: 2,
                              childAspectRatio:
                                  2.7, // Controls height-to-width ratio
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                              physics: const NeverScrollableScrollPhysics(),
                              children: p['specifications']
                                  .entries
                                  .map<Widget>(
                                    (e) => _infoTile(e.key, e.value.toString()),
                                  )
                                  .toList(),
                            ),

                            const SizedBox(height: 20),
                            if (p['offers'] != null &&
                                p['offers'].isNotEmpty) ...[
                              Text(
                                "Offers",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              const SizedBox(height: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: List.generate(
                                  p['offers'].length,
                                  (index) {
                                    final offer = p['offers'][index];
                                    return Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.orange.shade50,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                            color: Colors.orange.shade100),
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Icon(Icons.local_offer,
                                              color: Colors.orange, size: 20),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              offer,
                                              style: const TextStyle(
                                                  fontSize: 13.5),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],

                            Text(
                              "Product Details",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Text(
                                p['long_description'],
                                style: const TextStyle(
                                  fontSize: 11,
                                  height: 1.6,
                                  color: Colors.black87,
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),
                            // Delivery Section
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.blue.shade100),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Delivery",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  _deliveryInfoRow('🚚 ', "Delivery Time",
                                      p['shipping']['delivery_time']),
                                  _deliveryInfoRow('💰 ', "Shipping Charge",
                                      "₹${p['shipping']['shipping_charge']}"),
                                  _deliveryInfoRow('🎉 ', "Free Shipping",
                                      "Over ₹${p['shipping']['free_shipping_threshold']}"),
                                  _deliveryInfoRow('↩️ ', "Return Policy",
                                      p['shipping']['return_policy']),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            // Ratings Section
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border:
                                    Border.all(color: Colors.orange.shade100),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(Icons.star,
                                      color: Colors.amber.shade700, size: 24),
                                  const SizedBox(width: 8),
                                  Text(
                                    "${p['ratings']['average_rating']} / 5",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    "(${p['ratings']['total_reviews']} reviews)",
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 12),
                            ...p['reviews'].map<Widget>((review) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Avatar (initials placeholder)
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundColor:
                                          Colors.blueAccent.shade100,
                                      child: Text(
                                        review['user_name'][0],
                                        style: AppTheme.headingStyle,
                                      ),
                                    ),
                                    const SizedBox(width: 12),

                                    // Name, comment, date, and rating
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Username and rating
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                review['user_name'],
                                                style: AppTheme.bodyTitle,
                                              ),
                                              Row(
                                                children:
                                                    List.generate(5, (index) {
                                                  double rating =
                                                      review['rating']
                                                          .toDouble();
                                                  if (index < rating.floor()) {
                                                    return const Icon(
                                                        Icons.star,
                                                        size: 14,
                                                        color: Colors.amber);
                                                  } else if (index < rating &&
                                                      rating - index >= 0.5) {
                                                    return const Icon(
                                                        Icons.star_half,
                                                        size: 14,
                                                        color: Colors.amber);
                                                  } else {
                                                    return Icon(Icons.star,
                                                        size: 14,
                                                        color: Colors
                                                            .grey.shade300);
                                                  }
                                                }),
                                              )
                                            ],
                                          ),

                                          const SizedBox(height: 4),
                                          // Comment
                                          Text(
                                            review['comment'],
                                            style: AppTheme.bodycontentStyle
                                                .copyWith(
                                                    color: Colors.black54),
                                          ),

                                          const SizedBox(height: 4),
                                          // Date
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              Text(
                                                review['date'],
                                                style: AppTheme.bodycontentStyle
                                                    .copyWith(
                                                        color: Colors.grey,
                                                        fontSize: 10),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              );
                            }),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),

              // Quantity and Buy/Add to Cart
              Container(
                decoration:
                    BoxDecoration(border: Border(top: BorderSide(width: 0.2))),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text("Quantity", style: AppTheme.bodycontentStyle),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () {
                              setState(() {
                                if (_quantity > 1) _quantity--;
                              });
                            },
                          ),
                          Text('$_quantity', style: AppTheme.bodycontentStyle),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () {
                              setState(() {
                                _quantity++;
                              });
                            },
                          ),
                          Expanded(child: const SizedBox()),
                          Text(
                            'Total: ₹${_quantity * int.parse(widget.product['discount_price'].toString())}',
                            style: AppTheme.bodyTitle,
                          ),
                        ],
                      ),
                      // const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ToastHelper.showToast(
                                    context: context,
                                    message: 'Item added to cart');
                                    context.pop();
                                // ScaffoldMessenger.of(context).showSnackBar(
                                //   const SnackBar(
                                //       content: Text("Item added to cart")),
                                // );
                              },
                              icon: const Icon(Icons.add_shopping_cart),
                              label: const Text("Add to Cart"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                                foregroundColor: Colors.white,
                                minimumSize: const Size.fromHeight(50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                LocationSheet.show(
                                    context, "UserAddressPlaceholder");
                              },
                              icon: const Icon(Icons.shopping_cart_outlined,
                                  color: Colors.white),
                              label: Text("Buy Now",
                                  style: AppTheme.buttonTextStyle),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueAccent,
                                minimumSize: const Size.fromHeight(50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _deliveryInfoRow(String icn, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icn, style: const TextStyle(fontWeight: FontWeight.w500)),
          Expanded(
            flex: 4,
            child: Text(label,
                style: const TextStyle(fontWeight: FontWeight.w500)),
          ),
          Expanded(
            flex: 6,
            child: Text(value, style: const TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}
