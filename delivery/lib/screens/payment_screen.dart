import 'package:flutter/material.dart';
import '../constants/colors.dart';
import 'success_screen.dart';

class PaymentScreen extends StatefulWidget {
  final double totalPrice;

  const PaymentScreen({super.key, this.totalPrice = 18.19});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selectedPayment = 0;
  bool _saveCard = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
                    onPressed: () => Navigator.pop(context),
                  ),
                  IconButton(
                    icon: const Icon(Icons.search, color: AppColors.textDark),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order summary',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Summary Items
                    _buildSummaryItem('Order', '16.48'),
                    _buildSummaryItem('Taxes', '0.3'),
                    _buildSummaryItem('Delivery fees', '1.5'),
                    const SizedBox(height: 10),
                    const Divider(color: Color(0xFFEEEEEE), thickness: 1),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total:',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                        Text(
                          '\$${widget.totalPrice}',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Estimated delivery time:',
                          style: TextStyle(fontSize: 14, color: AppColors.textGray, fontWeight: FontWeight.w500),
                        ),
                        const Text(
                          '15 - 30mins',
                          style: TextStyle(fontSize: 14, color: AppColors.textDark, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 40),

                    const Text(
                      'Payment methods',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // MasterCard Option (Oscura)
                    _buildPaymentCard(
                      0,
                      'Credit card',
                      '5105 **** **** 0505',
                      'assets/images/mastercard.png', // Placeholder or Icons if asset not found
                      const Color(0xFF2D2926),
                      true,
                    ),
                    const SizedBox(height: 15),
                    // VISA Option (Blanca)
                    _buildPaymentCard(
                      1,
                      'Debit card',
                      '3566 **** **** 0505',
                      'assets/images/visa.png',
                      const Color(0xFFF8F9FA),
                      false,
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Checkbox
                    Row(
                      children: [
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE74C3C),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Icon(Icons.check, color: Colors.white, size: 16),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Save card details for future payments',
                          style: TextStyle(color: AppColors.textGray, fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Total price', style: TextStyle(color: AppColors.textGray, fontSize: 14)),
                      RichText(
                        text: TextSpan(
                          children: [
                            const TextSpan(
                              text: '$',
                              style: TextStyle(color: Color(0xFFE74C3C), fontSize: 28, fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                              text: widget.totalPrice.toString(),
                              style: const TextStyle(color: Color(0xFF2D3234), fontSize: 28, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(context: context, builder: (_) => const SuccessScreen());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D3234),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'Pay Now',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 15, color: AppColors.textGray, fontWeight: FontWeight.w500),
          ),
          Text(
            '\$$value',
            style: const TextStyle(fontSize: 15, color: Color(0xFF2D3234), fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentCard(int index, String title, String subtitle, String iconPath, Color bgColor, bool isDark) {
    bool isSelected = _selectedPayment == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = index),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            // Icono/Logo de Tarjeta
            Container(
              width: 50,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                index == 0 ? Icons.credit_card : Icons.credit_card, // Reemplazar con Assets si existen
                color: isDark ? Colors.orange : Colors.blue,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: isDark ? Colors.white : AppColors.textDark,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: isDark ? Colors.white.withOpacity(0.6) : AppColors.textGray,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // Radio button circular
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Colors.white : Colors.white.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
