import 'package:flutter/material.dart';

void main() => runApp(const CalculadoraApp());

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Web',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F13),
      ),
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

  final List<String> _buttons = [
    'C', '÷', '×', '⌫',
    '7', '8', '9', '-',
    '4', '5', '6', '+',
    '1', '2', '3', '=',
    '0', '.', '', ''
  ];

  void _onButtonPressed(String value) {
    if (value == 'C') {
      _display = '0'; _storedValue = ''; _currentOperator = ''; _isNewInput = true;
    } else if (value == '⌫') {
      _display = _display.length > 1 ? _display.substring(0, _display.length - 1) : '0';
    } else if (value == '=') {
      if (_storedValue.isNotEmpty && _currentOperator.isNotEmpty) {
        _display = _calculate(_storedValue, _currentOperator, _display);
        _storedValue = ''; _currentOperator = ''; _isNewInput = true;
      }
    } else if (['+', '-', '×', '÷'].contains(value)) {
      if (_storedValue.isNotEmpty && !_isNewInput) {
        _display = _calculate(_storedValue, _currentOperator, _display);
      }
      _storedValue = _display;
      _currentOperator = value;
      _isNewInput = true;
    } else {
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
    double n1 = double.tryParse(a) ?? 0;
    double n2 = double.tryParse(b) ?? 0;
    double res = 0;
    switch (op) {
      case '+': res = n1 + n2; break;
      case '-': res = n1 - n2; break;
      case '×': res = n1 * n2; break;
      case '÷': if (n2 == 0) return 'Error'; res = n1 / n2; break;
    }
    return res % 1 == 0 ? res.toInt().toString() : res.toString();
  }

  Color _getButtonColor(String v) {
    if (v == 'C') return const Color(0xFFEF4444);
    if (['÷', '×', '-', '+', '='].contains(v)) return const Color(0xFFF59E0B);
    if (v == '⌫') return const Color(0xFF374151);
    return const Color(0xFF1F2937);
  }

  @override
  Widget build(BuildContext context) {
    // 🖥️ Diseño centrado tipo "App de escritorio" para 1080p
    return Scaffold(
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 360, maxHeight: 620),
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF18181B),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Column(
            children: [
              // 📟 PANTALLA
              Expanded(
                flex: 2,
                child: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _display,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
              ),
              // 🔢 BOTONES
              Expanded(
                flex: 5,
                child: GridView.count(
                  crossAxisCount: 4,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  padding: const EdgeInsets.all(12),
                  children: _buttons.where((b) => b.isNotEmpty).map((btn) {
                    return ElevatedButton(
                      onPressed: () => _onButtonPressed(btn),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _getButtonColor(btn),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 2,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                      ),
                      child: Text(
                        btn,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}