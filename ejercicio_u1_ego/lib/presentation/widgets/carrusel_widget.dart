import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class CarouselWidget extends StatelessWidget {
  final List<String> images = [
    'https://picsum.photos/id/1015/600/300',
    'https://picsum.photos/id/1024/600/300',
    'https://picsum.photos/id/1035/600/300',
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(height: 200.0, autoPlay: true),
      items: images.map((img) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 5.0),
              decoration: BoxDecoration(color: Colors.grey[200]),
              child: Image.network(img, fit: BoxFit.cover),
            );
          },
        );
      }).toList(),
    );
  }
}