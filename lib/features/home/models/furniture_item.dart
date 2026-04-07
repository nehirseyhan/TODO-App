import 'package:flutter/material.dart';

class FurnitureItem {
  const FurnitureItem({
    required this.id,
    required this.name,
    required this.price,
    required this.assetPath,
    required this.leftPos,
    required this.topPos,
    required this.width,
    required this.height,
    required this.placeholderColor,
  });

  final String id;
  final String name;
  final int price;
  final String assetPath;
  final double leftPos;
  final double topPos;
  final double width;
  final double height;
  final Color placeholderColor;
}
