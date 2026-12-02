part of 'item_category_bloc.dart';

enum ItemCategoryStatus { initial, loading, loaded }

class ItemCategoryState extends Equatable {
  final ItemCategoryStatus status;
  final List<FreshnessAlert> freshnessAlerts;

  const ItemCategoryState({
    this.status = ItemCategoryStatus.initial,
    this.freshnessAlerts = const [],
  });

  ItemCategoryState copyWith({
    ItemCategoryStatus? status,
    List<FreshnessAlert>? freshnessAlerts,
  }) {
    return ItemCategoryState(
      status: status ?? this.status,
      freshnessAlerts: freshnessAlerts ?? this.freshnessAlerts,
    );
  }

  @override
  List<Object?> get props => [status, freshnessAlerts];
}
