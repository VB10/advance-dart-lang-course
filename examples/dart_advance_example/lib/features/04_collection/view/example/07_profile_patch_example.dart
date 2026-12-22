part of '../collection_view.dart';

final class _ProfilePatchExample {
  TopicExample build() {
    const stored = {'name': 'Ayse', 'bio': 'Kahve sever'};
    // Kullanıcı yalnız adını düzeltti, bio'ya dokunmadı.
    const name = 'Ayşe';
    final patch = ProfilePatch();
    return TopicExample(
      title: "Yalnız ad değişti: 'bio': ?bio",
      negative: _ProfilePatchPreview(
        profile: patch.apply(stored, patch.bodyWrong(name: name)),
      ),
      positive: _ProfilePatchPreview(
        profile: patch.apply(stored, patch.body(name: name)),
      ),
    );
  }
}

final class _ProfilePatchPreview extends StatelessWidget {
  const _ProfilePatchPreview({required this.profile});

  final Map<String, Object?> profile;

  @override
  Widget build(BuildContext context) {
    final bio = profile['bio'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const CircleAvatar(child: Icon(Icons.person_outline)),
          title: Text('${profile['name']}'),
          subtitle: bio == null
              ? Text(
                  'Bio eklenmemiş',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                )
              : Text('$bio'),
        ),
        const Chip(
          avatar: Icon(Icons.check, size: 16),
          label: Text('Profil kaydedildi'),
        ),
      ],
    );
  }
}
