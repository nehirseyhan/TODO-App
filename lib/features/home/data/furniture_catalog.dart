import 'package:flutter/material.dart';

import '../models/furniture_item.dart';

const List<FurnitureItem> kFurnitureCatalog = [
  FurnitureItem(
    id: 'tv_unit',
    name: 'TV Unit',
    price: 20,
    assetPath: 'house-and-items/tv-unit.png',
    leftPos: 215,
    topPos: 115,
    width: 150,
    height: 86,
    placeholderColor: Color(0xFF90CAF9),
  ),
  FurnitureItem(
    id: 'sofa',
    name: 'Sofa',
    price: 30,
    assetPath: 'house-and-items/sofa.png',
    leftPos: 110,
    topPos: 160,
    width: 158,
    height: 84,
    placeholderColor: Color(0xFFFFCCBC),
  ),
];
