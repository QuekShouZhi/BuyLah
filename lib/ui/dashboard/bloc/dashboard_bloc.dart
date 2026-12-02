import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/grocery_repository.dart';
import '../../../domain/models/grocery_category.dart';
import '../../../domain/models/grocery_transaction.dart';
import '../../../domain/models/monthly_spend_point.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GroceryRepository _repository;

  DashboardBloc({required this._repository}) : super(const DashboardState()) {
    on<DashboardStarted>(_onStarted);
    on<DashboardCategoryFilterChanged>(_onCategoryFilterChanged);
    on<DashboardManualSpendingAdded>(_onManualSpendingAdded);
    on<DashboardReceiptAdded>(_onReceiptAdded);
    on<DashboardMonthlyBudgetUpdated>(_onMonthlyBudgetUpdated);
  }

  Future<void> _onStarted(DashboardStarted event, Emitter<DashboardState> emit) async {
    emit(state.copyWith(status: DashboardStatus.loading));
    final monthlyBudget = await _repository.getMonthlyBudget();
    final categories = await _repository.getCategories();
    final transactions = await _repository.getTransactions();
    final trend = await _repository.getSixMonthTrend();
    emit(state.copyWith(
      status: DashboardStatus.loaded,
      monthlyBudget: monthlyBudget,
      categories: categories,
      transactions: transactions,
      sixMonthTrend: trend,
    ));
  }

  void _onMonthlyBudgetUpdated(
    DashboardMonthlyBudgetUpdated event,
    Emitter<DashboardState> emit,
  ) {
    if (event.amount <= 0) return;
    emit(state.copyWith(monthlyBudget: event.amount));
  }

  void _onCategoryFilterChanged(
    DashboardCategoryFilterChanged event,
    Emitter<DashboardState> emit,
  ) {
    // Tapping the active category again (or passing null) clears the filter.
    if (event.categoryId == null || event.categoryId == state.selectedCategoryId) {
      emit(state.copyWith(clearFilter: true));
    } else {
      emit(state.copyWith(selectedCategoryId: event.categoryId));
    }
  }

  void _onManualSpendingAdded(
    DashboardManualSpendingAdded event,
    Emitter<DashboardState> emit,
  ) {
    final transaction = GroceryTransaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: event.description.isEmpty ? 'Cash Purchase' : event.description,
      storeName: 'Cash / No Receipt',
      dateLabel: 'Just now',
      amount: event.amount,
      categoryId: event.categoryId,
      source: 'manual_cash',
    );
    emit(_recordSpending(transaction, {event.categoryId: event.amount}));
  }

  void _onReceiptAdded(DashboardReceiptAdded event, Emitter<DashboardState> emit) {
    var receiptTotal = 0.0;
    var topCategoryId = state.categories.isEmpty ? '' : state.categories.first.id;
    var topCategoryValue = -1.0;

    event.categoryBreakdown.forEach((categoryId, amount) {
      receiptTotal += amount;
      if (amount > topCategoryValue) {
        topCategoryValue = amount;
        topCategoryId = categoryId;
      }
    });

    final transaction = GroceryTransaction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: '${event.storeName} Receipt',
      storeName: event.storeName,
      dateLabel: 'Just now',
      amount: receiptTotal,
      categoryId: topCategoryId,
      source: 'receipt_ocr',
    );
    emit(_recordSpending(transaction, event.categoryBreakdown));
  }

  /// Adds [transaction], bumps each category total, and refreshes the current month bar.
  DashboardState _recordSpending(
    GroceryTransaction transaction,
    Map<String, double> amountByCategory,
  ) {
    final updatedCategories = state.categories.map((category) {
      final added = amountByCategory[category.id] ?? 0.0;
      if (added <= 0) return category;
      return category.copyWith(
        amount: category.amount + added,
        itemCount: category.itemCount + 1,
      );
    }).toList();

    final updatedTrend = List<MonthlySpendPoint>.from(state.sixMonthTrend);
    if (updatedTrend.isNotEmpty) {
      final newTotal = updatedCategories.fold(0.0, (sum, c) => sum + c.amount);
      updatedTrend[updatedTrend.length - 1] =
          MonthlySpendPoint(updatedTrend.last.monthLabel, newTotal);
    }

    return state.copyWith(
      categories: updatedCategories,
      transactions: [transaction, ...state.transactions],
      sixMonthTrend: updatedTrend,
    );
  }
}
