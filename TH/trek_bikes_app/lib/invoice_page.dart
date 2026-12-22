import 'package:flutter/material.dart';
import 'package:trek_bikes_app/helper.dart';
import 'package:trek_bikes_app/invoice.dart';
import 'package:trek_bikes_app/invoice_details.dart';
import 'package:trek_bikes_app/invoice_details_repository.dart';
import 'package:trek_bikes_app/invoice_repository.dart';
import 'package:trek_bikes_app/status.dart';

class InvoicePage extends StatefulWidget {
  final String _title;
  const InvoicePage({super.key, required this._title});

  @override
  State<StatefulWidget> createState() => _invoicePageState();
}

class _invoicePageState extends State<InvoicePage> {
  List<Invoice> _invoices = [];
  List<InvoiceDetails> _invoiceDetails = [];
  List<Status> _statuses = [];
  int? _id;
  int? _statusId;
  String? _error;
  void _loadInvoices() async {
    var data = await InvoiceRepository.getInvoices();
    setState(() {
      _invoices = data;
    });
  }

  void _loadInvoiceDetails() async {
    debugPrint("Id: $_id");
    if (_id != null) {
      var data = await InvoiceDetailsRepository.getInvoiceDetails(_id!);
      debugPrint('${data.length}');
      setState(() {
        _invoiceDetails = data;
      });
    }
  }

  void _loadStatuses() async {
    var data = await InvoiceRepository.getStatuses();
    setState(() {
      _statuses = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadInvoices();
    _loadStatuses();
  }

  Widget _loadTable() {
    if (_invoices.isNotEmpty) {
      return DataTable(
        columns: [
          DataColumn(label: Text('Id')),
          DataColumn(label: Text('Member')),
          DataColumn(label: Text('Date')),
          DataColumn(label: Text('Total')),
          DataColumn(label: Text('Status')),
          DataColumn(label: Text('Command')),
        ],
        rows: _invoices.map((Invoice item) {
          return DataRow(
            cells: [
              DataCell(Text(item.id.toString())),
              DataCell(Text("${item.givenName} ${item.surname}")),
              DataCell(Text(item.invoiceDate.toString())),
              DataCell(Text(item.total.toString())),
              DataCell(Text(item.statusName!)),
              DataCell(
                ElevatedButton.icon(
                  onPressed: () => _onDetails(item),
                  label: Text('Details'),
                ),
              ),
            ],
          );
        }).toList(),
      );
    } else {
      return Text('Not found data');
    }
  }

  Widget _loadTableInvoiceDetails() {
    if (_invoiceDetails.isNotEmpty) {
      return DataTable(
        columns: [
          DataColumn(label: Text('Bike')),
          DataColumn(label: Text('quantity')),
        ],
        rows: _invoiceDetails.map((item) {
          return DataRow(
            cells: [
              DataCell(Text('${item.BikeName}')),
              DataCell(Text('${item.quantity}')),
            ],
          );
        }).toList(),
      );
    } else {
      return Text("Not found Details");
    }
  }

  void _onDetails(Invoice item) async {
    setState(() {
      _id = item.id;
      _statusId = item.statusId;
    });
    _loadInvoiceDetails();

    var rs = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Column(
            children: [
              Text(item.id.toString()),
              Text('Date: ${item.invoiceDate.toString()}'),
              DropdownButtonFormField<int>(
                initialValue: _statusId,
                items: _statuses.map((item) {
                  return DropdownMenuItem(
                    value: item.id,
                    child: Text(item.name),
                  );
                }).toList(),
                onChanged: ((value) {
                  _statusId = value;
                }),
              ),
              if (_error != null) Text(_error!),
              Expanded(child: _loadTableInvoiceDetails()),
            ],
          ),
          actions: [
            ElevatedButton.icon(
              onPressed: _onSave,
              label: Text("Save changes"),
              icon: Icon(Icons.save),
            ),
            ElevatedButton.icon(
              onPressed: _onCancel,
              label: Text("Cancel"),
              icon: Icon(Icons.cancel),
            ),
          ],
        );
      },
    );
    if (rs == true) {
      _loadInvoices();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget._title)),
      body: Column(children: [_loadTable()]),
    );
  }

  void _onCancel() {
    Navigator.pop(context, false);
  }

  void _onSave() async {
    if (_id != null && _statusId != null) {
      int ret = await InvoiceRepository.updateStatus(_id!, _statusId!);
      if (ret > 0) {
        if (!mounted) return;
        showMessage(context, 'Update status Success');
        Navigator.pop(context, true);
        setState(() {
          _error = null;
        });
      } else {
        setState(() {
          _error = "Update Status Failed";
        });
      }
    }
  }
}
