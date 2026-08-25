import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../bloc/transaction_bloc.dart';
import '../../bloc/transaction_event.dart';
import '../../bloc/transaction_state.dart';
import '../widgets/category_filter_chips.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

class TransactionListPage extends StatefulWidget {
  const TransactionListPage({super.key});

  @override
  State<TransactionListPage> createState() => _TransactionListPageState();
}

class _TransactionListPageState extends State<TransactionListPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Expense Tracker',
              style: AppTextStyles.appBarTitle,
            ),
            Text(
              'Overview & Activity',
              style: AppTextStyles.appBarSubtitle,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            tooltip: 'Add Transaction',
            onPressed: () => context.push('/add'),
          ),
        ],
      ),
      body: BlocConsumer<TransactionBloc, TransactionState>(
        listener: (context, state) {
          if (state is TransactionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.expense,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is TransactionLoading || state is TransactionInitial) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (state is TransactionError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline_rounded,
                      size: 64,
                      color: AppColors.expense,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Oops! Something went wrong',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.tileSubtitle,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<TransactionBloc>().add(const LoadTransactions());
                      },
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is TransactionLoaded) {
            final transactions = state.filteredTransactions;

            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () async {
                context.read<TransactionBloc>().add(const RefreshTransactions());
              },
              child: CustomScrollView(
                slivers: [
                  // Top Summary Card
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                      child: SummaryCard(
                        totalSpent: state.totalSpent,
                        totalIncome: state.totalIncome,
                        transactionCount: state.transactionCount,
                      ),
                    ),
                  ),

                  // Search Bar
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          context.read<TransactionBloc>().add(SearchTransactions(value));
                        },
                        decoration: InputDecoration(
                          hintText: 'Search merchant or category...',
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: AppColors.textMuted,
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(
                                    Icons.clear_rounded,
                                    color: AppColors.textMuted,
                                  ),
                                  onPressed: () {
                                    _searchController.clear();
                                    context
                                        .read<TransactionBloc>()
                                        .add(const SearchTransactions(''));
                                  },
                                )
                              : null,
                        ),
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 16)),

                  // Category Filter Chips
                  SliverToBoxAdapter(
                    child: CategoryFilterChips(
                      selectedCategory: state.selectedCategory,
                      onCategorySelected: (category) {
                        context
                            .read<TransactionBloc>()
                            .add(FilterByCategory(category));
                      },
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 16)),

                  // Transactions List Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            state.selectedCategory == 'All'
                                ? 'Recent Transactions'
                                : '${state.selectedCategory} Transactions',
                            style: AppTextStyles.sectionTitle,
                          ),
                          Text(
                            '${transactions.length} found',
                            style: AppTextStyles.tileSubtitle,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Transactions List or Empty View
                  if (transactions.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryLight,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.receipt_long_outlined,
                                  size: 48,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'No transactions found',
                                style: AppTextStyles.emptyTitle,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                state.searchQuery.isNotEmpty
                                    ? 'No results matching "${state.searchQuery}"'
                                    : 'No transactions listed under ${state.selectedCategory}.',
                                textAlign: TextAlign.center,
                                style: AppTextStyles.tileSubtitle,
                              ),
                              const SizedBox(height: 20),
                              OutlinedButton.icon(
                                onPressed: () {
                                  _searchController.clear();
                                  context.read<TransactionBloc>().add(const SearchTransactions(''));
                                  context.read<TransactionBloc>().add(const FilterByCategory('All'));
                                },
                                icon: const Icon(Icons.filter_alt_off_rounded),
                                label: const Text('Reset Filters'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final transaction = transactions[index];
                          return TransactionTile(
                            transaction: transaction,
                            onTap: () {
                              context.push('/transaction/${transaction.id}');
                            },
                          );
                        },
                        childCount: transactions.length,
                      ),
                    ),

                  const SliverToBoxAdapter(child: SizedBox(height: 80)),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/add'),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add Expense',
          style: AppTextStyles.buttonText,
        ),
      ),
    );
  }
}
