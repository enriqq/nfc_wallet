import 'package:flutter/material.dart';

class Transaction {
  final String id;
  final String merchant;
  final double amount;
  final DateTime date;
  final String cardLast4;
  final IconData icon;
  final Color color;
  final String cardId;

  Transaction({
    required this.id,
    required this.merchant,
    required this.amount,
    required this.date,
    required this.cardLast4,
    required this.icon,
    required this.color,
    required this.cardId,
  });
}

class HistoryState extends ChangeNotifier {
  final List<Transaction> _transactions = [
    // Transacciones más antiguas para Visa Premium (últimos 4: 1234)
    Transaction(
      id: '25',
      merchant: 'Nike Store',
      amount: -1599.99,
      date: DateTime.now().subtract(const Duration(days: 180)),
      cardLast4: '1234',
      icon: Icons.shopping_bag,
      color: Colors.black,
      cardId: '1',
    ),
    Transaction(
      id: '24',
      merchant: 'Best Buy',
      amount: -899.99,
      date: DateTime.now().subtract(const Duration(days: 150)),
      cardLast4: '1234',
      icon: Icons.tv,
      color: Colors.blue,
      cardId: '1',
    ),
    Transaction(
      id: '23',
      merchant: 'Apple Music Annual',
      amount: -99.99,
      date: DateTime.now().subtract(const Duration(days: 120)),
      cardLast4: '1234',
      icon: Icons.music_note,
      color: Colors.pink,
      cardId: '1',
    ),

    // Transacciones más antiguas para Mastercard Gold (últimos 4: 5678)
    Transaction(
      id: '22',
      merchant: 'Coursera Plus',
      amount: -399.00,
      date: DateTime.now().subtract(const Duration(days: 160)),
      cardLast4: '5678',
      icon: Icons.school,
      color: Colors.blue,
      cardId: '2',
    ),
    Transaction(
      id: '21',
      merchant: 'Adobe Creative Cloud',
      amount: -52.99,
      date: DateTime.now().subtract(const Duration(days: 140)),
      cardLast4: '5678',
      icon: Icons.brush,
      color: Colors.red,
      cardId: '2',
    ),

    // Transacciones más antiguas para Tarjeta Escolar (últimos 4: 9012)
    Transaction(
      id: '20',
      merchant: 'Librería Universitaria',
      amount: -250.00,
      date: DateTime.now().subtract(const Duration(days: 170)),
      cardLast4: '9012',
      icon: Icons.book,
      color: Colors.green,
      cardId: '3',
    ),
    Transaction(
      id: '19',
      merchant: 'Laboratorio de Ciencias',
      amount: -180.00,
      date: DateTime.now().subtract(const Duration(days: 130)),
      cardLast4: '9012',
      icon: Icons.science,
      color: Colors.orange,
      cardId: '3',
    ),

    // Transacciones más antiguas para Tarjeta Corporativa (últimos 4: 4321)
    Transaction(
      id: '18',
      merchant: 'Conferencia Tech 2025',
      amount: -1500.00,
      date: DateTime.now().subtract(const Duration(days: 190)),
      cardLast4: '4321',
      icon: Icons.event,
      color: Colors.indigo,
      cardId: '4',
    ),
    Transaction(
      id: '17',
      merchant: 'Dell Enterprise',
      amount: -2999.99,
      date: DateTime.now().subtract(const Duration(days: 145)),
      cardLast4: '4321',
      icon: Icons.computer,
      color: Colors.grey,
      cardId: '4',
    ),

    // Transacciones recientes para Visa Premium (últimos 4: 1234)
    Transaction(
      id: '1',
      merchant: 'Apple Store',
      amount: -1299.99,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      cardLast4: '1234',
      icon: Icons.phone_iphone,
      color: Colors.grey,
      cardId: '1',
    ),
    Transaction(
      id: '2',
      merchant: 'Restaurante Luxury',
      amount: -458.75,
      date: DateTime.now().subtract(const Duration(days: 3)),
      cardLast4: '1234',
      icon: Icons.restaurant,
      color: Colors.deepPurple,
      cardId: '1',
    ),
    Transaction(
      id: '3',
      merchant: 'Louis Vuitton',
      amount: -2150.00,
      date: DateTime.now().subtract(const Duration(days: 15)),
      cardLast4: '1234',
      icon: Icons.shopping_bag,
      color: Colors.brown,
      cardId: '1',
    ),

    // Transacciones para Mastercard Gold (últimos 4: 5678)
    Transaction(
      id: '4',
      merchant: 'Amazon.com',
      amount: -299.99,
      date: DateTime.now().subtract(const Duration(days: 1)),
      cardLast4: '5678',
      icon: Icons.shopping_cart,
      color: Colors.blue,
      cardId: '2',
    ),
    Transaction(
      id: '5',
      merchant: 'Spotify Premium',
      amount: -9.99,
      date: DateTime.now().subtract(const Duration(days: 7)),
      cardLast4: '5678',
      icon: Icons.music_note,
      color: Colors.green,
      cardId: '2',
    ),
    Transaction(
      id: '6',
      merchant: 'Steam Games',
      amount: -59.99,
      date: DateTime.now().subtract(const Duration(days: 20)),
      cardLast4: '5678',
      icon: Icons.games,
      color: Colors.indigo,
      cardId: '2',
    ),

    // Transacciones para Tarjeta Escolar (últimos 4: 9012)
    Transaction(
      id: '7',
      merchant: 'Cafetería Universidad',
      amount: -5.50,
      date: DateTime.now().subtract(const Duration(days: 1)),
      cardLast4: '9012',
      icon: Icons.local_cafe,
      color: Colors.brown,
      cardId: '3',
    ),
    Transaction(
      id: '8',
      merchant: 'Transporte Estudiantil',
      amount: -30.00,
      date: DateTime.now().subtract(const Duration(days: 5)),
      cardLast4: '9012',
      icon: Icons.directions_bus,
      color: Colors.amber,
      cardId: '3',
    ),
    Transaction(
      id: '9',
      merchant: 'Biblioteca Central',
      amount: -12.50,
      date: DateTime.now().subtract(const Duration(days: 25)),
      cardLast4: '9012',
      icon: Icons.library_books,
      color: Colors.teal,
      cardId: '3',
    ),

    // Transacciones para Tarjeta Corporativa (últimos 4: 4321)
    Transaction(
      id: '10',
      merchant: 'Hilton Hotels',
      amount: -2890.00,
      date: DateTime.now().subtract(const Duration(days: 2)),
      cardLast4: '4321',
      icon: Icons.hotel,
      color: Colors.blue,
      cardId: '4',
    ),
    Transaction(
      id: '11',
      merchant: 'American Airlines',
      amount: -1750.00,
      date: DateTime.now().subtract(const Duration(days: 4)),
      cardLast4: '4321',
      icon: Icons.flight,
      color: Colors.red,
      cardId: '4',
    ),
    Transaction(
      id: '12',
      merchant: 'WeWork Office',
      amount: -500.00,
      date: DateTime.now().subtract(const Duration(days: 15)),
      cardLast4: '4321',
      icon: Icons.business,
      color: Colors.purple,
      cardId: '4',
    ),
  ];
  DateTime? _startDate;
  DateTime? _endDate;
  String? _selectedCardId;

  List<Transaction> get filteredTransactions {
    return _transactions.where((transaction) {
      if (_selectedCardId != null && transaction.cardId != _selectedCardId) {
        return false;
      }
      if (_startDate != null && transaction.date.isBefore(_startDate!)) {
        return false;
      }
      if (_endDate != null && transaction.date.isAfter(_endDate!)) {
        return false;
      }
      return true;
    }).toList();
  }

  void setDateRange(DateTime? start, DateTime? end) {
    _startDate = start;
    _endDate = end;
    notifyListeners();
  }

  void filterByPeriod(String period) {
    DateTime now = DateTime.now();
    switch (period) {
      case 'week':
        // Inicio de la semana actual (lunes)
        _startDate = now.subtract(Duration(days: now.weekday - 1));
        _endDate = now;
        break;
      case 'month':
        // Inicio del mes actual
        _startDate = DateTime(now.year, now.month, 1);
        _endDate = now;
        break;
      case 'year':
        // Inicio del año actual
        _startDate = DateTime(now.year, 1, 1);
        _endDate = now;
        break;
      default:
        // Limpiar filtros
        _startDate = null;
        _endDate = null;
    }
    notifyListeners();
  }

  void setSelectedCard(String? cardId) {
    _selectedCardId = cardId;
    notifyListeners();
  }

  void addTransaction(Transaction transaction) {
    _transactions.add(transaction);
    notifyListeners();
  }

  double get totalAmount {
    return filteredTransactions.fold(0, (sum, item) => sum + item.amount);
  }

  int get transactionCount => filteredTransactions.length;

  double get averageAmount {
    if (filteredTransactions.isEmpty) return 0;
    return totalAmount / filteredTransactions.length;
  }
}
