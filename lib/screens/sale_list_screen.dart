import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:data_table_2/data_table_2.dart';
import '../viewmodels/sale_view_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_data_card.dart';
import '../widgets/header.dart';
import '../widgets/sidebar.dart';

class SaleListScreen extends StatefulWidget {
  const SaleListScreen({super.key});

  @override
  State<SaleListScreen> createState() => _SaleListScreenState();
}

class _SaleListScreenState extends State<SaleListScreen> {
  bool _showCards = true;

  @override
  Widget build(BuildContext context) {
    final saleViewModel = Provider.of<SaleViewModel>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      saleViewModel.loadSales();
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
            child: Consumer<SaleViewModel>(
              builder: (context, viewModel, child) => _showCards
                  ? ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: viewModel.sales.length,
                itemBuilder: (context, index) {
                  final sale = viewModel.sales[index];
                  return CustomDataCard(
                    title: 'Sale ID: ${sale.id}',
                    subtitles: [
                      'Item ID: ${sale.itemId}',
                      'Quantity: ${sale.quantity}',
                      'Amount: \$${sale.amount.toStringAsFixed(2)}',
                      'Date: ${sale.date.toString().substring(0, 10)}',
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
                    label: Text('Sale ID', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn2(
                    label: Text('Item ID', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn2(
                    label: Text('Quantity', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn2(
                    label: Text('Amount', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  DataColumn2(
                    label: Text('Date', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
                rows: viewModel.sales.map((sale) => DataRow(
                  cells: [
                    DataCell(Text(sale.id)),
                    DataCell(Text(sale.itemId)),
                    DataCell(Text(sale.quantity.toString())),
                    DataCell(Text('\$${sale.amount.toStringAsFixed(2)}')),
                    DataCell(Text(sale.date.toString().substring(0, 10))),
                  ],
                )).toList(),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: CustomButton(
        text: 'Add Sale',
        onPressed: () => Navigator.pushNamed(context, '/add-sale').then((_) {
          saleViewModel.loadSales(); // Refresh data on return
        }),
      ),
    );
  }
}