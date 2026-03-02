import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../models/order_model.dart';
import '../../models/cart_item_model.dart';

class OrderDetailScreen extends StatelessWidget {
  final ShopOrder order;
  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusHeader(),
            const SizedBox(height: 24),
            const Text('Shipping Address', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on, color: AppColors.primary),
                title: Text(order.shippingAddress),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: const Icon(Icons.payment, color: AppColors.primary),
                title: Text(order.paymentMethod),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Items in Order', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  ...order.items.map((itemObj) {
                    final item = itemObj as CartItem;
                    return ListTile(
                      leading: Image.network(item.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                      title: Text(item.name),
                      subtitle: Text('Size: ${item.size} | Color: ${item.color} - Qty: ${item.quantity}'),
                      trailing: Text('\$${(item.price * item.quantity).toStringAsFixed(2)}'),
                    );
                  }),
                  const Divider(),
                  ListTile(
                    title: const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                    trailing: Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 18)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusHeader() {
    Color statusColor = Colors.orange;
    IconData statusIcon = Icons.access_time;

    switch (order.status) {
      case 'Shipping':
        statusColor = Colors.blue;
        statusIcon = Icons.local_shipping;
        break;
      case 'Completed':
        statusColor = Colors.green;
        statusIcon = Icons.check_circle;
        break;
      case 'Canceled':
        statusColor = Colors.red;
        statusIcon = Icons.cancel;
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
        border: Border.all(color: statusColor.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Icon(statusIcon, color: statusColor, size: 40),
          const SizedBox(height: 8),
          Text(
            order.status.toUpperCase(),
            style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 4),
          Text('Order ID: #${order.id}'),
          Text('Placed on: ${order.createdAt.toLocal().toString().split('.')[0]}'),
        ],
      ),
    );
  }
}
