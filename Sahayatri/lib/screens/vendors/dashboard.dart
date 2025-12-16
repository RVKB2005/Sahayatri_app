import 'package:flutter/material.dart';
import 'package:sahayatri/i18n/strings.g.dart';

class VendorDashboardScreen extends StatelessWidget {
  const VendorDashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          context.t.dashboard.title,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black),
            onPressed: () {},
          ),
        ],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: ListView(
          children: [
            // Dashboard Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _dashboardCard(context.t.dashboard.total_sales, '\$12000', '+15%', Colors.black),
                _dashboardCard(context.t.dashboard.active_listings, '35', '-5%', Colors.red),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _dashboardCard(context.t.dashboard.pending_orders, '7', '+10%', Colors.black),
                _dashboardCard(context.t.dashboard.average_rating, '4.5', '0%', Colors.black),
              ],
            ),
            const SizedBox(height: 24),
            // Order Completion Rate
            _orderCompletionSection(context),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.black54,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.home), label: context.t.common.bottom_nav.home),
          BottomNavigationBarItem(
              icon: const Icon(Icons.list_alt), label: context.t.common.bottom_nav.listing),
          BottomNavigationBarItem(
              icon: const Icon(Icons.shopping_bag), label: context.t.common.bottom_nav.orders),
          BottomNavigationBarItem(
              icon: const Icon(Icons.person), label: context.t.common.bottom_nav.profile),
        ],
      ),
    );
  }

  // Dashboard card builder
  Widget _dashboardCard(
      String title,
      String value,
      String change,
      Color changeColor,
      ) {
    return Expanded(
      child: Container(
        height: 110,
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.purple.shade200,
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  fontWeight: FontWeight.bold,
                )),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.purple,
                  fontWeight: FontWeight.bold,
                )),
            const SizedBox(height: 4),
            Text(change,
                style: TextStyle(
                  fontSize: 13,
                  color: changeColor,
                  fontWeight: FontWeight.bold,
                )),
          ],
        ),
      ),
    );
  }

  // Order Completion Chart Section
  Widget _orderCompletionSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.purple, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.t.dashboard.order_completion_rate,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          const SizedBox(height: 6),
          Row(
            children: const [
              Text(
                '95%',
                style: TextStyle(
                  fontSize: 23,
                  color: Colors.purple,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 16),
              Text(
                'Last month : -5%',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Bar chart manual build
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _barChart(context.t.dashboard.week_1, 70),
              _barChart(context.t.dashboard.week_2, 90),
              _barChart(context.t.dashboard.week_3, 100),
              _barChart(context.t.dashboard.week_4, 65),
            ],
          ),
        ],
      ),
    );
  }

  // Simple Bar Widget for chart
  Widget _barChart(String label, double height) {
    return Column(
      children: [
        Container(
          width: 32,
          height: height,
          decoration: BoxDecoration(
            color: Colors.green.shade200,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
