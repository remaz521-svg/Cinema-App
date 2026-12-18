import 'package:flutter/material.dart';
import 'package:moive_app/data/movie_mock_data.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  // ألوان تطبيق سينما الموحدة.
  static const Color purple = Color(0xFF8B5CF6);
  static const Color background = Color(0xFF0D0B14);
  static const Color cardColor = Color(0xFF211B32);
  static const Color secondaryText = Color(0xFFA8A2B3);
  static const Color ratingColor = Color(0xFFFFC857);

  // متحكم البحث.
  final TextEditingController searchController = TextEditingController();

  // التصنيف المحدد حالياً.
  String selectedGenre = 'الكل';

  // استخراج التصنيفات.
  List<String> get genres {
    return [
      'الكل',
      ...MovieMockData.genres.values.map((genre) => genre.toString()).toSet(),
    ];
  }

  // فلترة الأفلام حسب الاسم والتصنيف.
  List<Map<String, dynamic>> get filteredMovies {
    final search = searchController.text.trim().toLowerCase();

    return MovieMockData.rawMoviesList.where((movie) {
      final title = movie['title']?.toString().toLowerCase() ?? '';

      final matchesSearch = title.contains(search);

      final matchesGenre =
          selectedGenre == 'الكل' ||
          ((movie['genre_ids'] as List?) ?? []).any((id) {
            return MovieMockData.genres[id] == selectedGenre;
          });

      return matchesSearch && matchesGenre;
    }).toList();
  }

  @override
  void dispose() {
    // تنظيف متحكم البحث.
    searchController.dispose();
    super.dispose();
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
    final movies = filteredMovies;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // عنوان الصفحة.
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 5),
                child: Text(
                  'استكشف الأفلام',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'اكتشف أفلامك المفضلة',
                  style: TextStyle(color: secondaryText, fontSize: 14),
                ),
              ),

              const SizedBox(height: 20),

              // مربع البحث.
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: TextField(
                  controller: searchController,
                  onChanged: (_) => setState(() {}),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'ابحث عن فيلمك المفضل...',
                    hintStyle: const TextStyle(
                      color: secondaryText,
                      fontSize: 14,
                    ),
                    prefixIcon: const Icon(Icons.search, color: purple),
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close, color: secondaryText),
                          )
                        : null,
                    filled: true,
                    fillColor: cardColor,
                    contentPadding: const EdgeInsets.symmetric(vertical: 17),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(17),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(17),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(17),
                      borderSide: const BorderSide(color: purple, width: 1.5),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // عنوان التصنيفات.
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'التصنيفات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // أزرار التصنيفات.
              SizedBox(
                height: 43,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  itemCount: genres.length,
                  itemBuilder: (context, index) {
                    final genre = genres[index];
                    final isSelected = selectedGenre == genre;

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: ChoiceChip(
                        label: Text(genre),
                        selected: isSelected,
                        showCheckmark: false,
                        backgroundColor: cardColor,
                        selectedColor: purple,
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : secondaryText,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                        onSelected: (_) {
                          setState(() {
                            selectedGenre = genre;
                          });
                        },
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // عدد الأفلام.
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Text(
                      'جميع الأفلام',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${movies.length} فيلم',
                      style: const TextStyle(
                        color: secondaryText,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // شبكة الأفلام.
              Expanded(
                child: movies.isEmpty
                    ? _emptyState()
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(15, 5, 15, 20),
                        itemCount: movies.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.58,
                              crossAxisSpacing: 13,
                              mainAxisSpacing: 16,
                            ),
                        itemBuilder: (context, index) {
                          return movieCard(movies[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // بطاقة الفيلم.
  Widget movieCard(Map<String, dynamic> movie) {
    final image = posterUrl(movie['poster_path']);

    final rating =
        double.tryParse(movie['vote_average']?.toString() ?? '0') ?? 0;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(17),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة الفيلم.
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: image.isEmpty
                  ? placeholder()
                  : Image.network(
                      image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => placeholder(),
                    ),
            ),
          ),

          // معلومات الفيلم.
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie['title']?.toString() ?? 'بدون عنوان',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    const Icon(Icons.star, color: ratingColor, size: 18),
                    const SizedBox(width: 5),
                    Text(
                      rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: secondaryText,
                        fontSize: 13,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.movie_outlined, color: purple, size: 17),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // رسالة عند عدم وجود أفلام.
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.movie_filter_outlined, color: purple, size: 65),
          const SizedBox(height: 15),
          const Text(
            'لا توجد أفلام مطابقة',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'جرب البحث باسم آخر أو اختر تصنيفاً مختلفاً',
            textAlign: TextAlign.center,
            style: TextStyle(color: secondaryText, fontSize: 13),
          ),
          const SizedBox(height: 18),
          TextButton(
            onPressed: () {
              searchController.clear();
              setState(() {
                selectedGenre = 'الكل';
              });
            },
            child: const Text(
              'إعادة ضبط البحث',
              style: TextStyle(color: purple),
            ),
          ),
        ],
      ),
    );
  }

  // صورة بديلة إذا لم يتم تحميل صورة الفيلم.
  Widget placeholder() {
    return Container(
      color: background,
      child: const Center(child: Icon(Icons.movie, color: purple, size: 45)),
    );
  }
}
