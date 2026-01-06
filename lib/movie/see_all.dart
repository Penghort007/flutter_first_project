import 'package:flutter/material.dart';
import 'movie_detail.dart';

class SeeAll extends StatelessWidget {
  SeeAll({super.key});

  final List<String> lstMovies = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSg9eZ7uYWDXNjxXR1LhKc-LiYWUMirmbAZGyDjXObZ-w&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRDW4YZIlJyRjgEW8Lba9zQSbRR8J4RJMlldq3Iy77raA&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSv5035xT8FA2dqtwmBAZnt_opB1SRM0sO-CfGCsuJQ-A&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-fAzPtcd601Jy9XrmRxu3lypE9MW7WGdh8qCufQyfww&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQYK12l6BER5Omfzlc-nopGmTzO1udleH_E3g&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSLsIRQQZLDm54l7-je1leB3Qc-OIYxEAW6uw&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQPxSxazjYPbBcIoD9llOz1HlM72DMjXi7gyw&s',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular Movies'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.search),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: lstMovies.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MovieDetail(
                      imageUrl: lstMovies[index],
                    ),
                  ),
                );
              },
              child: Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: Image.network(
                          lstMovies[index],
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                        ),
                      ),
                    ),
                    const Padding(
                      padding:  EdgeInsets.all(8),
                      child: Text(
                        'Movie Title',
                        textAlign: TextAlign.center,
                        style:  TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
