import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/product.dart';
import '../widgets/quantity_selector.dart';
import 'payment_screen.dart';

class ProductCustomizeScreen extends StatefulWidget {
  final Product product;
  final int quantity;

  const ProductCustomizeScreen({
    super.key,
    required this.product,
    this.quantity = 1,
  });

  @override
  State<ProductCustomizeScreen> createState() => _ProductCustomizeScreenState();
}

class _ProductCustomizeScreenState extends State<ProductCustomizeScreen> {
  int _portion = 2;
  int _spicyLevel = 1; // 0=mild, 1=medium, 2=hot
  final List<bool> _selectedToppings = List.filled(8, false);
  final List<bool> _selectedSides = List.filled(6, false);

  final List<Map<String, dynamic>> _toppings = [
    {'name': 'Cheese', 'icon': '🧀', 'color': Color(0xFFFFF3E0)},
    {'name': 'Lettuce', 'icon': '🥬', 'color': Color(0xFFE8F5E9)},
    {'name': 'Onion', 'icon': '🧅', 'color': Color(0xFFFCE4EC)},
    {'name': 'Pickle', 'icon': '🥒', 'color': Color(0xFFE8F5E9)},
    {'name': 'Tomato', 'icon': '🍅', 'color': Color(0xFFFFEBEE)},
    {'name': 'Bacon', 'icon': '🥓', 'color': Color(0xFFFBE9E7)},
    {'name': 'Jalapeño', 'icon': '🌶', 'color': Color(0xFFE8F5E9)},
    {'name': 'Mushroom', 'icon': '🍄', 'color': Color(0xFFF3E5F5)},
  ];

  final List<Map<String, dynamic>> _sides = [
    {'name': 'Fries', 'icon': '🍟', 'color': Color(0xFFFFF3E0)},
    {'name': 'Rings', 'icon': '🧅', 'color': Color(0xFFFCE4EC)},
    {'name': 'Coleslaw', 'icon': '🥗', 'color': Color(0xFFE8F5E9)},
    {'name': 'Soda', 'icon': '🥤', 'color': Color(0xFFE3F2FD)},
    {'name': 'Sauce', 'icon': '🫕', 'color': Color(0xFFFFEBEE)},
    {'name': 'Salad', 'icon': '🥗', 'color': Color(0xFFE8F5E9)},
  ];

  double get _totalPrice {
    double base = widget.product.price * _portion;
    int toppingCount = _selectedToppings.where((t) => t).length;
    int sideCount = _selectedSides.where((s) => s).length;
    return base + (toppingCount * 0.5) + (sideCount * 1.5);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.searchBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new, size: 18),
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.searchBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.favorite_outline, size: 20, color: AppColors.primary),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                        children: [
                          const TextSpan(text: 'Customize '),
                          TextSpan(
                            text: 'Your Burger',
                            style: TextStyle(color: AppColors.primary),
                          ),
                          const TextSpan(text: '\nto Your Taste, Drinks'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Spicy section
                    const Text(
                      'Spicy',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildSpicyOption('Mild', 0),
                        const SizedBox(width: 10),
                        _buildSpicyOption('Medium', 1),
                        const SizedBox(width: 10),
                        _buildSpicyOption('Hot', 2),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Portion
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Portion',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        QuantitySelector(
                          quantity: _portion,
                          onIncrement: () => setState(() => _portion++),
                          onDecrement: () {
                            if (_portion > 1) setState(() => _portion--);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Toppings
                    const Text(
                      'Toppings',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1,
                      ),
                      itemCount: _toppings.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => setState(() {
                            _selectedToppings[index] = !_selectedToppings[index];
                          }),
                          child: Container(
                            decoration: BoxDecoration(
                              color: _toppings[index]['color'],
                              borderRadius: BorderRadius.circular(12),
                              border: _selectedToppings[index]
                                  ? Border.all(color: AppColors.primary, width: 2)
                                  : null,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(_toppings[index]['icon'], style: const TextStyle(fontSize: 24)),
                                const SizedBox(height: 2),
                                Text(
                                  _toppings[index]['name'],
                                  style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Side options
                    const Text(
                      'Side options',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1,
                      ),
                      itemCount: _sides.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => setState(() {
                            _selectedSides[index] = !_selectedSides[index];
                          }),
                          child: Container(
                            decoration: BoxDecoration(
                              color: _sides[index]['color'],
                              borderRadius: BorderRadius.circular(12),
                              border: _selectedSides[index]
                                  ? Border.all(color: AppColors.primary, width: 2)
                                  : null,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(_sides[index]['icon'], style: const TextStyle(fontSize: 24)),
                                const SizedBox(height: 2),
                                Text(
                                  _sides[index]['name'],
                                  style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Bottom
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total', style: TextStyle(fontSize: 12, color: AppColors.textGray)),
                      Text(
                        '\$${_totalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PaymentScreen(totalPrice: _totalPrice),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 4,
                        shadowColor: AppColors.primary.withOpacity(0.4),
                      ),
                      child: const Text(
                        'ORDER NOW',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 1),
                      ),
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

  Widget _buildSpicyOption(String label, int level) {
    final isSelected = _spicyLevel == level;
    return GestureDetector(
      onTap: () => setState(() => _spicyLevel = level),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.searchBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.textDark,
          ),
        ),
      ),
    );
  }
}
