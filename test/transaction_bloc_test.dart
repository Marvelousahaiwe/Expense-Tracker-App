import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker/features/transactions/bloc/transaction_bloc.dart';
import 'package:expense_tracker/features/transactions/bloc/transaction_event.dart';
import 'package:expense_tracker/features/transactions/bloc/transaction_state.dart';
import 'package:expense_tracker/features/transactions/data/models/transaction_model.dart';
import 'package:expense_tracker/features/transactions/data/repositories/transaction_repository.dart';

void main() {
  group('TransactionBloc Unit Tests', () {
    late LocalTransactionRepository repository;
    late TransactionBloc bloc;

    setUp(() {
      repository = LocalTransactionRepository();
      bloc = TransactionBloc(repository: repository);
    });

    tearDown(() {
      bloc.close();
    });

    test('Initial state is TransactionInitial', () {
      expect(bloc.state, isA<TransactionInitial>());
    });

    test('LoadTransactions loads sample transactions and emits TransactionLoaded', () async {
      bloc.add(const LoadTransactions());

      await expectLater(
        bloc.stream,
        emitsInOrder([
          isA<TransactionLoading>(),
          isA<TransactionLoaded>(),
        ]),
      );

      final state = bloc.state as TransactionLoaded;
      expect(state.allTransactions.isNotEmpty, true);
      expect(state.filteredTransactions.length, equals(state.allTransactions.length));
    });

    test('SearchTransactions filters transactions by merchant name', () async {
      bloc.add(const LoadTransactions());
      await bloc.stream.firstWhere((s) => s is TransactionLoaded);

      bloc.add(const SearchTransactions('Whole Foods'));
      await expectLater(
        bloc.stream,
        emitsThrough(isA<TransactionLoaded>()),
      );

      final state = bloc.state as TransactionLoaded;
      expect(state.searchQuery, equals('Whole Foods'));
      expect(state.filteredTransactions.every((t) => t.merchant.contains('Whole Foods')), true);
    });

    test('FilterByCategory filters transactions by selected category', () async {
      bloc.add(const LoadTransactions());
      await bloc.stream.firstWhere((s) => s is TransactionLoaded);

      bloc.add(const FilterByCategory('Groceries'));
      await expectLater(
        bloc.stream,
        emitsThrough(isA<TransactionLoaded>()),
      );

      final state = bloc.state as TransactionLoaded;
      expect(state.selectedCategory, equals('Groceries'));
      expect(state.filteredTransactions.every((t) => t.category == 'Groceries'), true);
    });

    test('AddTransactionEvent inserts new transaction and updates state', () async {
      bloc.add(const LoadTransactions());
      await bloc.stream.firstWhere((s) => s is TransactionLoaded);

      final initialCount = (bloc.state as TransactionLoaded).allTransactions.length;

      const newTx = Transaction(
        id: 'test_id_999',
        amount: -99.99,
        merchant: 'Test Store',
        category: 'Shopping',
        date: '2024-02-15',
      );

      bloc.add(const AddTransactionEvent(newTx));
      await expectLater(
        bloc.stream,
        emitsThrough(isA<TransactionLoaded>()),
      );

      final state = bloc.state as TransactionLoaded;
      expect(state.allTransactions.length, equals(initialCount + 1));
      expect(state.allTransactions.first.id, equals('test_id_999'));
    });
  });
}
