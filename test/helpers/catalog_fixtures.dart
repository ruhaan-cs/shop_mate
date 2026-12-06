import 'package:shop_mate/core/catalog/category.dart';
import 'package:shop_mate/core/catalog/product.dart';

/// Small catalog for assistant tests: three lunchboxes, two kettles and a
/// school backpack.
const fixtureProducts = [
  Product(
    id: 'P001',
    name: 'Insulated Lunchbox',
    category: Category.kitchen,
    priceCents: 1200,
    description: 'Keeps food cold for hours.',
    tags: ['lunch', 'insulated'],
  ),
  Product(
    id: 'P002',
    name: 'Bento Lunchbox',
    category: Category.kitchen,
    priceCents: 1800,
    description: 'Four-compartment lunchbox.',
    tags: ['lunch', 'bento'],
  ),
  Product(
    id: 'P003',
    name: 'Stainless Steel Lunchbox',
    category: Category.kitchen,
    priceCents: 2400,
    description: 'Leak-proof steel lunchbox.',
    tags: ['lunch', 'steel'],
  ),
  Product(
    id: 'P004',
    name: 'Electric Kettle 1.7L',
    category: Category.kitchen,
    priceCents: 3900,
    description: 'Fast-boil glass kettle.',
    tags: ['kettle', 'glass'],
  ),
  Product(
    id: 'P005',
    name: 'Stovetop Kettle',
    category: Category.kitchen,
    priceCents: 2900,
    description: 'Classic whistling kettle.',
    tags: ['kettle', 'stovetop'],
  ),
  Product(
    id: 'P006',
    name: 'Kids Backpack',
    category: Category.kids,
    priceCents: 3550,
    description: 'Fits a school day.',
    tags: ['school', 'backpack'],
  ),
];
