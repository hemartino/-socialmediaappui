import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/post.dart';

class InstagramPostCard extends StatefulWidget {
  final Post post;

  InstagramPostCard({required this.post});

  @override
  _InstagramPostCardState createState() => _InstagramPostCardState();
}

class _InstagramPostCardState extends State<InstagramPostCard> {
  VideoPlayerController? _controller;

  @override
  void initState() {
    super.initState();
    if (widget.post.videoUrl != null) {
      _controller = VideoPlayerController.network(widget.post.videoUrl!)
        ..initialize().then((_) {
          setState(() {});
          _controller!.setLooping(true);
          _controller!.play();
        });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(widget.post.userProfile),
            ),
            title: Text(widget.post.username, style: TextStyle(color: Colors.white)),
            trailing: Icon(Icons.more_vert, color: Colors.white),
          ),
          if (widget.post.imageUrl != null)
            Image.network(widget.post.imageUrl!, fit: BoxFit.cover, width: double.infinity),
          if (widget.post.videoUrl != null && _controller != null)
            _controller!.value.isInitialized
                ? AspectRatio(
              aspectRatio: _controller!.value.aspectRatio,
              child: VideoPlayer(_controller!),
            )
                : Container(height: 200, color: Colors.black12, child: Center(child: CircularProgressIndicator())),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
            child: Row(
              children: [
                Icon(Icons.favorite_border, color: Colors.pinkAccent),
                SizedBox(width: 16),
                Icon(Icons.comment_outlined, color: Colors.yellowAccent),
                SizedBox(width: 16),
                Icon(Icons.share_outlined, color: Colors.lightGreenAccent),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              widget.post.caption,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}