import 'package:flutter/material.dart';
import '../domain/card.dart' as wallet_card;

class CardState extends ChangeNotifier {
  final List<wallet_card.Card> _cards = [
    wallet_card.Card(
      id: '1',
      number: '4532789612347846',
      category: 'bank',
      name: 'Visa Premium',
      type: 'visa',
      expiryDate: DateTime(2027, 12),
    ),
    wallet_card.Card(
      id: '2',
      number: '6555543298765432',
      category: 'bank',
      name: 'Mastercard Platinum',
      type: 'mastercard',
      expiryDate: DateTime(2026, 8),
    ),
    wallet_card.Card(
      id: '3',
      number: '4789123456789012',
      category: 'school',
      name: 'Tarjeta Escolar',
      type: 'visa',
      expiryDate: DateTime(2025, 12),
    ),
    wallet_card.Card(
      id: '4',
      number: '5189123456781149',
      category: 'work',
      name: 'Tarjeta Corporativa',
      type: 'mastercard',
      expiryDate: DateTime(2026, 3),
    ),
  ];
  String _selectedCategory = 'all';
  final List<wallet_card.CardCategory> categories =
      wallet_card.CardCategory.values;

  List<wallet_card.Card> get cards {
    if (_selectedCategory == 'all') {
      return _cards;
    }
    return _cards.where((card) => card.category == _selectedCategory).toList();
  }

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void addCard(wallet_card.Card card) {
    _cards.add(card);
    notifyListeners();
  }

  void removeCard(String id) {
    _cards.removeWhere((card) => card.id == id);
    notifyListeners();
  }
}
