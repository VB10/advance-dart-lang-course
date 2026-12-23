// Düzelt: /dartadvance Projemde map/where sonucunu toList() olmadan alanda ya da state'te tutan
//    ve birden çok kez okuyan yerleri bul. Bir kez toList() ile kur; seçimin ikinci okumada
//    korunduğunu test et.
// Üret: /dartadvance Bana favori listesinde çoklu seçim tutan bir sınıf yaz: isimlerden satırları
//    bir kez kursun, seçilen satır seçili kalsın.

/// A row on the favorites screen; the user can tick it.
final class WishlistItem {
  WishlistItem(this.name);

  final String name;
  bool selected = false;
}

/// Favorites: tick products, then move them to the cart.
final class WishlistSelection {
  // ✗ map is lazy: every read builds new rows, so the tick is lost on the next read.
  Iterable<WishlistItem> itemsWrong(List<String> names) => names.map(WishlistItem.new);

  List<WishlistItem> items(List<String> names) =>
      names.map(WishlistItem.new).toList(); // built once

  void select(Iterable<WishlistItem> items, int index) => items.elementAt(index).selected = true;
}
