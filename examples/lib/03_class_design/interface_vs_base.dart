// Düzelt: /dartadvance Projemde repository sözleşmesi ile ortak davranışlı (önbellek, listener
//    listesi) tabanın aynı düz `abstract class`ta karıştığı yerleri bul. Sözleşmeyi
//    `abstract interface class`, ortak davranışı `abstract base class` (alt sınıflar `final`)
//    ile ayır; `implements` ile ortak davranışı atlayan sınıfları listele, test yaz.
// Üret: /dartadvance Bana siparişleri getiren bir repository sözleşmesi (interface) ve
//    sonuçları önbellekleyen ortak bir taban (base) yaz; taban ayrı dosyada, kullanan sınıf
//    `final` olsun, 3 aramada tek API çağrısı olduğunu test et.

// ✗ class Bad extends ProductRepository {}  // analyzer: interface can't be extended
// Pure contract: outside code can only `implements` it (e.g. a test fake).
abstract interface class ProductRepository {
  Future<String?> findName(String productId);
}

// ✗ class Skips implements CachedProductRepository {}  // analyzer: base can't be implemented
// ✗ class Plain extends CachedProductRepository {}  // analyzer: subtype must be base/final/sealed
// Shared logic: outside code can only `extends` it, so every subtype keeps the cache;
// the subtype is `final`, or someone could `implements` it and skip the cache again.
abstract base class CachedProductRepository implements ProductRepository {
  final Map<String, String> _cache = {};

  @override
  Future<String?> findName(String productId) async {
    final cached = _cache[productId];
    if (cached != null) return cached; // 2nd call: no fetch
    final fetched = await fetchName(productId);
    if (fetched != null) _cache[productId] = fetched;
    return fetched;
  }

  Future<String?> fetchName(String productId);
}
