import 'package:artistic_exploration/resources/app_assets.dart';

class PaintingsModel {
  final String image;
  final String title;
  final String price;
  final String description;
  List dimensions = [];

  PaintingsModel({
    required this.image,
    required this.title,
    required this.price,
    required this.description,
    required this.dimensions,
  });
}

List<PaintingsModel> paintingsList = [
  PaintingsModel(
    image: AppAssets.pic1,
    title: "The Starry Night",
    price: "100.00",
    description:
        "A famous oil painting by Vincent van Gogh, showing a swirling night sky over a quiet village.",
    dimensions: ["73 x 92", "29 x 36"],
  ),
  PaintingsModel(
    image: AppAssets.pic2,
    title: "Mona Lisa",
    price: "200",
    description:
        "A renowned portrait by Leonardo da Vinci, known for its mysterious expression and artistic mastery.",
    dimensions: ["77 x 53", "30 x 21"],
  ),
  PaintingsModel(
    image: AppAssets.pic3,
    title: "The Scream",
    price: "150",
    description:
        "An iconic artwork by Edvard Munch, representing deep anxiety and emotional intensity.",
    dimensions: ["91 x 73", "36 in x 29"],
  ),
  PaintingsModel(
    image: AppAssets.pic4,
    title: "The Starry Night",
    price: "100.00",
    description:
        "Depicts a glowing night sky filled with movement, painted during van Gogh’s time in an asylum.",
    dimensions: ["73 x 92", "29 x 36"],
  ),
  PaintingsModel(
    image: AppAssets.pic5,
    title: "Mona Lisa",
    price: "200",
    description:
        "A timeless Renaissance painting admired for its subtle smile and realistic detail.",
    dimensions: ["77 x 53", "30 in x 21"],
  ),
  PaintingsModel(
    image: AppAssets.pic6,
    title: "The Scream",
    price: "150",
    description:
        "A powerful expressionist piece capturing fear and psychological tension.",
    dimensions: ["91 x 73", "36 x 29"],
  ),
];
