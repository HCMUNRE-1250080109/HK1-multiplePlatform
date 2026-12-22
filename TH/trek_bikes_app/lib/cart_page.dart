import 'dart:math';

import 'package:flutter/material.dart';
import 'package:trek_bikes_app/cart.dart';
import 'package:trek_bikes_app/cart_repository.dart';
import 'package:trek_bikes_app/helper.dart';
import 'package:trek_bikes_app/invoice.dart';
import 'package:trek_bikes_app/invoice_repository.dart';
import 'package:trek_bikes_app/session_helper.dart';

class CartPage extends StatefulWidget {
  final String _title;
  const CartPage({super.key, required this._title});
  @override
  State<StatefulWidget> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<Cart> _carts = [];
  String? _error;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadCarts();
  }

  void _loadCarts() async {
    String? memberId = await SessionHelper.memberId;
    if (memberId != null) {
      var data = await CartRepository.getCarts(memberId);
      setState(() {
        _carts = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget._title)),
      body: Column(
        children: [
          _loadTable(),
          if (_error != null) Text(_error!),
          ElevatedButton.icon(
            onPressed: _onCheckout,
            label: Text('Checkout'),
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
    );
  }

  void _onCheckout() async {
    Random rand = Random();
    String? memberId = await SessionHelper.memberId;
    if (memberId != null) {
      var obj = Invoice(
        id: rand.nextInt(999999) + 999999,
        memberId: memberId,
        statusId: 1,
        invoiceDate: null,
      );
      int ret = await InvoiceRepository.add(obj);
      if (ret > 0) {
        if (!mounted) return;
        showMessage(context, 'Checkout success $ret', Colors.green);
      } else {
        setState(() {
          _error = "Checkout failed $ret";
        });
      }
    }
  }

  Widget _loadTable() {
    return DataTable(
      columns: [
        DataColumn(label: Text('Bike')),
        DataColumn(label: Text('Image')),
        DataColumn(label: Text('Price')),
        DataColumn(label: Text('Quantity')),
        DataColumn(label: Text('Amount')),
        DataColumn(label: Text('Command')),
      ],
      rows: _carts.map((Cart item) {
        return DataRow(
          cells: [
            DataCell(Text(item.bikeName!)),
            DataCell(Image.asset('assets/bikes/${item.imageUrl!}', width: 64)),
            DataCell(Text(item.price.toString())),
            DataCell(
              Row(
                children: [
                  IconButton(
                    onPressed: () => _onSub(item),
                    icon: Icon(Icons.remove),
                  ),
                  Text(item.quantity.toString()),
                  IconButton(
                    onPressed: () => _onSum(item),
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
            ),
            DataCell(Text((item.price! * item.quantity).toString())),
            DataCell(
              ElevatedButton.icon(
                onPressed: () => _onDelete(item.id!),
                label: Text('Delete'),
                icon: Icon(Icons.delete),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  void _onSub(Cart item) async {
    if (item.quantity > 1) {
      int ret = await CartRepository.updateQuantity(
        item.id!,
        item.quantity - 1,
      );
      if (ret > 0) {
        if (!mounted) return;
        showMessage(context, 'Update quantity Success');
        _loadCarts();
      }
    }
  }

  void _onSum(Cart item) async {
    int ret = await CartRepository.updateQuantity(item.id!, item.quantity + 1);
    if (ret > 0) {
      if (!mounted) return;
      showMessage(context, 'Update quantity Success');
      _loadCarts();
    }
  }

  void _onDelete(int id) async {
    int ret = await CartRepository.delete(id);
    if (ret > 0) {
      if (!mounted) return;
      showMessage(context, 'Delete $id Success');
      _loadCarts();
    } else {
      setState(() {
        _error = 'Delete $id Error $ret';
      });
    }
  }
}
