import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:data_table_2/data_table_2.dart';
import '../viewmodels/vehicle_view_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_data_card.dart';
import '../widgets/header.dart';
import '../widgets/sidebar.dart';

class VehicleListScreen extends StatefulWidget {
  const VehicleListScreen({super.key});

  @override
  State<VehicleListScreen> createState() => _VehicleListScreenState();
}

class _VehicleListScreenState extends State<VehicleListScreen> {
  bool _showCards = true;

  @override
  Widget build(BuildContext context) {
    final vehicleViewModel = Provider.of<VehicleViewModel>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      vehicleViewModel.loadVehicles();
    });

    return Scaffold(
      appBar: const Header(),
      drawer: const Sidebar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CustomButton(
                  text: _showCards ? 'Show Table' : 'Show Cards',
                  onPressed: () {
                    setState(() {
                      _showCards = !_showCards;
                    });
                  },
                  color: const Color(0xFFffc107),
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<VehicleViewModel>(
              builder: (context, viewModel, child) => _showCards
                  ? ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: viewModel.vehicles.length,
                itemBuilder: (context, index) {
                  final vehicle = viewModel.vehicles[index];
                  return CustomDataCard(
                    title: vehicle.vehicleRegNo,
                    subtitles: [
                      'Owner: ${vehicle.ownerName}',
                      'Capacity: ${vehicle.passengerCapacity}',
                      'Status: ${vehicle.status ? 'Active' : 'Inactive'}',
                    ],
                  );
                },
              )
                  : DataTable2(
                columnSpacing: 12,
                horizontalMargin: 12,
                minWidth: 600,
                columns: const [
                  DataColumn2(
                    label: Text('Reg No', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn2(
                    label: Text('Owner', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn2(
                    label: Text('Capacity', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn2(
                    label: Text('Status', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
                rows: viewModel.vehicles.map((vehicle) => DataRow(
                  cells: [
                    DataCell(Text(vehicle.vehicleRegNo)),
                    DataCell(Text(vehicle.ownerName)),
                    DataCell(Text(vehicle.passengerCapacity.toString())),
                    DataCell(Text(vehicle.status ? 'Active' : 'Inactive')),
                  ],
                )).toList(),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: CustomButton(
        text: 'Add Vehicle',
        onPressed: () => Navigator.pushNamed(context, '/add-vehicle').then((_) {
          vehicleViewModel.loadVehicles(); // Refresh data on return
        }),
      ),
    );
  }
}