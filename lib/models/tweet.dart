class Tweet {
  final String id;
  final String userName;
  final String userHandle;
  final String userAvatar;
  final String content;
  final String timeAgo;
  final int comments;
  final int retweets;
  final int likes;
  final bool isVerified;

  Tweet({
    required this.id,
    required this.userName,
    required this.userHandle,
    required this.userAvatar,
    required this.content,
    required this.timeAgo,
    required this.comments,
    required this.retweets,
    required this.likes,
    this.isVerified = false,
  });
}