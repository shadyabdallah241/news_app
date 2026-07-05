class CategoryModel {
  final String id;
  final String title;
  final String image;
  final bool? isLeft;

  CategoryModel({
    required this.title,
    required this.image,
    required this.id,
    this.isLeft,
  });
}

List<CategoryModel> categories = [
  CategoryModel(
    title: "categoryGeneral",
    image: "assets/images/earth.png",
    id: 'general',
  ),
  CategoryModel(
    title: "categoryBusiness",
    image: "assets/images/hand.png",
    id: 'business',
  ),
  CategoryModel(
    title: "categorySports",
    image: "assets/images/messi.png",
    id: 'sports',
  ),
  CategoryModel(
    title: "categoryTechnology",
    image: "assets/images/ardunio.png",
    id: 'technology',
  ),
  CategoryModel(
    title: "categoryScience",
    image: "assets/images/micro.png",
    id: 'science',
  ),
  CategoryModel(
    title: "categoryMedicine",
    image: "assets/images/doctor.png",
    id: 'health',
  ),
  CategoryModel(
    title: "categoryEntertainment",
    image: "assets/images/popcorn.png",
    id: 'entertainment',
  ),
];
