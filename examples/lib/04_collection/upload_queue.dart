// Düzelt: /dartadvance Projemde öncelikli iş kuyruğu (yükleme, bildirim, senkronizasyon) tutup
//    her eklemede sort çağıran ya da öncelik yerine eklenme sırasını kullanan yerleri bul.
//    PriorityQueue ile düzelt, sona eklenen yüksek öncelikli işle test yaz.
// Üret: /dartadvance Bana belge yükleme kuyruğu yaz: kimlik gibi öncelikli belgeler, sonradan
//    eklense de önce yüklensin.
import 'package:collection/collection.dart';

/// A file waiting to be uploaded.
final class Upload {
  const Upload(this.name, {this.priority = 1});

  final String name;

  /// Lower goes first.
  final int priority;
}

/// Seller application: the ID photo must upload before the product photos.
final class UploadQueue {
  // ✗ A List keeps insertion order: the ID added last waits behind every photo.
  List<String> orderWrong(List<Upload> uploads) => [
    for (final upload in uploads) upload.name,
  ];

  List<String> order(List<Upload> uploads) {
    // The index is the second key: a heap does not keep the order of equal priorities.
    final queue = PriorityQueue<(int, Upload)>((a, b) {
      final byPriority = a.$2.priority.compareTo(b.$2.priority);
      return byPriority != 0 ? byPriority : a.$1.compareTo(b.$1);
    })..addAll(uploads.indexed);
    final names = <String>[];
    while (queue.isNotEmpty) {
      names.add(queue.removeFirst().$2.name); // ID first, then photos 1, 2, 3
    }
    return names;
  }
}
