import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/vehicle.dart';
import '../viewmodels/vehicle_view_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/header.dart';
import '../widgets/sidebar.dart';

class AddVehicleScreen extends StatelessWidget {
  const AddVehicleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vehicleRegNoController = TextEditingController();
    final ownerNameController = TextEditingController();
    final passengerCapacityController = TextEditingController();
    bool status = true;

    return Scaffold(
      appBar: const Header(),
      drawer: const Sidebar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: vehicleRegNoController,
              decoration: const InputDecoration(
                labelText: 'Vehicle Registration No',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: ownerNameController,
              decoration: const InputDecoration(
                labelText: 'Owner Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passengerCapacityController,
              decoration: const InputDecoration(
                labelText: 'Passenger Capacity',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Status'),
              value: status,
              onChanged: (value) {
                status = value;
              },
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomButton(
                  text: 'Add Vehicle',
                  onPressed: () {
                    final vehicle = Vehicle(
                      id: const Uuid().v4(),
                      vehicleRegNo: vehicleRegNoController.text,
                      ownerName: ownerNameController.text,
                      passengerCapacity: int.parse(passengerCapacityController.text),
                      status: status,
                    );
                    Provider.of<VehicleViewModel>(context, listen: false).addVehicle(vehicle);
                    Navigator.pop(context); // Return to list screen
                  },
                ),
                CustomButton(
                  text: 'Close',
                  color: Colors.grey,
                  onPressed: () {
                    Navigator.pop(context); // Return without adding
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}