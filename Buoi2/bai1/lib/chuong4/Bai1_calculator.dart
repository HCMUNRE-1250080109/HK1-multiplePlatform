import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF3F3F3),
        primarySwatch: Colors.blue,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _displayValue = "0";

  // Danh sách nút phím bấm
  final List<List<String>> _buttons = [
    ['%', 'CE', 'C', '⌫'],
    ['1/x', 'x²', '²√x', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '-'],
    ['1', '2', '3', '+'],
    ['+/-', '0', '.', '='],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. THANH APP BAR TRÊN CÙNG
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F3F3),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: Row(
          children: [
            Text(
              "Standard",
              style: TextStyle(
                color: Colors.black87,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.filter_none, size: 16, color: Colors.black54),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),

      // 2. MENU SLIDE DRAWER (GIỐNG HÌNH BÊN PHẢI)
      drawer: Drawer(
        backgroundColor: const Color(0xFFE6E6E6),
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "Calculator",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            _buildDrawerItem(Icons.calculate, "Standard", isSelected: true),
            _buildDrawerItem(Icons.science, "Scientific"),
            _buildDrawerItem(Icons.show_chart, "Graphing"),
            _buildDrawerItem(Icons.code, "Programmer"),
            _buildDrawerItem(Icons.calendar_today, "Date calculation"),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "Converter",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            _buildDrawerItem(Icons.attach_money, "Currency"),
            _buildDrawerItem(Icons.view_in_ar, "Volume"),
            _buildDrawerItem(Icons.straighten, "Length"),
            _buildDrawerItem(Icons.scale, "Weight and mass"),
            _buildDrawerItem(Icons.thermostat, "Temperature"),
            _buildDrawerItem(Icons.bolt, "Energy"),
            _buildDrawerItem(Icons.aspect_ratio, "Area"),
            _buildDrawerItem(Icons.speed, "Speed"),
            const Divider(),
            _buildDrawerItem(Icons.settings, "Settings"),
          ],
        ),
      ),

      body: Column(
        children: [
          Text(
            "Huỳnh Đại Lục 1250080109",
            style: TextStyle(
              color: Colors.black87,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          Container(
            height: 120, // Add an explicit height
            width: 120, // Add an explicit widtha
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: const DecorationImage(
                image: AssetImage('assets/images/sinhvien.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // 3. MÀN HÌNH HIỂN THỊ KẾT QUẢ
          Expanded(
            flex: 2,
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                _displayValue,
                style: const TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          // 4. THANH BỘ NHỚ (MEMORY BAR: MC, MR, M+, M-, MS, Mv)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMemoryBtn('MC'),
                _buildMemoryBtn('MR'),
                _buildMemoryBtn('M+'),
                _buildMemoryBtn('M-'),
                _buildMemoryBtn('MS'),
                _buildMemoryBtn('Mv'),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // 5. BÀN PHÍM NÚT BẤM (6 HÀNG X 4 CỘT)
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(4),
              child: Column(
                children: _buttons.map((row) {
                  return Expanded(
                    child: Row(
                      children: row.map((btnText) {
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: _buildCalcButton(btnText),
                          ),
                        );
                      }).toList(),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget tạo từng mục trong Drawer
  Widget _buildDrawerItem(
    IconData icon,
    String title, {
    bool isSelected = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: Colors.black12,
      onTap: () {},
    );
  }

  // Widget tạo nút bộ nhớ MC, MR...
  Widget _buildMemoryBtn(String text) {
    return TextButton(
      onPressed: () {},
      child: Text(
        text,
        style: const TextStyle(color: Colors.black54, fontSize: 12),
      ),
    );
  }

  // Widget tạo các phím bấm tính toán
  Widget _buildCalcButton(String text) {
    bool isEquals = text == '=';
    bool isNumber = RegExp(r'^[0-9]$').hasMatch(text) || text == '.';

    Color btnColor = isEquals
        ? const Color(0xFF005A9E) // Màu xanh dương cho dấu '='
        : (isNumber ? Colors.white : const Color(0xFFF9F9F9));

    Color textColor = isEquals ? Colors.white : Colors.black87;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: btnColor,
        foregroundColor: textColor,
        elevation: isEquals ? 2 : 0.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      onPressed: () {
        setState(() {
          if (text == 'C' || text == 'CE') {
            _displayValue = "0";
          } else if (text == '⌫') {
            if (_displayValue.length > 1) {
              _displayValue = _displayValue.substring(
                0,
                _displayValue.length - 1,
              );
            } else {
              _displayValue = "0";
            }
          } else if (RegExp(r'^[0-9]$').hasMatch(text)) {
            if (_displayValue == "0") {
              _displayValue = text;
            } else {
              _displayValue += text;
            }
          }
        });
      },
      child: Text(
        text,
        style: TextStyle(
          fontSize: isNumber ? 20 : 16,
          fontWeight: isNumber ? FontWeight.normal : FontWeight.w500,
        ),
      ),
    );
  }
}
