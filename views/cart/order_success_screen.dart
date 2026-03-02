import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/routes.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    size: 100,
                    color: AppColors.secondary,
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Order Placed Successfully!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Thank you for your purchase.\nYour order has been recorded and is being processed.',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Quay về trang chủ (Tab 0) và clear mọi màn hình stack (checkout, cart)
                      Navigator.pushNamedAndRemoveUntil(
                          context, AppRoutes.mainShell, (route) => false);
                    },
                    child: const Text('Back to Home'),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.defaultRadius))
                    ),
                    onPressed: () {
                      // Đi tới tab Orders bằng cách truyền logic hoặc route
                      // Ở đây mock tạm push và xóa -> main shell sẽ giữ state
                      Navigator.pushNamedAndRemoveUntil(
                          context, AppRoutes.mainShell, (route) => false);
                    },
                    child: const Text('View Order History'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
