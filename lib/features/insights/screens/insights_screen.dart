import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../core/routing/app_navigation.dart';
import '../../../core/localization/app_strings.dart';
import '../models/article_model.dart';
import 'article_list_screen.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({Key? key}) : super(key: key);

  /// Semua teks diambil dari app_strings.dart lewat key 'ins_*'.
  /// Dipanggil dari build(), jadi context.tr aman dipakai (ikut watch bahasa).
  List<InsightSection> _getSampleData(BuildContext context) {
    String t(String key) => context.tr(key);

    return [
      InsightSection(
        title: t('ins_s1'),
        categories: [
          InsightCategory(
            title: t('ins_c1'),
            bannerImage: "assets/images/cycle.jpg",
            articles: [
              Article(
                title: t('ins_a1_title'),
                summary: t('ins_a1_summary'),
                content: t('ins_a1_content'),
                imageUrl: "assets/images/menstrual_cycle.jpeg",
                category: t('ins_c1'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c2'),
            bannerImage: "assets/images/hormone_balance.jpeg",
            articles: [
              Article(
                title: t('ins_a2_title'),
                summary: t('ins_a2_summary'),
                content: t('ins_a2_content'),
                imageUrl: "assets/images/hormones1.jpeg",
                category: t('ins_c2'),
              ),
              Article(
                title: t('ins_a3_title'),
                summary: t('ins_a3_summary'),
                content: t('ins_a3_content'),
                imageUrl: "assets/images/hormones2.jpeg",
                category: t('ins_c2'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c3'),
            bannerImage: "assets/images/cervical_mucus.jpeg",
            articles: [
              Article(
                title: t('ins_a4_title'),
                summary: t('ins_a4_summary'),
                content: t('ins_a4_content'),
                imageUrl: "assets/images/cervical2.jpeg",
                category: t('ins_c3'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c4'),
            bannerImage: "assets/images/bbt.jpeg",
            articles: [
              Article(
                title: t('ins_a5_title'),
                summary: t('ins_a5_summary'),
                content: t('ins_a5_content'),
                imageUrl: "https://images.unsplash.com/photo-1584017911766-d451b3d0e843?q=80&w=600&auto=format&fit=crop",
                category: t('ins_c4'),
              ),
            ],
          ),
        ],
      ),
      InsightSection(
        title: t('ins_s2'),
        categories: [
          InsightCategory(
            title: t('ins_c5'),
            bannerImage: "assets/images/irregular.jpeg",
            articles: [
              Article(
                title: t('ins_a6_title'),
                summary: t('ins_a6_summary'),
                content: t('ins_a6_content'),
                imageUrl: "assets/images/irregular2.jpeg",
                category: t('ins_c5'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c6'),
            bannerImage: "assets/images/delayed.jpeg",
            articles: [
              Article(
                title: t('ins_a7_title'),
                summary: t('ins_a7_summary'),
                content: t('ins_a7_content'),
                imageUrl: "assets/images/delayed2.jpeg",
                category: t('ins_c6'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c7'),
            bannerImage: "assets/images/spotting.jpeg",
            articles: [
              Article(
                title: t('ins_a8_title'),
                summary: t('ins_a8_summary'),
                content: t('ins_a8_content'),
                imageUrl: "assets/images/spotting2.jpeg",
                category: t('ins_c7'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c8'),
            bannerImage: "assets/images/heavy_bleeding.jpeg",
            articles: [
              Article(
                title: t('ins_a9_title'),
                summary: t('ins_a9_summary'),
                content: t('ins_a9_content'),
                imageUrl: "assets/images/heavy1.jpeg",
                category: t('ins_c8'),
              ),
            ],
          ),
        ],
      ),
      InsightSection(
        title: t('ins_s3'),
        categories: [
          InsightCategory(
            title: t('ins_c9'),
            bannerImage: "assets/images/cramps.jpeg",
            articles: [
              Article(
                title: t('ins_a10_title'),
                summary: t('ins_a10_summary'),
                content: t('ins_a10_content'),
                imageUrl: "assets/images/cramps1.jpeg",
                category: t('ins_c9'),
              ),
              Article(
                title: t('ins_a11_title'),
                summary: t('ins_a11_summary'),
                content: t('ins_a11_content'),
                imageUrl: "assets/images/cramps2.jpeg",
                category: t('ins_c9'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c10'),
            bannerImage: "assets/images/moodSwing.jpeg",
            articles: [
              Article(
                title: t('ins_a12_title'),
                summary: t('ins_a12_summary'),
                content: t('ins_a12_content'),
                imageUrl: "assets/images/mood.jpeg",
                category: t('ins_c10'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c11'),
            bannerImage: "https://images.unsplash.com/photo-1498837167922-ddd27525d352?q=80&w=600&auto=format&fit=crop",
            articles: [
              Article(
                title: t('ins_a13_title'),
                summary: t('ins_a13_summary'),
                content: t('ins_a13_content'),
                imageUrl: "https://images.unsplash.com/photo-1498837167922-ddd27525d352?q=80&w=600&auto=format&fit=crop",
                category: t('ins_c11'),
              ),
            ],
          ),
          InsightCategory(
            title: t('ins_c12'),
            bannerImage: "assets/images/Calm.jpeg",
            articles: [
              Article(
                title: t('ins_a14_title'),
                summary: t('ins_a14_summary'),
                content: t('ins_a14_content'),
                imageUrl: "https://images.unsplash.com/photo-1518611012118-696072aa579a?q=80&w=600&auto=format&fit=crop",
                category: t('ins_c12'),
              ),
            ],
          ),
        ],
      ),
    ];
  }

  Widget _buildBannerImage(String path) {
    if (path.startsWith('assets/')) {
      return Image.asset(
        path,
        height: 180,
        width: 220,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 180,
            width: 220,
            color: Colors.grey[200],
            child: const Icon(Icons.broken_image, color: Colors.grey, size: 40),
          );
        },
      );
    }
    return Image.network(
      path,
      height: 180,
      width: 220,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          height: 180,
          width: 220,
          color: Colors.grey[200],
          child: const Icon(Icons.image_not_supported, color: Colors.grey, size: 40),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // context.tr di dalam _getSampleData sudah memantau perubahan bahasa
    final sections = _getSampleData(context);
    // Supaya layar digambar ulang saat tema berganti
    context.watchTheme();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                child: Text(
                  context.tr('nav_insights'),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D2B4E),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: sections.length,
                  itemBuilder: (context, sectionIdx) {
                    final section = sections[sectionIdx];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                          child: Text(
                            section.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 270,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            physics: const AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics(),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: section.categories.length,
                            itemBuilder: (context, catIdx) {
                              final cat = section.categories[catIdx];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ArticleListScreen(category: cat),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 220,
                                  margin: const EdgeInsets.only(right: 18),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: _buildBannerImage(cat.bannerImage),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        cat.title,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF333333),
                                          height: 1.2,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    );
                  },
                ),
              ),
              AppBottomNavBar(
                currentTab: AppNavTab.insights,
                onTabSelected: (tab) => handleAppNavTap(context, tab),
              ),
            ],
          ),
        ),
      ),
    );
  }
}