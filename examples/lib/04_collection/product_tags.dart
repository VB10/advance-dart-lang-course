// Düzelt: /dartadvance Projemde JSON listesinde cast<T>() ya da where((e) => e != null) kullanan
//    yerleri bul. Bozuk eleman atlanabiliyorsa whereType<T>() ile düzelt, zorunluysa parse
//    sırasında hata ver; içinde null olan listeyle test yaz.
// Üret: /dartadvance Bana API'den gelen ürün etiketlerini okuyan bir sınıf yaz; null ya da yanlış
//    tipte etiket gelirse atlasın.

/// Product page: tags from the API response, shown as chips.
final class ProductTags {
  // ✗ cast checks nothing here: the null throws later, while the chips are being built.
  List<String> labelsWrong(List<Object?> json) => json.cast<String>();

  List<String> labels(List<Object?> json) => json.whereType<String>().toList(); // null is skipped
}
