import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/card_state.dart';
import '../domain/card.dart' as wallet_card;
import '../ui/localizations.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardState = Provider.of<CardState>(context);
    final localizations = AppLocalizations.of(context);

    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: cardState.categories.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            // "All" category
            return GestureDetector(
              onTap: () => cardState.selectCategory('all'),
              child: Container(
                width: 100,
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: cardState.selectedCategory == 'all'
                      ? Theme.of(context).primaryColor
                      : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: cardState.selectedCategory == 'all'
                            ? Colors.white.withValues(alpha: 51) // 0.2 * 255 = 51
                            : Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.credit_card,
                        color: cardState.selectedCategory == 'all'
                            ? Colors.white
                            : Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      localizations.all,
                      style: TextStyle(
                        fontSize: 12,
                        color: cardState.selectedCategory == 'all'
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final category = cardState.categories[index - 1];
          final isSelected = cardState.selectedCategory == category.name;

          return GestureDetector(
            onTap: () => cardState.selectCategory(category.name),
            child: Container(
              width: 100,
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white.withValues(alpha: 51) // 0.2 * 255 = 51
                          : Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _getCategoryIcon(category),
                      color: isSelected ? Colors.white : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getCategoryName(category, localizations),
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getCategoryIcon(wallet_card.CardCategory category) {
    switch (category) {
      case wallet_card.CardCategory.school:
        return Icons.school;
      case wallet_card.CardCategory.work:
        return Icons.work;
      case wallet_card.CardCategory.bank:
        return Icons.account_balance;
    }
  }

  String _getCategoryName(
      wallet_card.CardCategory category, AppLocalizations localizations) {
    switch (category) {
      case wallet_card.CardCategory.school:
        return localizations.school;
      case wallet_card.CardCategory.work:
        return localizations.work;
      case wallet_card.CardCategory.bank:
        return localizations.bank;
    }
  }
}