part of 'collection_view.dart';

/// Pages of the collection topic, in order; each card lives in `example/`.
final class CollectionExamples {
  List<TopicExample> build() => [
    _AddressExample().build(),
    _WishlistExample().build(),
    _ProductTagsExample().build(),
    _OrderHistoryExample().build(),
    _RatingSortExample().build(),
    _FilterExample().build(),
    _ProfilePatchExample().build(),
    _CartHistoryExample().build(),
  ];
}
