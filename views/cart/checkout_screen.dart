import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/routes.dart';
import 'package:provider/provider.dart';
import '../../controllers/cart_provider.dart';
import '../../controllers/auth_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedPaymentMethod = 'Cash on Delivery (COD)';
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final user = context.watch<AuthProvider>().currentUser;
    final shippingAddress = user?.address.isNotEmpty == true ? user!.address : 'Please update your default address in Profile.';

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: cart.items.isEmpty && !_isProcessing
          ? const Center(child: Text('Your cart is empty. Cannot checkout.'))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Shipping Address', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.location_on, color: AppColors.primary),
                      title: Text(user?.name ?? 'Guest'),
                      subtitle: Text(shippingAddress),
                      trailing: const Icon(Icons.edit_outlined),
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.profileEdit);
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Order Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          ...cart.items.values.map((item) => Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(child: Text('${item.name} (x${item.quantity})', overflow: TextOverflow.ellipsis)),
                                    Text('\$${(item.price * item.quantity).toStringAsFixed(2)}'),
                                  ],
                                ),
                              )),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Subtotal'),
                              Text('\$${cart.totalAmount.toStringAsFixed(2)}'),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Shipping Fee'),
                              Text('\$${cart.shippingFee.toStringAsFixed(2)}'),
                            ],
                          ),
                          const Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Total to Pay', style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('\$${cart.finalAmount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 18)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Card(
                    child: Column(
                      children: [
                        RadioListTile<String>(
                          title: const Text('Cash on Delivery (COD)'),
                          value: 'Cash on Delivery (COD)',
                          groupValue: _selectedPaymentMethod,
                          activeColor: AppColors.primary,
                          onChanged: (value) => setState(() => _selectedPaymentMethod = value!),
                        ),
                        RadioListTile<String>(
                          title: const Text('Credit Card (Mock)'),
                          value: 'Credit Card',
                          groupValue: _selectedPaymentMethod,
                          activeColor: AppColors.primary,
                          onChanged: (value) => setState(() => _selectedPaymentMethod = value!),
                        ),
                        RadioListTile<String>(
                          title: const Text('PayPal / E-Wallet'),
                          value: 'E-Wallet',
                          groupValue: _selectedPaymentMethod,
                          activeColor: AppColors.primary,
                          onChanged: (value) => setState(() => _selectedPaymentMethod = value!),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isProcessing
                          ? null
                          : () async {
                              setState(() => _isProcessing = true);
                              final success = await context.read<CartProvider>().placeOrder(shippingAddress, _selectedPaymentMethod);
                              setState(() => _isProcessing = false);
                              if (success && mounted) {
                                Navigator.pushReplacementNamed(context, AppRoutes.orderSuccess);
                              }
                            },
                      child: _isProcessing ? const CircularProgressIndicator(color: Colors.white) : const Text('Place Order'),
                    ),
                  )
                ],
              ),
            ),
    );
  }
}
