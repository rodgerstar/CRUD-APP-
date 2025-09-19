import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/sale.dart';
import '../viewmodels/sale_view_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/header.dart';
import '../widgets/sidebar.dart';

class AddSaleScreen extends StatelessWidget {
  const AddSaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final itemIdController = TextEditingController();
    final quantityController = TextEditingController();
    final amountController = TextEditingController();

    return Scaffold(
      appBar: const Header(),
      drawer: const Sidebar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: itemIdController,
              decoration: const InputDecoration(
                labelText: 'Item ID',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: quantityController,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: amountController,
              decoration: const InputDecoration(
                labelText: 'Amount',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomButton(
                  text: 'Add Sale',
                  onPressed: () {
                    final sale = Sale(
                      id: const Uuid().v4(),
                      itemId: itemIdController.text,
                      quantity: int.parse(quantityController.text),
                      amount: double.parse(amountController.text),
                      date: DateTime.now(),
                    );
                    Provider.of<SaleViewModel>(context, listen: false).addSale(sale);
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