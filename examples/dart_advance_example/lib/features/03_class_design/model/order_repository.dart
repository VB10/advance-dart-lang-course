abstract interface class OrderRepository {
  String? findCustomer(String orderId);
}

/// Olumsuz taraf için taban: düz `abstract class`, dışarıdan `implements` serbest.
abstract class LooseCachedRepository implements OrderRepository {
  final Map<String, String> cache = {};

  @override
  String? findCustomer(String orderId) =>
      cache[orderId] ??= fetch(orderId) ?? '';

  String? fetch(String orderId);
}

/// Olumlu taraf için taban: `base`, dışarıdan yalnızca `extends`.
abstract base class CachedOrderRepository implements OrderRepository {
  final Map<String, String> _cache = {};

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
