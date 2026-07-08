import 'package:flutter_catalog/models/cart.dart';
import 'package:flutter_catalog/models/catalog.dart';
import 'package:velocity_x/velocity_x.dart';

class MyStore extends VxStore {
  final CatalogModel catalog = CatalogModel();
  final CartModel cart = CartModel();

  MyStore() {
    cart.catalog = catalog;
  }
}