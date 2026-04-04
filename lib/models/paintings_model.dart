import 'package:artistic_exploration/resources/app_assets.dart';
import 'package:flutter/material.dart';

class PaintingDimensions {
  final IconData icon;
  final String value;
  final bool rotate;

  PaintingDimensions({
    required this.icon,
    required this.value,
    this.rotate = false,
  });
}

class PaintingsModel {
  final String image;
  final String title;
  final String price;
  final String description;
  final List<PaintingDimensions> dimensions;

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
    title: "Aristocrat with Greyhound",
    price: "100.00",
    description:
        "A classical-style portrait mimicking 18th or 19th-century British portraiture, featuring a figure standing with a hound.",
    dimensions: [
      PaintingDimensions(icon: Icons.straighten, value: "92 cm", rotate: true),
      PaintingDimensions(icon: Icons.straighten, value: "73 cm"),
      PaintingDimensions(icon: Icons.monitor_weight_outlined, value: "12 lb"),
    ],
  ),
  PaintingsModel(
    image: AppAssets.pic2,
    title: "Proserpine",
    price: "200.00",
    description:
        "A digital recreation inspired by Dante Gabriel Rossetti's famous Pre-Raphaelite painting of a woman holding a pomegranate.",
    dimensions: [
      PaintingDimensions(icon: Icons.straighten, value: "77 cm", rotate: true),
      PaintingDimensions(icon: Icons.straighten, value: "53 cm"),
      PaintingDimensions(icon: Icons.monitor_weight_outlined, value: "18 lb"),
    ],
  ),
  PaintingsModel(
    image: AppAssets.pic3,
    title: "Gothic Cathedral Interior",
    price: "150.00",
    description:
        "A highly detailed, atmospheric church interior mimicking the style of 17th-century Dutch architectural painters.",
    dimensions: [
      PaintingDimensions(icon: Icons.straighten, value: "91 cm", rotate: true),
      PaintingDimensions(icon: Icons.straighten, value: "73 cm"),
      PaintingDimensions(icon: Icons.monitor_weight_outlined, value: "15 lb"),
    ],
  ),
  PaintingsModel(
    image: AppAssets.pic4,
    title: "Arthurian Romance",
    price: "100.00",
    description:
        "An artistic homage to Victorian and Pre-Raphaelite aesthetics, depicting two women in classical attire.",
    dimensions: [
      PaintingDimensions(icon: Icons.straighten, value: "92 cm", rotate: true),
      PaintingDimensions(icon: Icons.straighten, value: "73 cm"),
      PaintingDimensions(icon: Icons.monitor_weight_outlined, value: "12 lb"),
    ],
  ),
  PaintingsModel(
    image: AppAssets.pic5,
    title: "Abstract Expression",
    price: "200.00",
    description:
        "A modern abstract painting featuring thick, vibrant palette knife strokes and dynamic textures.",
    dimensions: [
      PaintingDimensions(icon: Icons.straighten, value: "77 cm", rotate: true),
      PaintingDimensions(icon: Icons.straighten, value: "53 cm"),
      PaintingDimensions(icon: Icons.monitor_weight_outlined, value: "18 lb"),
    ],
  ),
  PaintingsModel(
    image: AppAssets.pic6,
    title: "The Merry Drinker",
    price: "150.00",
    description:
        "A Dutch Golden Age-style portrait heavily inspired by the works of Frans Hals, featuring a cavalier with a wine glass.",
    dimensions: [
      PaintingDimensions(icon: Icons.straighten, value: "91 cm", rotate: true),
      PaintingDimensions(icon: Icons.straighten, value: "73 cm"),
      PaintingDimensions(icon: Icons.monitor_weight_outlined, value: "15 lb"),
    ],
  ),
];
