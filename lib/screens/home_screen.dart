import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/screens/news_details_screen.dart';

import '../components/category_card.dart';
import '../components/drawer.dart';
import '../data/category_card_data.dart';
import '../util/app_text_styles.dart';

class HomeScreen extends StatefulWidget {
  static final String routName = "HomeScreen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearch = false;
  List<CategoryModel> filteredUsers = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredUsers = categories;
  }

  void filterCategory(String searchValue) {
    searchValue = searchValue.toLowerCase().trim();
    setState(() {
      filteredUsers = categories.where((category) {
        return category.title.toLowerCase().contains(searchValue);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
          setState(() {
            isSearch = false;
          });
        },
        child: Scaffold(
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
            title: isSearch == false
                ? Text(
                    "homeTitle".tr(),
                    style: AppTextStyles.medium20.copyWith(
                      color: colors.onPrimary,
                    ),
                  )
                : TextField(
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
                      return filterCategory(value);
                    },
                  ),
            centerTitle: true,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isSearch = !isSearch;
                    });
                  },
                  child: Icon(Icons.search, color: colors.onPrimary),
                ),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  "subHeader".tr(),
                  style: AppTextStyles.medium20.copyWith(
                    color: colors.onPrimary,
                  ),
                ),

                SizedBox(height: 10),
                Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      final CategoryModel categoryCard = filteredUsers[index];
                      return CategoryCard(
                        title: categoryCard.title.tr(),
                        image: categoryCard.image,
                        id: categoryCard.id,
                        isLeft: index.isEven ? true : false,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            NewsDetailsScreen.routName,
                            arguments: categoryCard.id,
                          );
                        },
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 12);
                    },
                    itemCount: filteredUsers.length,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
