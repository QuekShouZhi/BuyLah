part of 'item_category_bloc.dart';

abstract class ItemCategoryEvent extends Equatable {
  const ItemCategoryEvent();

  @override
  List<Object?> get props => [];
}

/// Load freshness alerts. Category totals come from DashboardBloc.
class ItemCategoryStarted extends ItemCategoryEvent {
  const ItemCategoryStarted();
}
