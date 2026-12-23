import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:dartadvance_examples/04_collection/address_book.dart';
import 'package:dartadvance_examples/04_collection/cart_history.dart';
import 'package:dartadvance_examples/04_collection/filter_draft.dart';
import 'package:dartadvance_examples/04_collection/order_history.dart';
import 'package:dartadvance_examples/04_collection/rating_sort.dart';
import 'package:dartadvance_examples/04_collection/wishlist_selection.dart';
import 'package:dartadvance_examples/04_collection/product_tags.dart';
import 'package:dartadvance_examples/04_collection/product_grid.dart';
import 'package:dartadvance_examples/04_collection/upload_queue.dart';
import 'package:dartadvance_examples/04_collection/profile_patch.dart';
import 'package:test/test.dart';

void main() {
  group('address_book', () {
    const addresses = [Address('İş'), Address('Annemler')];
    test('firstWhere throws when there is no default', () {
      expect(
        () => AddressBook().defaultAddressWrong(addresses),
        throwsStateError,
      );
    });
    test('firstWhereOrNull returns null', () {
      expect(AddressBook().defaultAddress(addresses), isNull);
      expect(
        AddressBook().defaultAddress([
          ...addresses,
          const Address('Ev', isDefault: true),
        ])?.title,
        'Ev',
      );
    });
  });

  group('order_history', () {
    const orders = [
      Order('1', 'Ekim'),
      Order('2', 'Eylül'),
      Order('3', 'Ekim'),
    ];
    test('consecutive headers repeat a month', () {
      expect(OrderHistory().sectionsWrong(orders).map((s) => s.$1), [
        'Ekim',
        'Eylül',
        'Ekim',
      ]);
    });
    test('groupBy shows each month once', () {
      final sections = OrderHistory().sections(orders);
      expect(sections.map((s) => s.$1), ['Ekim', 'Eylül']);
      expect(sections.first.$2.map((o) => o.no), ['1', '3']);
    });
  });

  group('filter_draft', () {
    test('!= on sets compares identity', () {
      expect(FilterDraft().canApplyWrong({'a', 'b'}, {'b', 'a'}), isTrue);
    });
    test('SetEquality compares content', () {
      expect(FilterDraft().canApply({'a', 'b'}, {'b', 'a'}), isFalse);
      expect(FilterDraft().canApply({'a'}, {'a', 'b'}), isTrue);
    });
  });

  group('product_grid', () {
    final products = List.generate(7, (i) => '$i');
    test('sublist overruns the last row', () {
      expect(() => ProductGrid().rowsWrong(products), throwsRangeError);
    });
    test('slices keeps the remainder', () {
      expect(ProductGrid().rows(products).map((r) => r.length), [3, 3, 1]);
    });
  });

  group('rating_sort', () {
    const products = [
      Product('Kupa', 4.5),
      Product('Termos', 4.9),
      Product('Defter', 3.2),
    ];
    test('toInt comparator treats 4.9 and 4.5 as equal', () {
      expect(RatingSort().highestWrong(products).map((p) => p.name), [
        'Kupa',
        'Termos',
        'Defter',
      ]);
    });
    test('sortedBy orders by rating and leaves the source alone', () {
      expect(RatingSort().highest(products).map((p) => p.name), [
        'Termos',
        'Kupa',
        'Defter',
      ]);
      expect(products.first.name, 'Kupa');
    });
  });

  group('wishlist_selection', () {
    final wishlist = WishlistSelection();
    test('a lazy map loses the tick on the next read', () {
      final items = wishlist.itemsWrong(['Kahve', 'Kupa']);
      wishlist.select(items, 1);
      expect(items.map((i) => i.selected), [false, false]);
    });
    test('toList keeps the tick', () {
      final items = wishlist.items(['Kahve', 'Kupa']);
      wishlist.select(items, 1);
      expect(items.map((i) => i.selected), [false, true]);
    });
  });

  group('product_tags', () {
    const json = <Object?>['Yeni', null, 'İndirim'];
    test('cast throws on read, not on parse', () {
      final labels = ProductTags().labelsWrong(json);
      expect(labels.first, 'Yeni');
      expect(labels.toList, throwsA(isA<TypeError>()));
    });
    test('whereType skips the null', () {
      expect(ProductTags().labels(json), ['Yeni', 'İndirim']);
    });
  });

  group('upload_queue', () {
    const uploads = [
      Upload('a', priority: 2),
      Upload('b', priority: 2),
      Upload('c', priority: 2),
      Upload('kimlik', priority: 0),
    ];
    test('a List keeps insertion order', () {
      expect(UploadQueue().orderWrong(uploads).first, 'a');
    });
    test('PriorityQueue puts the ID first', () {
      expect(UploadQueue().order(uploads).first, 'kimlik');
    });
    test('equal priorities keep insertion order', () {
      expect(UploadQueue().order(uploads), ['kimlik', 'a', 'b', 'c']);
    });
  });

  group('cart_history', () {
    test('List.add changes the previous state too', () {
      final (before, after) = CartHistory().addWrong(['Kahve'], 'Termos');
      expect(before, ['Kahve', 'Termos']);
      expect(identical(before, after), isTrue);
    });
    test('IList.add keeps the previous state', () {
      final (before, after) = CartHistory().add(['Kahve'].lock, 'Termos');
      expect(before, ['Kahve'].lock);
      expect(after, ['Kahve', 'Termos'].lock);
    });
  });

  group('profile_patch', () {
    const stored = {'name': 'Ayse', 'bio': 'Kahve sever'};
    final patch = ProfilePatch();

    test('a null bio in the body erases the stored one', () {
      final body = patch.bodyWrong(name: 'Ayşe');
      expect(body, {'name': 'Ayşe', 'bio': null});
      expect(patch.apply(stored, body)['bio'], isNull);
    });

    test('?bio leaves the key out and the stored bio stays', () {
      final body = patch.body(name: 'Ayşe');
      expect(body, {'name': 'Ayşe'});
      expect(patch.apply(stored, body)['bio'], 'Kahve sever');
    });
  });
}
