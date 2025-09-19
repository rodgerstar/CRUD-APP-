import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../viewmodels/vehicle_view_model.dart';
import '../viewmodels/sale_view_model.dart';
import '../widgets/custom_stat_card.dart';
import '../widgets/header.dart';
import '../widgets/sidebar.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vehicleViewModel = Provider.of<VehicleViewModel>(context, listen: false);
    final saleViewModel = Provider.of<SaleViewModel>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      vehicleViewModel.loadVehicles();
      saleViewModel.loadSales();
    });

    return Scaffold(
      appBar: const Header(),
      drawer: const Sidebar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to Plezo',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5F368D),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Manage your shop and matatu business efficiently.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Consumer<VehicleViewModel>(
              builder: (context, vehicleVM, child) => Consumer<SaleViewModel>(
                builder: (context, saleVM, child) => GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.8,
                  children: [
                    CustomStatCard(
                      title: 'Total Vehicles',
                      value: vehicleVM.totalVehicles.toString(),
                      icon: Icons.directions_car,
                      color: const Color(0xFF5F368D),
                    ),
                    CustomStatCard(
                      title: 'Total Sales',
                      value: '\$${saleVM.totalSales.toStringAsFixed(2)}',
                      icon: Icons.monetization_on,
                      color: const Color(0xFF5F368D),
                    ),
                    CustomStatCard(
                      title: 'Active Drivers',
                      value: '18',
                      icon: Icons.person,
                      color: const Color(0xFF5F368D),
                    ),
                    CustomStatCard(
                      title: 'Shop Stock',
                      value: '150',
                      icon: Icons.inventory,
                      color: const Color(0xFF5F368D),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Recent Vehicles',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5F368D),
              ),
            ),
            const SizedBox(height: 8),
            Consumer<VehicleViewModel>(
              builder: (context, viewModel, child) => Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Table(
                        border: TableBorder.all(color: Colors.grey[300]!),
                        columnWidths: const {
                          0: FlexColumnWidth(2),
                          1: FlexColumnWidth(2),
                          2: FlexColumnWidth(1),
                        },
                        children: [
                          const TableRow(
                            decoration: BoxDecoration(color: Color(0xFF5F368D)),
                            children: [
                              Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Vehicle Reg No',
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Owner',
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Status',
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          ...viewModel.vehicles.take(3).map((vehicle) => TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(vehicle.vehicleRegNo),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(vehicle.ownerName),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(vehicle.status ? 'Active' : 'Inactive'),
                              ),
                            ],
                          )),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Sales Overview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5F368D),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  height: 200,
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: 100,
                      barGroups: [
                        BarChartGroupData(
                          x: 0,
                          barRods: [
                            BarChartRodData(
                              toY: 60,
                              color: const Color(0xFF5F368D),
                              width: 20,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                        BarChartGroupData(
                          x: 1,
                          barRods: [
                            BarChartRodData(
                              toY: 30,
                              color: const Color(0xFFffc107),
                              width: 20,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                        BarChartGroupData(
                          x: 2,
                          barRods: [
                            BarChartRodData(
                              toY: 10,
                              color: Colors.grey,
                              width: 20,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                      ],
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              const titles = ['Shop', 'Matatu', 'Courier'];
                              return Text(
                                titles[value.toInt()],
                                style: const TextStyle(fontSize: 12),
                              );
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: false),
                      gridData: FlGridData(show: false),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}