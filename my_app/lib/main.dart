import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'calendar_page.dart';

const d_green = Color(0xFF54D3C2);

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  final List<Map> hotels = [
    {
      "image": "images/hotel1.png",
      "name": "Pullman",
      "place": "Dakar, Senegal",
      "distance": "2 km to city",
      "review": 36,
      "price": 180,
    },
    {
      "image": "images/hotel2.png",
      "name": "NOOM Hotel",
      "place": "Dakar, Senegal",
      "distance": "2 km to city",
      "review": 80,
      "price": 220,
    },
    {
      "image": "images/hotel3.png",
      "name": "Terru Bi",
      "place": "Dakar, Senegal",
      "distance": "2 km to city",
      "review": 90,
      "price": 200,
    },
    {
      "image": "images/hotel4.png",
      "name": "King Fad Place",
      "place": "Dakar, Senegal",
      "distance": "2 km to city",
      "review": 80,
      "price": 180,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SearchSection(),
            HotelSection(hotels: hotels),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: d_green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Tips",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Icon(Icons.arrow_back, color: Colors.black),
      centerTitle: true,
      title: Text(
        "Explore",
        style: GoogleFonts.nunito(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: const [
        Icon(Icons.favorite_border, color: Colors.black),
        SizedBox(width: 10),
        Icon(Icons.location_on, color: Colors.black),
        SizedBox(width: 10),
      ],
    );
  }
}

class SearchSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 5)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Dakar, Senegal",
                    border: InputBorder.none,
                  ),
                ),
              ),

              // 🔴 PLUS DE NAVIGATION ICI
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: d_green,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.search, color: Colors.white),
              ),
            ],
          ),

          SizedBox(height: 10),

          // 🔥 CLIQUER ICI POUR CALENDAR
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CalendarPage()),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("12 Dec - 22 Dec"),
                Text("1 Room - 2 Adults"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HotelSection extends StatelessWidget {
  final List<Map> hotels;

  const HotelSection({required this.hotels});

  @override
  Widget build(BuildContext context) {
    return Column(children: hotels.map((hotel) => HotelCard(hotel)).toList());
  }
}

class HotelCard extends StatefulWidget {
  final Map hotelData;

  const HotelCard(this.hotelData);

  @override
  _HotelCardState createState() => _HotelCardState();
}

class _HotelCardState extends State<HotelCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  image: DecorationImage(
                    image: AssetImage(widget.hotelData['image']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Positioned(
                top: 10,
                right: 10,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isLiked = !isLiked;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      color: d_green,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.hotelData['name'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("\$${widget.hotelData['price']}"),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      widget.hotelData['place'],
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.location_on, size: 14, color: d_green),
                    Text(
                      widget.hotelData['distance'],
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.star, color: d_green, size: 14),
                    Icon(Icons.star, color: d_green, size: 14),
                    Icon(Icons.star, color: d_green, size: 14),
                    Icon(Icons.star, color: d_green, size: 14),
                    Icon(Icons.star_border, color: d_green, size: 14),
                    SizedBox(width: 5),
                    Text(
                      "${widget.hotelData['review']} reviews",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
