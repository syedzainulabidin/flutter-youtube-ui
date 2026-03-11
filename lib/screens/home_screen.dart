import 'package:flutter/material.dart';
import '../core/app_constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> movieTitles = const [
    'Avengers: Secret Wars - Official First Look',
    'Avengers: Doomsday | Robert Downey Jr. Returns as Dr. Doom',
    'Spider-Man: Beyond the Spider-Verse Trailer',
    'Iron Man 4: The Resurrection of Tony Stark',
    'Doomsday: How the Avengers Will Face Their Greatest Threat',
    'Spider-Man vs The Sinister Six: Full Fight Scene',
    'Iron Man: Every Suit from Mark I to Mark LXXXV',
    'Avengers: Endgame - Retrospective',
  ];

  @override
  Widget build(BuildContext context) {
    final double hPadding = AppLayout.horizontalPadding(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          //Header
          SliverAppBar(
            floating: true,
            pinned: false,
            automaticallyImplyLeading: false,
            backgroundColor: Colors.black,
            elevation: 0,
            titleSpacing: hPadding,
            title: Row(
              children: [
                Image.network(
                  'https://upload.wikimedia.org/wikipedia/commons/e/ef/Youtube_logo.png',
                  width: 30,
                ),
                const SizedBox(width: 6),
                const Text(
                  'YouTube',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -1,
                  ),
                ),
              ],
            ),
            actions: [
              const Icon(Icons.cast, color: Colors.white),
              const SizedBox(width: 20),
              const Icon(Icons.notifications_none, color: Colors.white),
              const SizedBox(width: 20),
              const Icon(Icons.search, color: Colors.white),
              SizedBox(width: hPadding),
            ],
          ),

          // Chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: hPadding),
                children: [
                  _buildChip('All', isSelected: true),
                  _buildChip('Marvel'),
                  _buildChip('Iron Man'),
                  _buildChip('Spider-Man'),
                  _buildChip('Doomsday'),
                ],
              ),
            ),
          ),

          // Video Feed
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final String title = movieTitles[index % movieTitles.length];
              // Static video lengths for realism
              final String duration =
                  "${index + 2}:${index < 10 ? '0$index' : index}";
              return _buildVideoCard(context, index, hPadding, title, duration);
            }, childCount: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, {bool isSelected = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0, top: 8, bottom: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey[900],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.black : Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoCard(
    BuildContext context,
    int index,
    double hPadding,
    String title,
    String duration,
  ) {
    return Column(
      children: [
        // Thumbnail
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Stack(
            children: [
              // Image
              Positioned.fill(
                child: Image.network(
                  'https://picsum.photos/seed/${index + 120}/1280/720',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: Colors.grey[900]),
                ),
              ),
              // Video Length Badge (Bottom Right)
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    duration,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Details
        Padding(
          padding: EdgeInsets.fromLTRB(hPadding, 12, hPadding, 24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundColor: Colors.red,
                child: Icon(Icons.bolt, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Marvel Global • 10M views • 2 days ago',
                      style: TextStyle(color: Colors.grey[400], fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_vert, color: Colors.white, size: 18),
            ],
          ),
        ),
      ],
    );
  }
}
