/// Profil düzenleme: PATCH gövdesinde yalnız değişen alanlar gider.
final class ProfilePatch {
  // Olumsuz: değişmeyen bio null olarak gider → sunucu kayıtlı bio'yu siler.
  Map<String, Object?> bodyWrong({String? name, String? bio}) => {
    'name': name,
    'bio': bio,
  };

  // Olumlu: ?bio null ise anahtarı hiç eklemez, kayıtlı bio kalır.
  Map<String, Object> body({String? name, String? bio}) => {
    'name': ?name,
    'bio': ?bio,
  };

  /// Sunucunun yaptığı: gelen alanları kayıtlı profilin üstüne yazar.
  Map<String, Object?> apply(
    Map<String, Object?> stored,
    Map<String, Object?> body,
  ) => {...stored, ...body};
}
