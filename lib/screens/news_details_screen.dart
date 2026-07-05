import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/components/drawer.dart';
import 'package:news/widgets/main_error_widget.dart';
import 'package:news/widgets/main_loading_widget.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../api/api_manager.dart';
import '../sources/source_tab.dart';
import '../util/app_text_styles.dart';

class NewsDetailsScreen extends StatefulWidget {
  static final String routName = "NewsDetails";
  const NewsDetailsScreen({super.key});

  @override
  State<NewsDetailsScreen> createState() => _NewsDetailsScreenState();
}

class _NewsDetailsScreenState extends State<NewsDetailsScreen> {
  TextEditingController searchController = TextEditingController();
  final fifteenMinutesAgo = DateTime.now().subtract(Duration(minutes: 15));
  int currentTab = 0;
  bool isSearch = false;
  String searchQuery = "";
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final categoryId =
        ModalRoute.of(context)?.settings.arguments as String? ?? "general";
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: colors.onPrimary),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        title: isSearch
            ? TextField(
                style: TextStyle(color: colors.onPrimary),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: colors.onPrimary),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  hintText: "Search for news",
                  hintStyle: AppTextStyles.bold16.copyWith(
                    color: colors.onPrimary,
                  ),

                  filled: true,
                  fillColor: colors.primary,
                ),
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.toLowerCase().trim();
                  });
                },
              )
            : Text(
                categoryId.toUpperCase(),
                style: AppTextStyles.medium20.copyWith(color: colors.onPrimary),
              ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isSearch = !isSearch;
                  searchQuery = "";
                });
              },
              child: Icon(Icons.search, color: colors.onPrimary),
            ),
          ),
        ],
      ),
      body: FutureBuilder(
        future: ApiManager.getNewsCategory(categoryId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return MainLoadingWidget();
          } else if (snapshot.hasError) {
            return MainErrorWidget(
              buttonText: "Try Again",
              errorMessage: "Something went wrong",
              onPressed: () {
                setState(() {
                  ApiManager.getNewsCategory(categoryId);
                });
              },
            );
          }
          if (snapshot.data?.status != "ok") {
            return MainErrorWidget(
              buttonText: "Try Again",
              errorMessage: snapshot.data!.message!,
              onPressed: () {
                setState(() {});
              },
            );
          }
          var categoriesApiList = snapshot.data?.sources ?? [];
          return DefaultTabController(
            length: categoriesApiList.length,
            child: NewsTabView(
              categoriesApiList: categoriesApiList,
              searchQuery: searchQuery,
            ),
          );
        },
      ),
    );
  }
}

class NewsTabView extends StatefulWidget {
  final List categoriesApiList;
  final String searchQuery;
  const NewsTabView({
    super.key,
    required this.categoriesApiList,
    required this.searchQuery,
  });

  @override
  State<NewsTabView> createState() => _NewsTabViewState();
}

class _NewsTabViewState extends State<NewsTabView> {
  int currentTab = 0;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        TabBar(
          isScrollable: true,
          indicatorColor: Colors.transparent,
          dividerColor: Colors.transparent,
          tabAlignment: .start,
          onTap: (index) {
            setState(() {
              currentTab = index;
            });
          },
          tabs: [
            for (var i = 0; i < widget.categoriesApiList.length; i++)
              Column(
                children: [
                  CategoryTab(
                    category: widget.categoriesApiList[i],
                    isSelected: currentTab == i,
                  ),
                  Container(
                    width: 100,
                    height: 3,
                    color: currentTab == i ? Colors.red : Colors.transparent,
                  ),
                ],
              ),
          ],
        ),
        SizedBox(height: 16),
        Expanded(
          child: FutureBuilder(
            future: ApiManager.getNewsSource(
              widget.categoriesApiList[currentTab].id ?? "",
            ),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return MainLoadingWidget();
              } else if (snapshot.hasError) {
                return MainErrorWidget(
                  buttonText: "Try Again",
                  errorMessage: "Something went wrong",
                  onPressed: () {
                    setState(() {
                      ApiManager.getNewsSource(
                        widget.categoriesApiList[currentTab].id ?? "",
                      );
                    });
                  },
                );
              }
              if (snapshot.data?.status == "Something went wrong") {
                return MainErrorWidget(
                  buttonText: "Try Again",
                  errorMessage: snapshot.data!.message!,
                  onPressed: () {
                    setState(() {
                      ApiManager.getNewsSource(
                        widget.categoriesApiList[currentTab].id ?? "",
                      );
                    });
                  },
                );
              }
              var newsList = snapshot.data?.articles ?? [];
              var filteredNewsList = newsList.where((news) {
                if (widget.searchQuery.isEmpty) return true;
                final title = news.title?.toLowerCase() ?? "";
                return title.contains(widget.searchQuery);
              }).toList();
              if (filteredNewsList.isEmpty) {
                return Center(
                  child: Text(
                    widget.searchQuery.isEmpty
                        ? "No news available"
                        : "No results found '${widget.searchQuery}'",
                    style: AppTextStyles.medium14.copyWith(
                      color: colors.secondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return ListView.builder(
                itemCount: filteredNewsList.length,
                itemBuilder: (context, index) {
                  var news = filteredNewsList[index];
                  return GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return Container(
                            padding: EdgeInsets.all(14),
                            child: Column(
                              mainAxisSize: .min,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      snapshot.data!.articles![index].urlToImage
                                          .toString(),
                                      width: .infinity,
                                      height: 345,
                                      fit: .cover,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  snapshot.data!.articles![index].content
                                      .toString(),
                                  style: AppTextStyles.bold14,
                                  maxLines: 10,
                                ),
                                SizedBox(height: 10),
                                SizedBox(
                                  width: .infinity,
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: colors.onPrimary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      "View Full Article",
                                      style: AppTextStyles.bold14.copyWith(
                                        color: colors.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: colors.onPrimary, width: 2),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                height: 200,
                                width: .infinity,
                                fit: .cover,
                                imageUrl: news.urlToImage ?? "",
                                placeholder: (context, url) =>
                                    MainLoadingWidget(),
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.error),
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              news.title!,
                              style: AppTextStyles.bold16.copyWith(
                                color: colors.onPrimary,
                              ),
                            ),
                            SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    "By :${newsList[index].author ?? "Unknown"}",
                                    style: AppTextStyles.medium14.copyWith(
                                      color: colors.secondary,
                                      fontSize: 12,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Text(
                                  timeago.format(
                                    DateTime.parse(news.publishedAt ?? ""),
                                  ),

                                  style: AppTextStyles.medium14.copyWith(
                                    color: colors.secondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }
}
