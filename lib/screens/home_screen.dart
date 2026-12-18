import 'package:flutter/material.dart';
import 'package:moive_app/data/movie_mock_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // ألوان تطبيق سينما.
  static const Color purple = Color(0xFF8B5CF6);
  static const Color background = Color(0xFF0D0B14);
  static const Color cardColor = Color(0xFF211B32);
  static const Color secondaryText = Color(0xFFA8A2B3);
  static const Color ratingColor = Color(0xFFFFC857);

  // قراءة تقييم الفيلم.
  double getRating(Map<String, dynamic> movie) {
    return double.tryParse(movie['vote_average']?.toString() ?? '0') ?? 0;
  }

  // تجهيز رابط صورة الفيلم.
  String posterUrl(dynamic path) {
    final image = path?.toString() ?? '';

    if (image.isEmpty) return '';

    if (image.startsWith('http')) return image;

    return 'https://image.tmdb.org/t/p/w500$image';
  }

  @override
  Widget build(BuildContext context) {
    final movies = MovieMockData.rawMoviesList;

    if (movies.isEmpty) {
      return const Scaffold(
        backgroundColor: background,
        body: Center(
          child: Text(
            'لا توجد أفلام حالياً',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    // الفيلم المميز.
    final featured = movies.first;

    // ترتيب الأفلام حسب التقييم.
    final topRated = [...movies]
      ..sort((a, b) => getRating(b).compareTo(getRating(a)));

    // استخراج تصنيف الأكشن.
    final actionIds = MovieMockData.genres.entries
        .where((entry) {
          final name = entry.value.toString().toLowerCase();
          return name.contains('أكشن') || name.contains('action');
        })
        .map((entry) => entry.key)
        .toSet();

    // فلترة أفلام الأكشن.
    final actionMovies = movies.where((movie) {
      final ids = movie['genre_ids'];

      if (ids is! List) return false;

      return ids.any((id) => actionIds.contains(id));
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              // رأس الصفحة.
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
                  child: Row(
                    children: [
                      const Icon(Icons.movie_filter, color: purple, size: 32),
                      const SizedBox(width: 10),
                      const Text(
                        'سينما',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        'عالمك السينمائي',
                        style: TextStyle(color: secondaryText, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),

              // الفيلم الرئيسي.
              SliverToBoxAdapter(child: featuredMovie(featured)),

              // الأعلى تقييماً.
              SliverToBoxAdapter(
                child: movieSection(
                  title: 'الأعلى تقييماً',
                  icon: Icons.star,
                  movies: topRated.take(10).toList(),
                ),
              ),

              // أفلام الأكشن.
              if (actionMovies.isNotEmpty)
                SliverToBoxAdapter(
                  child: movieSection(
                    title: 'أفلام الأكشن',
                    icon: Icons.local_fire_department,
                    movies: actionMovies,
                  ),
                ),

              const SliverToBoxAdapter(child: SizedBox(height: 30)),
            ],
          ),
        ),
      ),
    );
  }

  // بطاقة الفيلم المميز.
  Widget featuredMovie(Map<String, dynamic> movie) {
    final image = posterUrl(movie['poster_path']);

    return Container(
      height: 440,
      margin: const EdgeInsets.symmetric(horizontal: 15),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (image.isNotEmpty)
            Image.network(
              image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => placeholder(),
            )
          else
            placeholder(),

          // تدرج لوني أسفل الصورة.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0x880D0B14), background],
              ),
            ),
          ),

          Positioned(
            right: 20,
            left: 20,
            bottom: 25,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: purple,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'اختيار سينما اليوم',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  movie['title']?.toString() ?? 'فيلم مميز',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                ratingRow(movie),

                const SizedBox(height: 20),

                SizedBox(
                  width: 165,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // اربط الزر بصفحة تفاصيل الفيلم لاحقاً.
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: purple,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.info_outline),
                    label: const Text('عرض التفاصيل'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // قسم عرض الأفلام بشكل أفقي.
  Widget movieSection({
    required String title,
    required IconData icon,
    required List movies,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Icon(icon, color: ratingColor, size: 24),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            height: 270,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                final image = posterUrl(movie['poster_path']);

                return Container(
                  width: 145,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: image.isEmpty
                              ? placeholder()
                              : Image.network(
                                  image,
                                  width: 145,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => placeholder(),
                                ),
                        ),
                      ),

                      const SizedBox(height: 9),

                      Text(
                        movie['title']?.toString() ?? 'بدون عنوان',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      ratingRow(movie),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // عرض تقييم الفيلم.
  Widget ratingRow(Map<String, dynamic> movie) {
    return Row(
      children: [
        const Icon(Icons.star, color: ratingColor, size: 18),
        const SizedBox(width: 5),
        Text(
          getRating(movie).toStringAsFixed(1),
          style: const TextStyle(color: secondaryText, fontSize: 13),
        ),
      ],
    );
  }

  // صورة بديلة عند فشل تحميل الصورة.
  Widget placeholder() {
    return Container(
      width: double.infinity,
      color: cardColor,
      child: const Center(child: Icon(Icons.movie, color: purple, size: 45)),
    );
  }
}
