import 'package:flutter/material.dart';
import '../models/post.dart';
import '../widgets/instagram_post_card.dart';

class FeedScreen extends StatelessWidget {
  final List<Post> posts = [
    Post(username: 'Gene', userProfile: 'https://vignette.wikia.nocookie.net/drama/images/0/04/Kathryn_Bernardo15.jpg/revision/latest?cb=20200911210002&path-prefix=es', imageUrl: 'https://i.ytimg.com/vi/SpfMwyex-_w/maxresdefault.jpg', caption: 'Arat gala!'),
    Post(username: 'Ash', userProfile: 'https://www.panaynews.net/wp-content/uploads/2024/09/kim-chiu-1.jpg', videoUrl: 'https://pixabay.com/videos/download/bee-bees-flower-flowers-insect-22346.mp4', caption: 'Ganda lang!'),
    Post(username: 'Nel', userProfile: 'https://cdn.britannica.com/85/229185-050-3CC1C44E/Cardi-B-2019.jpg', imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.n7Rs-0eLTTw68F67TCjcNgHaD0?rs=1&pid=ImgDetMain&o=7&rm=3', caption: 'Boom panes'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) => InstagramPostCard(post: posts[index]),
    );
  }
}