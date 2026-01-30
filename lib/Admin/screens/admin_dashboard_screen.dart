import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_dashboard_controller.dart';
import '../widgets/dashboard_stat_card.dart';
import '../widgets/weekly_sales_chart.dart';
import '../widgets/admin_drawer.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminDashboardController());

    return Scaffold(
      drawer: const AdminDrawer(), // Left slide menu
      appBar: AppBar(
        title: const Text('Overview'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: const [
          Icon(Icons.notifications),
          SizedBox(width: 12),
          CircleAvatar(radius: 16),
          SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Statistic Cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                DashboardStatCard(
                  title: 'Total Sales',
                  value: '₹${controller.totalSales.value}',
                  icon: Icons.shopping_cart,
                  color: Colors.orange,
                  percentage: '+1.3%',
                  isPositive: true,
                ),
                DashboardStatCard(
                  title: 'Revenue',
                  value: '₹${controller.totalRevenue.value}',
                  icon: Icons.attach_money,
                  color: Colors.purple,
                  percentage: '-1.2%',
                  isPositive: false,
                ),
                DashboardStatCard(
                  title: 'Orders',
                  value: '${controller.totalOrders.value}',
                  icon: Icons.receipt_long,
                  color: Colors.blue,
                  percentage: '-2.3%',
                  isPositive: false,
                ),
                DashboardStatCard(
                  title: 'Profit',
                  value: '₹${controller.profit.value}',
                  icon: Icons.trending_up,
                  color: Colors.green,
                  percentage: '+1.3%',
                  isPositive: true,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Weekly Sales Chart
            const WeeklySalesChart(),
          ],
        ),
      ),
    );
  }
}
