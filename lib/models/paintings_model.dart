import 'package:artistic_exploration/resources/app_assets.dart';

class PaintingsModel {
  final String image;
  final String title;
  final String price;
  final String description;

  PaintingsModel({
    required this.image,
    required this.title,
    required this.price,
    required this.description,
  });
}

List<PaintingsModel> paintingsList = [
  PaintingsModel(
    image: AppAssets.pic1,
    title: "The Starry Night",
    price: "100.00",
    description:
        "A famous oil painting by Vincent van Gogh, showing a swirling night sky over a quiet village.",
  ),
  PaintingsModel(
    image: AppAssets.pic2,
    title: "Mona Lisa",
    price: "200",
    description:
        "A renowned portrait by Leonardo da Vinci, known for its mysterious expression and artistic mastery.",
  ),
  PaintingsModel(
    image: AppAssets.pic3,
    title: "The Scream",
    price: "150",
    description:
        "An iconic artwork by Edvard Munch, representing deep anxiety and emotional intensity.",
  ),
  PaintingsModel(
    image: AppAssets.pic4,
    title: "The Starry Night",
    price: "100.00",
    description:
        "Depicts a glowing night sky filled with movement, painted during van Gogh’s time in an asylum.",
  ),
  PaintingsModel(
    image: AppAssets.pic5,
    title: "Mona Lisa",
    price: "200",
    description:
        "A timeless Renaissance painting admired for its subtle smile and realistic detail.",
  ),
  PaintingsModel(
    image: AppAssets.pic6,
    title: "The Scream",
    price: "150",
    description:
        "A powerful expressionist piece capturing fear and psychological tension.",
  ),
];
