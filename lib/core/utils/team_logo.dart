import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:cached_network_image/cached_network_image.dart';

class TeamLogo extends StatelessWidget {
  final String url;
  final double width;
  final double height;

  const TeamLogo({
    super.key,
    required this.url,
    this.width = 30,
    this.height = 30,
  });

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return Icon(Icons.sports_soccer, size: width);
    }
    
    if (url.toLowerCase().endsWith('.svg')) {
      return SvgPicture.network(
        url,
        width: width,
        height: height,
        placeholderBuilder: (BuildContext context) => Container(
          padding: const EdgeInsets.all(8.0),
          width: width,
          height: height,
          child: const CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    } else {
      return CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        placeholder: (context, url) => Container(
          padding: const EdgeInsets.all(8.0),
          width: width,
          height: height,
          child: const CircularProgressIndicator(strokeWidth: 2),
        ),
        errorWidget: (context, url, error) => Icon(Icons.sports_soccer, size: width),
      );
    }
  }
}
