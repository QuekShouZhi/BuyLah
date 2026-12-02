import 'package:equatable/equatable.dart';

/// The current price of a product at one store.
class StorePrice extends Equatable {
  final String storeName;
  final double price;

  const StorePrice(this.storeName, this.price);

  @override
  List<Object?> get props => [storeName, price];
}
