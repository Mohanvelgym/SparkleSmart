import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:sparkle_smart/utils/theme.dart';

class ChitScreen extends ConsumerStatefulWidget {
  const ChitScreen({super.key});

  @override
  ConsumerState<ChitScreen> createState() => _ChitScreenState();
}

class _ChitScreenState extends ConsumerState<ChitScreen> {
  final List<Map<String, String>> chits = const [
    {
      'amount': '₹5,000',
      'duration': '9 Months',
      'monthly': '₹500',
      'cashback': '₹500',
      'totalPayable': '₹5,000',
      'redemptionValue': '₹5,500',
      'benefit': 'Sparklers Starter Pack',
      'scheme': 'Easy Monthly Advance',
      'discount': '25%',
      'delivery': 'Free Transport Delivery',
      'bonus': '1 Month Bonus',
      'note': 'Pay before 30th of every month',
    },
    {
      'amount': '₹8,000',
      'duration': '9 Months',
      'monthly': '₹800',
      'cashback': '₹800',
      'totalPayable': '₹8,000',
      'redemptionValue': '₹8,800',
      'benefit': 'Cracker Benefit Box',
      'scheme': 'Easy Monthly Advance',
      'discount': '25%',
      'delivery': 'Free Transport Delivery',
      'bonus': '1 Month Bonus',
      'note': 'Pay before 30th of every month',
    },
    {
      'amount': '₹10,000',
      'duration': '9 Months',
      'monthly': '₹1,000',
      'cashback': '₹1,000',
      'totalPayable': '₹10,000',
      'redemptionValue': '₹11,000',
      'benefit': 'Festival Combo Kit',
      'scheme': 'Easy Monthly Advance',
      'discount': '25%',
      'delivery': 'Free Transport Delivery',
      'bonus': '1 Month Bonus',
      'note': 'Pay before 30th of every month',
    },
    {
      'amount': '₹12,000',
      'duration': '9 Months',
      'monthly': '₹1,200',
      'cashback': '₹1,200',
      'totalPayable': '₹12,000',
      'redemptionValue': '₹13,200',
      'benefit': 'Deluxe Diwali Pack',
      'scheme': 'Easy Monthly Advance',
      'discount': '25%',
      'delivery': 'Free Transport Delivery',
      'bonus': '1 Month Bonus',
      'note': 'Pay before 30th of every month',
    },
    {
      'amount': '₹15,000',
      'duration': '9 Months',
      'monthly': '₹1,500',
      'cashback': '₹1,500',
      'totalPayable': '₹15,000',
      'redemptionValue': '₹16,500',
      'benefit': 'Premium Celebration Box',
      'scheme': 'Easy Monthly Advance',
      'discount': '25%',
      'delivery': 'Free Transport Delivery',
      'bonus': '1 Month Bonus',
      'note': 'Pay before 30th of every month',
    },
  ];

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 6),
        // Text(
        //   '$label: ',
        //   style: const TextStyle(fontWeight: FontWeight.bold),
        // ),
        Flexible(
            child: Text(
          value,
          style: AppTheme.bodycontentStyle.copyWith(color: Colors.black54),
        )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        centerTitle: false,
        title: Text('Chit Scheme', style: AppTheme.headingStyle),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: chits.length,
          itemBuilder: (context, index) {
            final chit = chits[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chit['benefit'] ?? '',
                    style: AppTheme.bodyTitle.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                  const SizedBox(height: 10),
                  _infoRow(Icons.calendar_today, 'Duration', chit['duration']!),
                  const SizedBox(height: 6),
                  _infoRow(Icons.payment, 'Monthly', chit['monthly']!),
                  const SizedBox(height: 6),
                  _infoRow(Icons.money_off, 'Cashback', chit['cashback']!),
                  const SizedBox(height: 6),
                  _infoRow(Icons.receipt_long, 'Total Payable',
                      chit['totalPayable']!),
                  const SizedBox(height: 6),
                  _infoRow(Icons.card_giftcard, 'Redemption',
                      chit['redemptionValue']!),
                  const SizedBox(height: 6),
                  _infoRow(Icons.percent, 'Discount', chit['discount']!),
                  const SizedBox(height: 6),
                  _infoRow(
                      Icons.delivery_dining, 'Delivery', chit['delivery']!),
                  const SizedBox(height: 6),
                  _infoRow(Icons.emoji_events, 'Bonus', chit['bonus']!),
                  const SizedBox(height: 6),
                  _infoRow(Icons.info_outline, 'Note', chit['note']!),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chit['scheme'] ?? '',
                        style: const TextStyle(
                          color: Colors.black54,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          // Navigate to Chit Detail screen
                        },
                        // icon: const Icon(Icons.arrow_forward, size: 18),
                        label: Text(
                          'Join Now',
                          style: AppTheme.buttonTextStyle,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          textStyle: AppTheme.buttonTextStyle,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
