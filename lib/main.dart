import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Makanan Favorit',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color.fromARGB(255, 0, 0, 0),
        useMaterial3: true,
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentHero = 0;

  final List<String> heroImages = const [
    // Sample posters from TMDB (publicly available images)
    'https://assets.unileversolutions.com/recipes-v2/258055.jpg',
    'https://assets.pikiran-rakyat.com/crop/0x0:0x0/720x0/webp/photo/2023/10/18/591692208.jpeg',
    'https://upload.wikimedia.org/wikipedia/commons/1/16/Mie_Ayam_Pangsit_Goreng.jpg',
  ];

  final List<String> enak = const [
    'https://upload.wikimedia.org/wikipedia/commons/1/16/Mie_Ayam_Pangsit_Goreng.jpg',
    'https://asset.kompas.com/crops/VcgvggZKE2VHqIAUp1pyHFXXYCs=/202x66:1000x599/1200x800/data/photo/2023/05/07/6456a450d2edd.jpg',
    'https://assets.pikiran-rakyat.com/crop/0x0:0x0/720x0/webp/photo/2023/10/18/591692208.jpeg',
    'https://upload.wikimedia.org/wikipedia/commons/1/16/Mie_Ayam_Pangsit_Goreng.jpg',
    'https://asset.kompas.com/crops/VcgvggZKE2VHqIAUp1pyHFXXYCs=/202x66:1000x599/1200x800/data/photo/2023/05/07/6456a450d2edd.jpg',
    'https://assets.pikiran-rakyat.com/crop/0x0:0x0/720x0/webp/photo/2023/10/18/591692208.jpeg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Text(
                  'My Favorite Makanan I',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(title: 'Top Besto'),
                    const SizedBox(height: 8),
                    _HeroCarousel(
                      images: heroImages,
                      onPageChanged: (index) =>
                          setState(() => _currentHero = index),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: _Dots(
                        count: heroImages.length,
                        index: _currentHero,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: _PosterStrip(title: 'Enak Bangett', posters: enak),
            ),

            SliverPadding(padding: const EdgeInsets.only(bottom: 24)),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 4, height: 18, color: Colors.blue),
        const SizedBox(width: 8),
        Text(title, style: Theme.of(context).textTheme.titleMedium),
      ],
    );
  }
}

class _HeroCarousel extends StatelessWidget {
  final List<String> images;
  final void Function(int) onPageChanged;
  const _HeroCarousel({required this.images, required this.onPageChanged});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 200,
              viewportFraction: 1,
              autoPlay: true,
              onPageChanged: (index, reason) => onPageChanged(index),
            ),
            items: images.map((url) {
              return Builder(
                builder: (context) {
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      _FadeInImage(url: url),
                      // top gradient bar similar to screenshot
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          height: 36,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xCC1A1A1A), Colors.transparent],
                            ),
                          ),
                          child: const Center(
                            child: Text(
                              'Top Enak',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            }).toList(),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 40,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xAA000000), Colors.transparent],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FadeInImage extends StatelessWidget {
  final String url;
  const _FadeInImage({required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: const Color(0xFF151518),
          alignment: Alignment.center,
          child: const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (_, __, ___) => Container(
        color: const Color(0xFF151518),
        alignment: Alignment.center,
        child: const Icon(Icons.broken_image_outlined),
      ),
    );
  }
}

class _PosterStrip extends StatelessWidget {
  final String title;
  final List<String> posters;
  const _PosterStrip({required this.title, required this.posters});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 0, top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(title: title),
          const SizedBox(height: 12),
          SizedBox(
            height: 160,
            child: ListView.separated(
              padding: const EdgeInsets.only(right: 16),
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, i) => _PosterCard(imageUrl: posters[i]),
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemCount: posters.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  final int count;
  final int index;
  const _Dots({required this.count, required this.index});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 10 : 6,
          height: isActive ? 10 : 6,
          decoration: BoxDecoration(
            color: isActive ? Colors.blue : Colors.white38,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}

class _PosterCard extends StatelessWidget {
  final String imageUrl;
  const _PosterCard({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 110,
            height: 140,
            color: const Color(0xFF1E1E22),
            child: _FadeInImage(url: imageUrl),
          ),
        ),
        const SizedBox(height: 6),
        Container(width: 110, height: 4, color: Colors.blue),
      ],
    );
  }
}
