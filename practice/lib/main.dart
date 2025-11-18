import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: SeasonsPage()
    ),
  );
}

enum Season { winter, spring, summer, fall }

Season nextSeason(Season current) {
  if (current == Season.winter) return Season.spring;
  if (current == Season.spring) return Season.summer;
  if (current == Season.summer) return Season.fall;
  return Season.winter;
}

String seasonImage(Season season) {
  switch (season) {
    case Season.winter:
      return 'assets/winter.png';
    case Season.spring:
      return 'assets/spring.png';
    case Season.summer:
      return 'assets/summer.png';
    case Season.fall:
      return 'assets/fall.png';
  }
}

String seasonName(Season season) {
  switch (season) {
    case Season.winter:
      return "Winter";
    case Season.spring:
      return "Spring";
    case Season.summer:
      return "Summer";
    case Season.fall:
      return "Fall";
  }
}

class SeasonsPage extends StatelessWidget {
  const SeasonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              "SEASONS",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SeasonCard(country: "France", initialSeason: Season.winter),
                SizedBox(width: 20),
                SeasonCard(country: "Cambodia", initialSeason: Season.summer),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SeasonCard extends StatefulWidget {
  final String country;
  final Season initialSeason;

  const SeasonCard({
    super.key,
    required this.country,
    required this.initialSeason,
  });

  @override
  State<SeasonCard> createState() => _SeasonCardState();
}

class _SeasonCardState extends State<SeasonCard> {
  late Season currentSeason;

  @override
  void initState() {
    super.initState();
    currentSeason = widget.initialSeason;
  }

  void changeSeason() {
    setState(() {
      currentSeason = nextSeason(currentSeason);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: changeSeason,
      child: Container(
        width: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black26),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                seasonImage(currentSeason),
                height: 400,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.country.toUpperCase(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                seasonName(currentSeason),
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
