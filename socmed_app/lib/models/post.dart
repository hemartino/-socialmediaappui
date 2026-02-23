class Post {
  final String username;
  final String userProfile;
  final String? imageUrl;
  final String? videoUrl;
  final String caption;

  Post({
    required this.username,
    required this.userProfile,
    this.imageUrl,
    this.videoUrl,
    required this.caption,
  });
}