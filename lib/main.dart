import 'package:flutter/material.dart';

void main() => runApp(const CalculadoraApp());

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora',
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: const CalculadoraScreen(),
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  String _display = '0';
  String _storedValue = '';
  String _currentOperator = '';
  bool _isNewInput = true;

  // 🎨 Definición de botones (4 columnas x 5 filas)
  final List<String> _buttons = [
    'C', '÷', '×', '⌫',
    '7', '8', '9', '-',
    '4', '5', '6', '+',
    '1', '2', '3', '=',
    '0', '.', '', ''
  ];

  void _onButtonPressed(String value) {
    if (value == 'C') {
      _display = '0';
      _storedValue = '';
      _currentOperator = '';
      _isNewInput = true;
    } else if (value == '⌫') {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
      }
    } else if (value == '=') {
      if (_storedValue.isNotEmpty && _currentOperator.isNotEmpty) {
        _display = _calculate(_storedValue, _currentOperator, _display);
        _storedValue = '';
        _currentOperator = '';
        _isNewInput = true;
      }
    } else if (['+', '-', '×', '÷'].contains(value)) {
      if (_storedValue.isNotEmpty && !_isNewInput) {
        _display = _calculate(_storedValue, _currentOperator, _display);
      }
      _storedValue = _display;
      _currentOperator = value;
      _isNewInput = true;
    } else {
      // Números y punto decimal
      if (_isNewInput) {
        _display = value == '.' ? '0.' : value;
        _isNewInput = false;
      } else {
        if (value == '.' && _display.contains('.')) return;
        _display += value;
      }
    }
    setState(() {});
  }

  String _calculate(String a, String op, String b) {
    double num1 = double.tryParse(a) ?? 0;
    double num2 = double.tryParse(b) ?? 0;
    double result = 0;

    switch (op) {
      case '+': result = num1 + num2; break;
      case '-': result = num1 - num2; break;
      case '×': result = num1 * num2; break;
      case '÷':
        if (num2 == 0) return 'Error';
        result = num1 / num2;
        break;
    }

    // Formato limpio: sin decimales innecesarios
    return result % 1 == 0 ? result.toInt().toString() : result.toString();
  }

  Color _getButtonColor(String value) {
    if (value == 'C') return Colors.redAccent;
    if (['÷', '×', '-', '+', '='].contains(value)) return Colors.orange;
    if (value == '⌫') return Colors.grey[800]!;
    return Colors.grey[900]!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 📟 PANTALLA
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _display,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
            ),
            // 🔢 BOTONES
            Expanded(
              flex: 4,
              child: GridView.count(
                crossAxisCount: 4,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                children: _buttons.where((b) => b.isNotEmpty).map((btn) {
                  return Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: ElevatedButton(
                      onPressed: () => _onButtonPressed(btn),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _getButtonColor(btn),
                        foregroundColor: Colors.white,
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(20),
                      ),
                      child: Text(
                        btn,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}