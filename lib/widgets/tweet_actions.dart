import 'package:flutter/material.dart';


class TweetActions extends StatefulWidget {
  final int comments;
  final int retweets;
  final int likes;

  const TweetActions({
    Key? key,
    required this.comments,
    required this.retweets,
    required this.likes,
  }) : super(key: key);

  @override
  State<TweetActions> createState() => _TweetActionsState();
}

class _TweetActionsState extends State<TweetActions> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.likes;
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _likes--;
      } else {
        _likes++;
      }
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _ActionButton(
          icon: Icons.chat_bubble_outline,
          count: widget.comments,
          color: Colors.grey,
          onTap: () {},
        ),
        _ActionButton(
          icon: Icons.repeat,
          count: widget.retweets,
          color: Colors.grey,
          onTap: () {},
        ),
        _ActionButton(
          icon: _isLiked ? Icons.favorite : Icons.favorite_border,
          count: _likes,
          color: _isLiked ? Colors.red : Colors.grey,
          onTap: _toggleLike,
        ),
        IconButton(
          icon: const Icon(Icons.share_outlined),
          color: Colors.grey,
          iconSize: 18,
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }
}

// Action Button Widget (Reusable)
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final int count;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    Key? key,
    required this.icon,
    required this.count,
    required this.color,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          children: [
            Icon(icon, color: color, size: 18),
            if (count > 0) ...[
              const SizedBox(width: 4),
              Text(
                count.toString(),
                style: TextStyle(
                  color: color,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
