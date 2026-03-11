import 'package:flutter/material.dart';
import '../core/app_constants.dart';

class ShortsScreen extends StatelessWidget {
  const ShortsScreen({super.key});

  final List<Map<String, String>> shortsData = const [
    {
      'user': '@marvel_studios',
      'caption': 'First look at Robert Downey Jr. as Dr. Doom! 🎭 #Doomsday',
    },
    {
      'user': '@spidey_fan',
      'caption':
          'Spider-Man across the multi-verse is getting wild. 🕷️ #SpiderMan',
    },
    {
      'user': '@iron_legacy',
      'caption': 'Testing the new Mark 85 armor. #IronMan #Avengers',
    },
    {
      'user': '@avengers_hq',
      'caption': 'Assemble! The road to Secret Wars begins now. 🛡️',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final double hPadding = AppLayout.horizontalPadding(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 20,
        itemBuilder: (context, index) {
          final data = shortsData[index % shortsData.length];

          for (int i = 1; i <= 3; i++) {
            // Preload static placeholder
            precacheImage(
              NetworkImage(
                'https://cataas.com/cat?width=100&height=200&seed=${index + i}',
              ),
              context,
            );

            // Preload GIF
            precacheImage(
              NetworkImage(
                'https://cataas.com/cat/gif?width=100&height=200&seed=${index + i}',
              ),
              context,
            );
          }

          return Stack(
            fit: StackFit.expand,
            children: [
              // 1. Background Image
              Image.network(
                'https://cataas.com/cat?width=100&height=200&seed=$index',
                fit: BoxFit.cover,
                cacheWidth: 100,
                cacheHeight: 200,
              ),

              // GIF on top
              Image.network(
                'https://cataas.com/cat/gif?width=100&height=200&seed=$index',
                fit: BoxFit.cover,
                cacheWidth: 100,
                cacheHeight: 200,
                gaplessPlayback: true,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const SizedBox(); // keep showing the static image
                },
              ),

              // Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.1),
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),

              // UI Overlay
              Padding(
                padding: EdgeInsets.fromLTRB(hPadding, 0, hPadding, 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.red,
                                child: Icon(
                                  Icons.bolt,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                data['user']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'Subscribe',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            data['caption']!,
                            maxLines: 2,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Row(
                            children: [
                              Icon(
                                Icons.music_note,
                                color: Colors.white,
                                size: 16,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Original Audio - Marvel Music',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _buildShortAction(Icons.thumb_up, '1.2M'),
                        _buildShortAction(Icons.thumb_down, 'Dislike'),
                        _buildShortAction(Icons.comment, '45K'),
                        _buildShortAction(Icons.share, 'Share'),
                        _buildShortAction(Icons.cached, 'Remix'),
                        const SizedBox(height: 10),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.white, width: 2),
                            image: const DecorationImage(
                              image: NetworkImage(
                                'https://picsum.photos/50/50',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildShortAction(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 32),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
