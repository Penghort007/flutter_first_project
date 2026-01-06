import 'package:flutter/material.dart';

import '../change_language_screen.dart';
import '../string_extension.dart';
import 'see_all.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

final List lstMovies = [
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg9eZ7uYWDXNjxXR1LhKc-LiYWUMirmbAZGyDjXObZ-w&s',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDW4YZIlJyRjgEW8Lba9zQSbRR8J4RJMlldq3Iy77raA&s',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSv5035xT8FA2dqtwmBAZnt_opB1SRM0sO-CfGCsuJQ-A&s',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-fAzPtcd601Jy9XrmRxu3lypE9MW7WGdh8qCufQyfww&s',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYK12l6BER5Omfzlc-nopGmTzO1udleH_E3g&s',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLsIRQQZLDm54l7-je1leB3Qc-OIYxEAW6uw&s',
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQPxSxazjYPbBcIoD9llOz1HlM72DMjXi7gyw&s',
];

// Movie Model
class Movie {

  Movie({
    required this.id,
    required this.name,
    required this.genre,
    required this.duration,
    required this.poster,
  });

  factory Movie.fromFirestore(String id, Map<String, dynamic> data) {
    return Movie(
      id: id,
      name: data['name'] ?? '',
      genre: data['genre'] ?? '',
      duration: data['duration'] ?? 0,
      poster: data['poster'] ?? '',
    );
  }
  final String id;
  final String name;
  final String genre;
  final int duration;
  final String poster;
}

// Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Menu')),
            const ListTile(title: Text('Home')),
            ListTile(
              title: const Text('Settings'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ChangeLanguageScreen()),
                );
              },
            ),
            ListTile(title: const Text('Logout'), onTap: () {

            },),

          ],
        ),
      ),
      appBar: AppBar(
        title: Text('Movie App'.tr, style: const TextStyle(fontSize: 22)),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Image.asset('assets/image/image.avif', width: 30, height: 30),
          ),
        ],
      ),
      body: ListView(
        padding: const .all(10),
        children: List.generate(5, (index) => _movies1),
      ),
      bottomNavigationBar: Container(
        padding:const EdgeInsetsGeometry.all(10),
        color: Colors.blueAccent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {},
              icon:const Icon(Icons.favorite, color: Colors.red),
            ),
            IconButton(
              onPressed: () {},
              icon:const Icon(Icons.shopping_cart, color: Colors.red),
            ),
            IconButton(
              onPressed: () {},
              icon:const Icon(Icons.add_shopping_cart, color: Colors.red),
            ),
            IconButton(
              onPressed: () {},
              icon:const Icon(Icons.person, color: Colors.red),
            ),
            IconButton(
              onPressed: () {},
              icon:const Icon(Icons.settings, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  Widget get _movies1 =>
   Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'recommended'.tr,
            style:const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),

          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SeeAll()),
              );
            },
            child: const Text(
              'See all',
              style: TextStyle(color: Colors.deepPurple),
            ),
          ),
        ],
      ),
      // const SizedBox(height: 2),
      Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: lstMovies.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const .only(right: 6),
                clipBehavior: .antiAliasWithSaveLayer,
                decoration: BoxDecoration(borderRadius: .circular(12)),
                child: Column(
                  children: [
                    Image.network(
                      lstMovies[index],
                      fit: BoxFit.cover,
                      height: 200,
                      width: 120,
                    ),
                    const Padding(
                        padding: EdgeInsetsGeometry.all(8),
                        child: Text(
                          'Movie Title',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    ],
  );
}

// Movie Detail Screen
class MovieDetailScreen extends StatelessWidget {

  const MovieDetailScreen({super.key, required this.movie});
  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.name),
        leading: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MovieDetailScreen(movie: movie),
              ),
            );
          },
          child:const Icon(Icons.settings),
        ),
        actions:const [Icon(Icons.settings)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.network(
              movie.poster,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(child: Icon(Icons.broken_image, size: 100));
              },
            ),
            const SizedBox(height: 16),
            Text(
              movie.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              '${movie.genre} • ${movie.duration} min',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            const Text(
              'Movie description goes here. You can add more details from Firestore if needed.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
