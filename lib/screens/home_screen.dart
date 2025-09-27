import 'package:flutter/material.dart';
import '../widgets/movie_card.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> movies = [
    {"title": "Inception", "image": "https://i.imgur.com/8UG2N6Z.jpg"},
    {"title": "Interstellar", "image": "https://i.imgur.com/e1hLQ2W.jpg"},
    {"title": "The Dark Knight", "image": "https://i.imgur.com/3jLPB46.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        title: Text("Movie App", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        itemCount: movies.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          return MovieCard(
            title: movies[index]["title"]!,
            imageUrl: movies[index]["image"]!,
            onTap: () {
              Navigator.pushNamed(
                context,
                '/detail',
                arguments: movies[index],
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: Icon(Icons.person, color: Colors.white),
        onPressed: () {
          Navigator.pushNamed(context, '/profile');
        },
      ),
    );
  }
}
