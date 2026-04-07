import 'package:flutter/material.dart';

import '../models/store_item.dart';

const List<StoreItem> kStoreCatalog = [
  StoreItem(
    id: 'sun_hat',
    name: 'Sun Hat',
    type: StoreItemType.hat,
    price: 70,
    icon: Icons.terrain,
    color: Color(0xFFF2A65A),
  ),
  StoreItem(
    id: 'soft_beret',
    name: 'Soft Beret',
    type: StoreItemType.hat,
    price: 110,
    icon: Icons.circle,
    color: Color(0xFFB65C77),
  ),
  StoreItem(
    id: 'warm_jacket',
    name: 'Warm Jacket',
    type: StoreItemType.shirt,
    price: 90,
    icon: Icons.checkroom,
    color: Color(0xFF8D6E63),
  ),
  StoreItem(
    id: 'mint_hoodie',
    name: 'Mint Hoodie',
    type: StoreItemType.shirt,
    price: 140,
    icon: Icons.checkroom_outlined,
    color: Color(0xFF59BFA4),
  ),
  StoreItem(
    id: 'blue_frames',
    name: 'Blue Frames',
    type: StoreItemType.glasses,
    price: 60,
    icon: Icons.remove_red_eye,
    color: Color(0xFF4FC3F7),
  ),
  StoreItem(
    id: 'amber_lens',
    name: 'Amber Lens',
    type: StoreItemType.glasses,
    price: 120,
    icon: Icons.visibility,
    color: Color(0xFFF5B971),
  ),
];