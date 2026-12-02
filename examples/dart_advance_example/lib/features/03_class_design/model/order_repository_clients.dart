import 'package:dart_advance_example/features/03_class_design/model/order_repository.dart';

/// Sipariş detay ekranında müşteri adını API'den getiren repository.
/// Taban başka dosyada: `base` kuralı burada geçerli. `final`: zincir sürer.
final class ApiOrderRepository extends CachedOrderRepository {
  int fetches = 0;

  @override
  String? fetch(String orderId) {
    fetches++;
    return 'Ayşe Yılmaz';
  }
}

// ✗ final class Skips implements CachedOrderRepository {}
//   analyzer: base class can't be implemented outside its library
// ✗ class Plain extends CachedOrderRepository {}
//   analyzer: subtype must be base, final or sealed

/// Ekipten biri tabanı kullanmak yerine `implements` ile kendi sürümünü yazdı.
/// Taban düz class olduğu için analyzer izin verir; gövde miras gelmez, önbellek atlanır.
final class HandRolledOrderRepository implements LooseCachedRepository {
  int fetches = 0;

  @override
  final Map<String, String> cache = {};

  @override
  String? findCustomer(String orderId) => fetch(orderId);

  @override
  String? fetch(String orderId) {
    fetches++;
    return 'Ayşe Yılmaz';
  }
}
