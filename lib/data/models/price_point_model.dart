import 'package:cryptovision_dashboard/domain/entities/price_point.dart';

class PricePointModel extends PricePoint {
  PricePointModel({required super.timestamp, required super.price});

  factory PricePointModel.fromRawList(List<dynamic> raw) {
    return PricePointModel(
      timestamp: DateTime.fromMillisecondsSinceEpoch(raw[0] as int),
      price: (raw[1] as num).toDouble(),
    );
  }
}
