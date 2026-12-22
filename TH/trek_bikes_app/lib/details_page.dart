import 'package:flutter/material.dart';

import 'package:trek_bikes_app/bike.dart';
import 'package:trek_bikes_app/bike_repository.dart';
import 'package:trek_bikes_app/cart.dart';
import 'package:trek_bikes_app/cart_repository.dart';
import 'package:trek_bikes_app/helper.dart';
import 'package:trek_bikes_app/session_helper.dart';

class DetailsPage extends StatefulWidget {
  final String _title;
  const DetailsPage({super.key, required this._title});
  @override
  State<StatefulWidget> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  Bike? _bike;
  List<Bike> _relation = [];
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    int id = ModalRoute.of(context)!.settings.arguments as int;
    _loadBike(id);
  }

  void _loadBike(int id) async {
    var obj = await BikeRepository.getBike(id);
    if (obj != null) {
      var relation = await BikeRepository.getBikesRelation(obj);
      setState(() {
        _bike = obj;
        _relation = relation;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget._title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(_bike!.name!),
            Image.asset('assets/bikes/${_bike!.imageUrl}', width: 256),
            Text('Price: ${_bike!.price}'),
            ElevatedButton.icon(
              onPressed: () => _onAddToCart(_bike!.id),
              label: Text('Add to Cart'),
              icon: Icon(Icons.shopping_basket),
            ),

            _loadTable(_bike!),
            _loadGridView(),
          ],
        ),
      ),
    );
  }

  void _onAddToCart(int id) async {
    String? memberId = await SessionHelper.memberId;
    if (memberId != null) {
      int ret = await CartRepository.add(
        Cart(
          id: null,
          memberId: memberId,
          bikeId: id,
          quantity: 1,
          bikeName: '',
          imageUrl: '',
          price: null,
        ),
      );
      if (ret > 0) {
        if (!mounted) return;
        showMessage(context, 'Add to Cart Success');
      } else {
        setState(() {
          _error = 'Add to Cart Failed $ret';
        });
      }
    }
  }

  Widget _loadGridView() {
    return GridView.builder(
      shrinkWrap: true,
      itemCount: _relation.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) {
        //
        Bike item = _relation[index];
        return Column(
          children: [
            Text(item.name),
            Image.asset('assets/bikes/${item.imageUrl}', width: 256),
            Text('Price: ${item.price}'),
            ElevatedButton.icon(
              onPressed: () => _onDetails(item.id),
              label: Text('Details'),
              icon: Icon(Icons.details),
            ),
          ],
        );
      },
    );
  }

  void _onDetails(int id) async {
    await Navigator.popAndPushNamed(context, '/details', arguments: id);
  }

  Widget _loadTable(Bike item) {
    return Table(
      children: [
        if (item.tires != null)
          TableRow(
            children: [
              TableCell(child: Text('Tire')),
              TableCell(child: Text(item.tires!)),
            ],
          ),
        if (item.fork != null)
          TableRow(
            children: [
              TableCell(child: Text('Fork')),
              TableCell(child: Text(item.fork!)),
            ],
          ),

        if (item.brakes != null)
          TableRow(
            children: [
              TableCell(child: Text('Brakes')),
              TableCell(child: Text(item.brakes!)),
            ],
          ),
        if (item.wheels != null)
          TableRow(
            children: [
              TableCell(child: Text('Wheels')),
              TableCell(child: Text(item.wheels!)),
            ],
          ),
        if (item.rearShock != null)
          TableRow(
            children: [
              TableCell(child: Text('Rear Shock')),
              TableCell(child: Text(item.rearShock!)),
            ],
          ),
        if (item.frame != null)
          TableRow(
            children: [
              TableCell(child: Text('Frame')),
              TableCell(child: Text(item.frame!)),
            ],
          ),
        if (item.drivetrain != null)
          TableRow(
            children: [
              TableCell(child: Text('Drivetrain')),
              TableCell(child: Text(item.drivetrain!)),
            ],
          ),
      ],
    );
  }
}
