import 'package:flutter/material.dart';

enum DocumentIndexedPage {
  header,
  basket,
  summary;

  String localize(BuildContext context) {
    return switch (this) {
      DocumentIndexedPage.header => 'Header',
      DocumentIndexedPage.basket => 'Basket',
      DocumentIndexedPage.summary => 'Summary',
    };
  }
}
