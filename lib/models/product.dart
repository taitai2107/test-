import 'package:flutter/material.dart';

@immutable
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
    required this.price,
    required this.emoji,
    required this.color,
    required this.description,
    this.oldPrice,
    this.rating = 4.8,
  });

  final String id;
  final String name;
  final String category;
  final String unit;
  final int price;
  final int? oldPrice;
  final String emoji;
  final Color color;
  final String description;
  final double rating;

  int get discountPercent {
    if (oldPrice == null || oldPrice == 0) return 0;
    return (((oldPrice! - price) / oldPrice!) * 100).round();
  }
}
