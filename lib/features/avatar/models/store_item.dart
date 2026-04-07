import 'package:flutter/material.dart';

enum StoreItemType { hat, shirt, glasses }

class StoreItem {
  const StoreItem({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final StoreItemType type;
  final int price;
  final IconData icon;
  final Color color;
}