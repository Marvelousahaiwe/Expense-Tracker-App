import 'package:equatable/equatable.dart';
import '../../../../core/constants/sample_data.dart';
import '../data/models/transaction_model.dart';
import 'transaction_bloc.dart';

abstract class TransactionState extends Equatable {
  const TransactionState();

  @override
  List<Object?> get props => [];
}

class TransactionInitial extends TransactionState {
  const TransactionInitial();
}

class TransactionLoading extends TransactionState {
  const TransactionLoading();
}

class TransactionLoaded extends TransactionState {
  final List<Transaction> allTransactions;
  final List<Transaction> filteredTransactions;
  final String searchQuery;
  final String selectedCategory;

  const TransactionLoaded({
    required this.allTransactions,
    required this.filteredTransactions,
    this.searchQuery = '',
    this.selectedCategory = 'All',
  });

  /// Computes total spent (expenses) using TransactionBloc calculation logic
  double get totalSpent => TransactionBloc.calculateTotalSpent(filteredTransactions);

  /// Computes total income using TransactionBloc calculation logic
  double get totalIncome => TransactionBloc.calculateTotalIncome(filteredTransactions);

  /// Computes net balance (Income - Expense)
  double get netBalance => totalIncome - totalSpent;

  /// Total count of matching transactions in view
  int get transactionCount => filteredTransactions.length;

  /// Helper logic: finds a specific transaction by ID
  Transaction? getTransactionById(String id) {
    try {
      return allTransactions.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Helper logic: returns selectable expense categories for forms
  List<String> get selectableCategories {
    return SampleData.categories
        .where((c) => c != 'All' && c != 'Income')
        .toList();
  }

  TransactionLoaded copyWith({
    List<Transaction>? allTransactions,
    List<Transaction>? filteredTransactions,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return TransactionLoaded(
      allTransactions: allTransactions ?? this.allTransactions,
      filteredTransactions: filteredTransactions ?? this.filteredTransactions,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object?> get props => [
        allTransactions,
        filteredTransactions,
        searchQuery,
        selectedCategory,
      ];
}

class TransactionError extends TransactionState {
  final String message;

  const TransactionError(this.message);

  @override
  List<Object?> get props => [message];
}
