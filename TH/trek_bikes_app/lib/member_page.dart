import 'package:flutter/material.dart';
import 'package:trek_bikes_app/helper.dart';
import 'package:trek_bikes_app/member.dart';
import 'package:trek_bikes_app/member_repository.dart';

// import 'package:flutter/widget_previews.dart';

class MemberPage extends StatefulWidget {
  // @Preview(name: "test")
  final String _title;
  const MemberPage({super.key, required this._title});
  @override
  State<StatefulWidget> createState() => _MemberPageState();
}

class _MemberPageState extends State<MemberPage> {
  List<Member> _members = [];
  @override
  void initState() {
    super.initState();
    _loadMembers();
  }

  void _loadMembers() async {
    var data = await MemberRepository.getMembers();
    setState(() {
      _members = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget._title)),
      body: DataTable(
        columns: [
          DataColumn(label: Text("Id")),
          DataColumn(label: Text("Email")),
          DataColumn(label: Text("Given Name")),
          DataColumn(label: Text("Surname")),
          DataColumn(label: Text("Command")),
        ],
        rows: _members.map((item) {
          return DataRow(
            cells: [
              DataCell(Text(item.id)),
              DataCell(Text(item.email)),
              DataCell(Text(item.givenName)),
              DataCell(Text(item.surname)),
              DataCell(
                ElevatedButton.icon(
                  onPressed: () => _onDelete(item.id),
                  label: Text('Delete'),
                  icon: Icon(Icons.delete),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  void _onDelete(String id) async {
    int ret = await MemberRepository.delete(id);

    if (!mounted) return;
    if (ret > 0) {
      showMessage(context, 'Delete Success');
      _loadMembers();
    } else {
      showMessage(context, 'Delete Failed $ret');
    }
  }
}
