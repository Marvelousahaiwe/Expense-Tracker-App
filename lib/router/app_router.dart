import 'package:go_router/go_router.dart';
import '../features/transactions/presentation/pages/add_transaction_page.dart';
import '../features/transactions/presentation/pages/transaction_detail_page.dart';
import '../features/transactions/presentation/pages/transaction_list_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'transactions',
      builder: (context, state) => const TransactionListPage(),
      routes: [
        GoRoute(
          path: 'transaction/:id',
          name: 'transactionDetail',
          builder: (context, state) {
            final id = state.pathParameters['id'] ?? '';
            return TransactionDetailPage(transactionId: id);
          },
        ),
        GoRoute(
          path: 'add',
          name: 'addTransaction',
          builder: (context, state) => const AddTransactionPage(),
        ),
      ],
    ),
  ],
);
