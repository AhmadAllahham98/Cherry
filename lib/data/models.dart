class Post {
  const Post(
    this.id,
    this.author,
    this.caption,
    this.image,
    this.likes, {
    this.liked = false,
    this.createdAt,
    this.authorId,
  });
  final String id, author, caption, image;
  final int likes;
  final bool liked;
  final String? createdAt, authorId;
  Post toggle() => Post(
    id,
    author,
    caption,
    image,
    likes + (liked ? -1 : 1),
    liked: !liked,
    createdAt: createdAt,
    authorId: authorId,
  );
  Map<String, dynamic> toJson() => {
    'id': id,
    'author': author,
    'caption': caption,
    'image': image,
    'likes': likes,
    'liked': liked,
    'createdAt': createdAt,
    'authorId': authorId,
  };
  factory Post.fromJson(Map<String, dynamic> j) => Post(
    j['id'],
    j['author'],
    j['caption'],
    j['image'],
    j['likes'],
    liked: j['liked'],
    createdAt: j['createdAt'],
    authorId: j['authorId'],
  );
}

typedef Sample = ({String title, String image});
typedef Product = ({String title, String image, String price, String detail});
typedef Article = ({String title, String author, String body});
typedef Short = ({String title, String poster, String video});
