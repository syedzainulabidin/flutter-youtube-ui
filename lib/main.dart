import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 7, 7, 7),
        appBar: AppBar(
          actionsPadding: EdgeInsets.fromLTRB(0, 0, 10, 0),
          backgroundColor: const Color.fromARGB(255, 7, 7, 7),
          title: Row(
            spacing: 5,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color.fromARGB(255, 255, 17, 0),
                ),

                child: Icon(Icons.play_arrow_rounded, color: Colors.white),
              ),
              Text(
                "YouTube",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: "TradeGothic",
                  fontSize: 30,
                ),
              ),
            ],
          ),
          actions: [
            Row(
              spacing: 20,
              children: [
                Icon(Icons.cast, color: Colors.white, size: 26),
                Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: 26,
                ),
                Icon(Icons.search, color: Colors.white, size: 26),
              ],
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                margin: EdgeInsets.all(10),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Chip(
                        label: Icon(
                          Icons.filter_alt_outlined,
                          color: Colors.white,
                        ),
                        backgroundColor: Color.fromARGB(255, 22, 22, 22),
                        side: BorderSide(width: 0),
                      ),
                      SizedBox(width: 10),
                      Chip(
                        label: Text("All"),
                        backgroundColor: Color.fromARGB(255, 255, 255, 255),

                        side: BorderSide(width: 0),
                      ),
                      SizedBox(width: 10),
                      Chip(
                        label: Text(
                          "Marvel",
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Color.fromARGB(255, 22, 22, 22),
                        side: BorderSide(width: 0),
                      ),
                      SizedBox(width: 10),
                      Chip(
                        label: Text(
                          "Storytelling",
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Color.fromARGB(255, 22, 22, 22),
                        side: BorderSide(width: 0),
                      ),
                      SizedBox(width: 10),
                      Chip(
                        label: Text(
                          "Music",
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Color.fromARGB(255, 22, 22, 22),
                        side: BorderSide(width: 0),
                      ),
                      SizedBox(width: 10),
                      Chip(
                        label: Text(
                          "Gaming",
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Color.fromARGB(255, 22, 22, 22),
                        side: BorderSide(width: 0),
                      ),
                      SizedBox(width: 10),
                      Chip(
                        label: Text(
                          "Movies",
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Color.fromARGB(255, 22, 22, 22),
                        side: BorderSide(width: 0),
                      ),
                      SizedBox(width: 10),
                      Chip(
                        label: Text(
                          "Mixes",
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Color.fromARGB(255, 22, 22, 22),
                        side: BorderSide(width: 0),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      spacing: 5,
                      children: [
                        Icon(
                          Icons.video_collection_outlined,
                          color: Colors.white,
                          size: 30,
                        ),
                        Text(
                          "Shorts",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Icon(Icons.more_vert, color: Colors.white),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.all(10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Stack(
                            alignment: Alignment.bottomLeft,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  10,
                                ), // change 10 to whatever radius you want
                                child: Image.network(
                                  'https://picsum.photos/200/301',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 270,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Text(
                                  '😅 Flutter is very easy #flutter #mobileapp ...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    shadows: List.filled(
                                      3,
                                      Shadow(
                                        offset: Offset(0, 0),
                                        blurRadius: 10,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Stack(
                            alignment: Alignment.bottomLeft,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  'https://picsum.photos/200/302',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 270,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Text(
                                  '📸 Making Youtube UI clone #youtubeclone ...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    shadows: List.filled(
                                      3,
                                      Shadow(
                                        offset: Offset(0, 0),
                                        blurRadius: 10,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Stack(
                            alignment: Alignment.bottomLeft,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  'https://picsum.photos/200/303',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 270,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Text(
                                  'React Native 🆚 Flutter #reactnative ...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    shadows: List.filled(
                                      3,
                                      Shadow(
                                        offset: Offset(0, 0),
                                        blurRadius: 10,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Stack(
                            alignment: Alignment.bottomLeft,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  'https://picsum.photos/200/304',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 270,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Text(
                                  'My 👨‍🎓 4th semester in aptech #aptech ...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    shadows: List.filled(
                                      3,
                                      Shadow(
                                        offset: Offset(0, 0),
                                        blurRadius: 10,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Image.network(
                        'https://picsum.photos/600/401',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 230,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(176, 0, 0, 0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: EdgeInsets.all(4),
                          child: Text(
                            '29:14',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsetsGeometry.fromLTRB(10, 10, 10, 20),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.network(
                            'https://picsum.photos/600/600',
                            fit: BoxFit.cover,
                            width: 50,
                            height: 50,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                            child: Column(
                              children: [
                                Align(
                                  alignment: AlignmentGeometry.centerLeft,
                                  child: Text(
                                    "Steve Rogers Will Return | Avengers: Doomsday in Theaters...",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentGeometry.centerLeft,
                                  child: Text(
                                    "Marvel Entertainment · 19M views · 1 month ago",
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        125,
                                        255,
                                        255,
                                        255,
                                      ),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Icon(Icons.more_vert, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Image.network(
                        'https://picsum.photos/600/402',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 230,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 255, 0, 0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: EdgeInsets.all(4),
                          child: IntrinsicWidth(
                            child: Row(
                              spacing: 2,
                              children: [
                                Icon(Icons.track_changes, color: Colors.white),
                                Text(
                                  'LIVE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsetsGeometry.fromLTRB(10, 10, 10, 20),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.network(
                            'https://picsum.photos/600/403',
                            fit: BoxFit.cover,
                            width: 50,
                            height: 50,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                            child: Column(
                              children: [
                                Align(
                                  alignment: AlignmentGeometry.centerLeft,
                                  child: Text(
                                    "AVENGERS: DOOMSDAY CLOCK | Doctor Doom ...",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentGeometry.centerLeft,
                                  child: Text(
                                    "Marvel Entertainment · 236 watching",
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        125,
                                        255,
                                        255,
                                        255,
                                      ),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Icon(Icons.more_vert, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Image.network(
                        'https://picsum.photos/600/404',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 230,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(176, 0, 0, 0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: EdgeInsets.all(4),
                          child: Text(
                            '0:23',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsetsGeometry.fromLTRB(10, 10, 10, 20),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.network(
                            'https://picsum.photos/600/605',
                            fit: BoxFit.cover,
                            width: 50,
                            height: 50,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                            child: Column(
                              children: [
                                Align(
                                  alignment: AlignmentGeometry.centerLeft,
                                  child: Text(
                                    "SPIDER-MAN: BRAND NEW DAY - Tom Holland New Suit Reveal ...",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentGeometry.centerLeft,
                                  child: Text(
                                    "Marvel Entertainment · 4.6M views · 6 month ago",
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        125,
                                        255,
                                        255,
                                        255,
                                      ),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Icon(Icons.more_vert, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Image.network(
                        'https://picsum.photos/600/405',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 230,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(176, 0, 0, 0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: EdgeInsets.all(4),
                          child: Text(
                            '1:22',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsetsGeometry.fromLTRB(10, 10, 10, 20),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.network(
                            'https://picsum.photos/600/606',
                            fit: BoxFit.cover,
                            width: 50,
                            height: 50,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                            child: Column(
                              children: [
                                Align(
                                  alignment: AlignmentGeometry.centerLeft,
                                  child: Text(
                                    "Thor Will Return | Avengers: Doomsday | December 18, 2026 ...",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentGeometry.centerLeft,
                                  child: Text(
                                    "Marvel Entertainment · 18M views · 1 month ago",
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        125,
                                        255,
                                        255,
                                        255,
                                      ),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Icon(Icons.more_vert, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white,
          backgroundColor: Color.fromARGB(255, 7, 7, 7),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
              icon: Icon(Icons.video_collection_outlined),
              label: "Shorts",
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.add_circle,
                size: 30,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              label: "",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.subscriptions_outlined),
              label: "Subscriptions",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "You"),
          ],
        ),
      ),
    ),
  );
}
