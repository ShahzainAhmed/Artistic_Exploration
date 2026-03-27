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
    price: "100",
    description:
        "The Starry Night is an oil on canvas painting by Dutch Post-Impressionist painter Vincent van Gogh. Painted in June 1889, it depicts the view from the east-facing window of his asylum room at Saint-Rémy-de-Provence, just before sunrise, with the addition of an idealized village.",
  ),
  PaintingsModel(
    image: AppAssets.pic2,
    title: "Mona Lisa",
    price: "200",
    description:
        "The Mona Lisa is a half-length portrait painting by the Italian Renaissance artist Leonardo da Vinci. It is considered an archetypal masterpiece of the Italian Renaissance and has been described as 'the best known, the most visited, the most written about, the most sung about, the most parodied work of art in the world.'",
  ),
  PaintingsModel(
    image: AppAssets.pic3,
    title: "The Scream",
    price: "150",
    description:
        "The Scream is the popular name given to a composition created by Norwegian Expressionist artist Edvard Munch in 1893. The agonized face has become one of the most iconic images of art, seen as symbolizing the anxiety of",
  ),
  PaintingsModel(
    image: AppAssets.pic4,
    title: "The Starry Night",
    price: "100",
    description:
        "The Starry Night is an oil on canvas painting by Dutch Post-Impressionist painter Vincent van Gogh. Painted in June 1889, it depicts the view from the east-facing window of his asylum room at Saint-Rémy-de-Provence, just before sunrise, with the addition of an idealized village.",
  ),
  PaintingsModel(
    image: AppAssets.pic5,
    title: "Mona Lisa",
    price: "200",
    description:
        "The Mona Lisa is a half-length portrait painting by the Italian Renaissance artist Leonardo da Vinci. It is considered an archetypal masterpiece of the Italian Renaissance and has been described as 'the best known, the most visited, the most written about, the most sung about, the most parodied work of art in the world.'",
  ),
  PaintingsModel(
    image: AppAssets.pic6,
    title: "The Scream",
    price: "150",
    description:
        "The Scream is the popular name given to a composition created by Norwegian Expressionist artist Edvard Munch in 1893. The agonized face has become one of the most iconic images of art, seen as symbolizing the anxiety of",
  ),
];
