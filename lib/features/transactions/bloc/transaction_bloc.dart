import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/transaction_model.dart';
import '../data/repositories/transaction_repository.dart';
import 'transaction_event.dart';
import 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepository repository;

  TransactionBloc({required this.repository}) : super(const TransactionInitial()) {
    on<LoadTransactions>(_onLoadTransactions);
    on<RefreshTransactions>(_onRefreshTransactions);
    on<SearchTransactions>(_onSearchTransactions);
    on<FilterByCategory>(_onFilterByCategory);
    on<AddTransactionEvent>(_onAddTransaction);
    on<DeleteTransactionEvent>(_onDeleteTransaction);
  }

  Future<void> _onLoadTransactions(
    LoadTransactions event,
    Emitter<TransactionState> emit,
  ) async {
    emit(const TransactionLoading());
    try {
      final transactions = await repository.fetchTransactions();
      final filtered = _applyFilterAndSearch(transactions, '', 'All');
      emit(TransactionLoaded(
        allTransactions: transactions,
        filteredTransactions: filtered,
        searchQuery: '',
        selectedCategory: 'All',
      ));
    } catch (e) {
      emit(TransactionError('Failed to load transactions: ${e.toString()}'));
    }
  }

  Future<void> _onRefreshTransactions(
    RefreshTransactions event,
    Emitter<TransactionState> emit,
  ) async {
    final currentState = state;
    String currentQuery = '';
    String currentCategory = 'All';

    if (currentState is TransactionLoaded) {
      currentQuery = currentState.searchQuery;
      currentCategory = currentState.selectedCategory;
    }

    try {
      final transactions = await repository.fetchTransactions();
      final filtered = _applyFilterAndSearch(transactions, currentQuery, currentCategory);
      emit(TransactionLoaded(
        allTransactions: transactions,
        filteredTransactions: filtered,
        searchQuery: currentQuery,
        selectedCategory: currentCategory,
      ));
    } catch (e) {
      emit(TransactionError('Failed to refresh transactions: ${e.toString()}'));
    }
  }

  void _onSearchTransactions(
    SearchTransactions event,
    Emitter<TransactionState> emit,
  ) {
    if (state is TransactionLoaded) {
      final currentState = state as TransactionLoaded;
      final query = event.query.trim();
      final filtered = _applyFilterAndSearch(
        currentState.allTransactions,
        query,
        currentState.selectedCategory,
      );
      emit(currentState.copyWith(
        searchQuery: query,
        filteredTransactions: filtered,
      ));
    }
  }

  void _onFilterByCategory(
    FilterByCategory event,
    Emitter<TransactionState> emit,
  ) {
    if (state is TransactionLoaded) {
      final currentState = state as TransactionLoaded;
      final category = event.category;
      final filtered = _applyFilterAndSearch(
        currentState.allTransactions,
        currentState.searchQuery,
        category,
      );
      emit(currentState.copyWith(
        selectedCategory: category,
        filteredTransactions: filtered,
      ));
    }
  }

  Future<void> _onAddTransaction(
    AddTransactionEvent event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await repository.addTransaction(event.transaction);
      final transactions = await repository.fetchTransactions();

      String currentQuery = '';
      String currentCategory = 'All';

      if (state is TransactionLoaded) {
        final currentState = state as TransactionLoaded;
        currentQuery = currentState.searchQuery;
        currentCategory = currentState.selectedCategory;
      }

      final filtered = _applyFilterAndSearch(transactions, currentQuery, currentCategory);
      emit(TransactionLoaded(
        allTransactions: transactions,
        filteredTransactions: filtered,
        searchQuery: currentQuery,
        selectedCategory: currentCategory,
      ));
    } catch (e) {
      emit(TransactionError('Failed to add transaction: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteTransaction(
    DeleteTransactionEvent event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await repository.deleteTransaction(event.id);
      final transactions = await repository.fetchTransactions();

      String currentQuery = '';
      String currentCategory = 'All';

      if (state is TransactionLoaded) {
        final currentState = state as TransactionLoaded;
        currentQuery = currentState.searchQuery;
        currentCategory = currentState.selectedCategory;
      }

      final filtered = _applyFilterAndSearch(transactions, currentQuery, currentCategory);
      emit(TransactionLoaded(
        allTransactions: transactions,
        filteredTransactions: filtered,
        searchQuery: currentQuery,
        selectedCategory: currentCategory,
      ));
    } catch (e) {
      emit(TransactionError('Failed to delete transaction: ${e.toString()}'));
    }
  }

  List<Transaction> _applyFilterAndSearch(
    List<Transaction> transactions,
    String query,
    String category,
  ) {
    return transactions.where((t) {
      final matchesCategory = category == 'All' ||
          t.category.toLowerCase() == category.toLowerCase();
      final matchesSearch = query.isEmpty ||
          t.merchant.toLowerCase().contains(query.toLowerCase()) ||
          t.category.toLowerCase().contains(query.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  /// Computes total spent (expenses) for a list of transactions
  static double calculateTotalSpent(List<Transaction> transactions) {
    return transactions
        .where((t) => t.isExpense)
        .fold(0.0, (sum, t) => sum + t.amount.abs());
  }

  /// Computes total income for a list of transactions
  static double calculateTotalIncome(List<Transaction> transactions) {
    return transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }
}
