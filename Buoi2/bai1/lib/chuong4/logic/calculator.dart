import 'package:flutter/material.dart';

import 'dart:math';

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
  // --- CALCULATOR LOGIC STATE VARIABLES ---
  String _displayValue = "0";
  double _firstOperand = 0;
  String _operator = "";
  bool _waitForNewOperand = false;

  final List<List<String>> _buttons = [
    ['%', 'CE', 'C', '⌫'],
    ['1/x', 'x²', '²√x', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '-'],
    ['1', '2', '3', '+'],
    ['+/-', '0', '.', '='],
  ];

  // --- LOGIC FUNCTIONS ---
  void _onButtonPressed(String text) {
    setState(() {
      // If the display currently shows "Error" from a bad calculation, reset it.
      if (_displayValue == "Error" && text != 'C') {
        _displayValue = "0";
      }

      if (text == 'C') {
        _displayValue = "0";
        _firstOperand = 0;
        _operator = "";
        _waitForNewOperand = false;
      } else if (text == 'CE') {
        _displayValue = "0";
      } else if (text == '⌫') {
        if (_waitForNewOperand) return;
        if (_displayValue.length > 1) {
          _displayValue = _displayValue.substring(0, _displayValue.length - 1);
        } else {
          _displayValue = "0";
        }
      } else if (text == '+/-') {
        if (_displayValue != "0") {
          if (_displayValue.startsWith('-')) {
            _displayValue = _displayValue.substring(1);
          } else {
            _displayValue = '-$_displayValue';
          }
        }
      } else if (text == '%') {
        double val = double.parse(_displayValue);
        _displayValue = _formatResult(val / 100);
      } else if (text == '1/x') {
        double val = double.parse(_displayValue);
        _displayValue = val == 0 ? "Error" : _formatResult(1 / val);
      } else if (text == 'x²') {
        double val = double.parse(_displayValue);
        _displayValue = _formatResult(val * val);
      } else if (text == '²√x') {
        double val = double.parse(_displayValue);
        _displayValue = val < 0 ? "Error" : _formatResult(sqrt(val));
      } else if (text == '+' || text == '-' || text == '×' || text == '÷') {
        // If an operator is already active, calculate the intermediate result first
        if (_operator.isNotEmpty && !_waitForNewOperand) {
          _calculateResult();
        }
        _firstOperand = double.tryParse(_displayValue) ?? 0;
        _operator = text;
        _waitForNewOperand = true;
      } else if (text == '=') {
        _calculateResult();
        _operator = "";
        _waitForNewOperand = true; // Start fresh when a new number is typed
      } else if (text == '.') {
        if (_waitForNewOperand) {
          _displayValue = "0.";
          _waitForNewOperand = false;
        } else if (!_displayValue.contains('.')) {
          _displayValue += ".";
        }
      } else {
        // Numbers 0-9
        if (_waitForNewOperand || _displayValue == "0") {
          _displayValue = text;
          _waitForNewOperand = false;
        } else {
          _displayValue += text;
        }
      }
    });
  }

  void _calculateResult() {
    if (_operator.isEmpty) return;
    double secondOperand = double.tryParse(_displayValue) ?? 0;
    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstOperand + secondOperand;
        break;
      case '-':
        result = _firstOperand - secondOperand;
        break;
      case '×':
        result = _firstOperand * secondOperand;
        break;
      case '÷':
        if (secondOperand == 0) {
          _displayValue = "Error";
          return;
        }
        result = _firstOperand / secondOperand;
        break;
    }
    _displayValue = _formatResult(result);
  }

  // Removes trailing ".0" for whole numbers (e.g. 5.0 becomes 5)
  String _formatResult(double result) {
    String res = result.toString();
    if (res.endsWith(".0")) {
      res = res.substring(0, res.length - 2);
    }
    return res;
  }

  // --- UI CODE BELOW ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F3F3),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Row(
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
                maxLines: 1, // Prevent overflow
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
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

  Widget _buildMemoryBtn(String text) {
    return TextButton(
      onPressed: () {},
      child: Text(
        text,
        style: const TextStyle(color: Colors.black54, fontSize: 12),
      ),
    );
  }

  Widget _buildCalcButton(String text) {
    bool isEquals = text == '=';
    bool isNumber = RegExp(r'^[0-9]$').hasMatch(text) || text == '.';

    Color btnColor = isEquals
        ? const Color(0xFF005A9E)
        : (isNumber ? Colors.white : const Color(0xFFF9F9F9));

    Color textColor = isEquals ? Colors.white : Colors.black87;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: btnColor,
        foregroundColor: textColor,
        elevation: isEquals ? 2 : 0.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      onPressed: () => _onButtonPressed(text), // Trigger the new logic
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
