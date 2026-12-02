import 'package:equatable/equatable.dart';

/// One point on a product's price history line (e.g. month label + price).
class PricePoint extends Equatable {
  final String label;
  final double price;

  const PricePoint(this.label, this.price);

  @override
  List<Object?> get props => [label, price];
}
