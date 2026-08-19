import 'package:flutter/material.dart';
import 'models/trending_books.dart';


class BookCard extends StatelessWidget {
  final TrendingBook book;

  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: book.coverImageUrl != null
                ? Image.network(
              book.coverImageUrl!,
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.book, size: 60),
            )
                : const Icon(Icons.book, size: 60),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          book.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        if (book.authorName != null)
          Text(
            book.authorName!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
      ],
    );
  }
}