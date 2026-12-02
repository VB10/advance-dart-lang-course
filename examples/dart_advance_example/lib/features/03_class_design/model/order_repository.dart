abstract interface class OrderRepository {
  String? findCustomer(String orderId);
}

/// Olumsuz taraf için: taban düz `abstract class`, dışarıdan `implements` serbest.
abstract class LooseCachedRepository implements OrderRepository {
  final Map<String, String> _cache = {};

  @override
  String? findCustomer(String orderId) =>
      _cache[orderId] ??= fetch(orderId) ?? '';

  String? fetch(String orderId);
}

/// Ekipten biri tabanı kullanmak yerine `implements` ile kendi sürümünü yazdı.
final class HandRolledOrderRepository implements LooseCachedRepository {
  int fetches = 0;

  // Olumsuz: taban düz `class` olduğu için `implements` serbest → önbellek atlandı, 3 arama 3 çağrı.
  @override
  final Map<String, String> _cache = {};

  @override
  String? findCustomer(String orderId) => fetch(orderId);

  @override
  String? fetch(String orderId) {
    fetches++;
    return 'Ayşe Yılmaz';
  }
}

abstract base class CachedOrderRepository implements OrderRepository {
  final Map<String, String> _cache = {};

  // Olumlu: `base` dışarıdan `implements`'i yasaklar → alt tip önbelleği atlayamaz; 3 arama 1 çağrı.
  @override
  String? findCustomer(String orderId) {
    final cached = _cache[orderId];
    if (cached != null) return cached;
    final fetched = fetch(orderId);
    if (fetched != null) _cache[orderId] = fetched;
    return fetched;
  }

  String? fetch(String orderId);
}

/// Sipariş detay ekranında müşteri adını API'den getiren repository.
/// `final`: `base` zinciri sürer; kimse bu sınıfı `implements` edip önbelleği atlayamaz.
final class ApiOrderRepository extends CachedOrderRepository {
  int fetches = 0;

  @override
  String? fetch(String orderId) {
    fetches++;
    return 'Ayşe Yılmaz';
  }
}
