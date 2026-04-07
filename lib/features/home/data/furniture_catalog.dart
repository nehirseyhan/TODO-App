import 'package:flutter/material.dart';

import '../models/furniture_item.dart';

const List<FurnitureItem> kFurnitureCatalog = [
  FurnitureItem(
    id: 'bed_basic',
    name: 'Bed',
    price: 180,
    leftPos: 16,
    topPos: 176,
    width: 140,
    height: 95,
    placeholderColor: Color(0xFFB39DDB),
  ),
  FurnitureItem(
    id: 'desk_compact',
    name: 'Desk',
    price: 140,
    leftPos: 180,
    topPos: 160,
    width: 110,
    height: 78,
    placeholderColor: Color(0xFF90CAF9),
  ),
  FurnitureItem(
    id: 'plant_leafy',
    name: 'Plant',
    price: 60,
    leftPos: 270,
    topPos: 120,
    width: 34,
    height: 72,
    placeholderColor: Color(0xFFA5D6A7),
  ),
  FurnitureItem(
    id: 'lamp_corner',
    name: 'Lamp',
    price: 80,
    leftPos: 26,
    topPos: 112,
    width: 28,
    height: 88,
    placeholderColor: Color(0xFFFFF59D),
  ),
  FurnitureItem(
    id: 'rug_soft',
    name: 'Rug',
    price: 100,
    leftPos: 92,
    topPos: 230,
    width: 165,
    height: 44,
    placeholderColor: Color(0xFFFFCCBC),
  ),
];
