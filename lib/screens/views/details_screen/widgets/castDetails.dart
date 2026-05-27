import 'package:flutter/material.dart';

import 'package:movies_app/models/MovieDetails.dart';

class CastDetails extends StatelessWidget {
  final Cast moviecast;

  const CastDetails({super.key, required this.moviecast});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(moviecast.urlSmallImage ?? "", fit: BoxFit.cover),
      ),

      title: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: moviecast.name ?? "",
              style: theme.textTheme.titleLarge!.copyWith(),
            ),
          ],
        ),
      ),
      subtitle: Text(
        moviecast.name ?? "",
        style: theme.textTheme.titleLarge!.copyWith(),
      ),
    );
  }
}
