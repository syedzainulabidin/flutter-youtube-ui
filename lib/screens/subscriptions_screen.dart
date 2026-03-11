import 'package:flutter/material.dart';
import '../core/app_constants.dart';

class SubscriptionsScreen extends StatelessWidget {
  const SubscriptionsScreen({super.key});

  final List<Map<String, String>> channels = const [
    {'name': 'Marvel', 'img': '101'},
    {'name': 'Iron Man', 'img': '102'},
    {'name': 'Spider-Man', 'img': '103'},
    {'name': 'Avengers', 'img': '104'},
    {'name': 'Disney+', 'img': '105'},
    {'name': 'RDJ Official', 'img': '106'},
    {'name': 'MCU Theory', 'img': '107'},
  ];

  @override
  Widget build(BuildContext context) {
    final double hPadding = AppLayout.horizontalPadding(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          // AppBar
          SliverAppBar(
            floating: true,
            automaticallyImplyLeading: false, 
            backgroundColor: Colors.black,
            elevation: 0,
            titleSpacing: hPadding,
            title: const Text(
              'Subscriptions',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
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

          // 2. Channel List
          SliverToBoxAdapter(
            child: Container(
              height: 100,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: hPadding),
                itemCount: channels.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 18),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage: NetworkImage(
                            'https://picsum.photos/seed/${channels[index]['img']}/200',
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          channels[index]['name']!,
                          style: const TextStyle(color: Colors.grey, fontSize: 11),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // 3. Subscriptions Feed
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final String title = index % 2 == 0 
                    ? "Avengers: Doomsday Set Leak!" 
                    : "Iron Man vs Doctor Doom: Who wins?";
                return _buildSubscriptionItem(context, index, hPadding, title);
              },
              childCount: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionItem(BuildContext context, int index, double hPadding, String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: hPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: 140,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage('https://picsum.photos/seed/sub${index + 400}/400/225'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: const Text('10:45', style: TextStyle(color: Colors.white, fontSize: 10)),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 4),
                Text(
                  'Marvel Updates • 500K views • 1h ago',
                  style: TextStyle(color: Colors.grey[400], fontSize: 11),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: Colors.white, size: 16),
        ],
      ),
    );
  }
}