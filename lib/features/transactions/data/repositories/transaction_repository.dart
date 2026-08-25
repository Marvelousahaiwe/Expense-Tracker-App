import '../models/transaction_model.dart';
import '../../../../core/constants/sample_data.dart';

abstract class TransactionRepository {
  Future<List<Transaction>> fetchTransactions();
  Future<Transaction?> getTransactionById(String id);
  Future<void> addTransaction(Transaction transaction);
  Future<void> deleteTransaction(String id);
}

class LocalTransactionRepository implements TransactionRepository {
  final List<Transaction> _transactions = [];
  bool _isInitialized = false;

  LocalTransactionRepository() {
    _init();
  }

  void _init() {
    if (!_isInitialized) {
      _transactions.addAll(
        SampleData.rawTransactions.map((json) => Transaction.fromJson(json)),
      );
      _isInitialized = true;
    }
  }

  @override
  Future<List<Transaction>> fetchTransactions() async {
    // Simulate short network / database latency for realistic UX
    await Future.delayed(const Duration(milliseconds: 300));
    return List.unmodifiable(_transactions);
  }

  @override
  Future<Transaction?> getTransactionById(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return _transactions.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> addTransaction(Transaction transaction) async {
    await Future.delayed(const Duration(milliseconds: 200));
    // Insert at top of list so newest transaction appears first
    _transactions.insert(0, transaction);
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _transactions.removeWhere((t) => t.id == id);
  }
}
