import 'package:artistic_exploration/resources/app_assets.dart';

class PaintingsModel {
  final String image;
  final String title;
  final String price;

  PaintingsModel({
    required this.image,
    required this.title,
    required this.price,
  });
}

List<PaintingsModel> paintingsList = [
  PaintingsModel(
    image: AppAssets.pic1,
    title: "The Starry Night",
    price: "100",
  ),
  PaintingsModel(
    image: AppAssets.pic2,
    title: "Mona Lisa",
    price: "200",
  ),
  PaintingsModel(
    image: AppAssets.pic3,
    title: "The Scream",
    price: "150",
  ),
  PaintingsModel(
    image: AppAssets.pic4,
    title: "The Starry Night",
    price: "100",
  ),
  PaintingsModel(
    image: AppAssets.pic5,
    title: "Mona Lisa",
    price: "200",
  ),
  PaintingsModel(
    image: AppAssets.pic6,
    title: "The Scream",
    price: "150",
  ),
];
