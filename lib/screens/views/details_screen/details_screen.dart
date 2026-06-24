// ignore_for_file: library_prefixes

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/models/MovieDetails.dart' as MovieDetails;
import 'package:movies_app/models/movieSuggestions.dart' as MovieSuggestions;
import 'package:movies_app/network/network_services.dart';

import 'package:movies_app/screens/views/details_screen/widgets/Screenshotsdetails.dart';
import 'package:movies_app/screens/views/details_screen/widgets/castDetails.dart';

import 'package:movies_app/widgets/custom_OutlinedButton.dart';
import 'package:movies_app/widgets/custom_filled_button.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsScreen extends StatefulWidget {
  final int movieId;
  const DetailsScreen({super.key, required this.movieId});

  static const String routeName = "/DetailsScreen";

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late Future<MovieDetails.MovieDetails?> moviesFuturedetails;
  late Future<MovieSuggestions.MovieSuggestions?> moviesFutureSuggestions;
  @override
  void initState() {
    super.initState();

    moviesFuturedetails = NetworkServices.getMovieDetails(widget.movieId);
    moviesFutureSuggestions = NetworkServices.getMovieSuggestions(
      widget.movieId,
    );
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(
        future: moviesFuturedetails,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (asyncSnapshot.hasError) {
            return Center(child: Text(asyncSnapshot.error.toString()));
          }
          MovieDetails.MovieDetails? resourcesModel = asyncSnapshot.data;
          if (resourcesModel == null || resourcesModel.data == null) {
            return Center(
              child: Text("somthing  went wrong \n try again later"),
            );
          }
          MovieDetails.Movie movies = resourcesModel.data!.movie!;
          List<MovieDetails.Cast> moviecast = movies.cast ?? [];

          return ListView(
            children: [
              SizedBox(
                height: 500,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      movies.largeCoverImage ?? "",
                      fit: BoxFit.cover,
                    ),

                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black, Colors.transparent],
                        ),
                      ),
                    ),

                    Column(
                      children: [
                        Spacer(),
                        Image.asset(Assets.images.splash.path),
                        Spacer(),
                        Text(
                          movies.title ?? "",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.displayLarge!.copyWith(),
                        ),
                        Gap(10),
                        Text(
                          movies.year?.toString() ?? "",
                          style: theme.textTheme.displayMedium!.copyWith(
                            color: Color(0xffADADAD),
                          ),
                        ),    
                        Gap(10),
                        CustomFilledButton(
                          onPressed: () async {
                            final url = Uri.parse(movies.url ?? '');

                            if (await canLaunchUrl(url)) {
                              await launchUrl(
                                url,
                                mode: LaunchMode.externalApplication,
                              );
                            }
                          },
                          color: Color(0xffE82626),
                          text: "Watch",
                        ),
                        Gap(20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,

                          children: [
                            CustomOutlinedButton(
                              color: theme.primaryColor.withValues(alpha: .8),
                              onPressed: () {},
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(Assets.icons.heart.path),
                                  const SizedBox(width: 8),
                                  Text(
                                    movies.likeCount.toString(),
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                            CustomOutlinedButton(
                              side: BorderSide.none,
                              color: theme.primaryColor.withValues(alpha: .8),
                              onPressed: () {},
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(Assets.icons.time.path),
                                  const SizedBox(width: 8),
                                  Text(
                                    movies.runtime.toString(),
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                            CustomOutlinedButton(
                              side: BorderSide.none,
                              color: theme.primaryColor.withValues(alpha: .8),
                              onPressed: () {},
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(Assets.icons.star.path),
                                  const SizedBox(width: 8),
                                  Text(
                                    movies.rating.toString(),
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  spacing: 20,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Screen shots",
                      style: theme.textTheme.headlineMedium!.copyWith(),
                    ),

                    

                      ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Color(0xff282A28),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Screenshots(moviImg: movies.largeCoverImage??""),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return Gap(10);
                      },
                    ),


                  
                    Text(
                      "Similar",
                      style: theme.textTheme.headlineMedium!.copyWith(),
                    ),

                    FutureBuilder<MovieSuggestions.MovieSuggestions?>(
                      future: moviesFutureSuggestions,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        }

                        if (snapshot.hasError) {
                          return Text(snapshot.error.toString());
                        }

                        if (!snapshot.hasData ||
                            snapshot.data!.data == null ||
                            snapshot.data!.data!.movies == null) {
                          return Text("No Suggestions");
                        }

                        List<MovieSuggestions.Movies> suggestions =
                            snapshot.data!.data!.movies!;

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: .7,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 33,
                              ),
                          itemCount: suggestions.length,
                          itemBuilder: (context, index) {
                            MovieSuggestions.Movies movie = suggestions[index];

                            return ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.network(
                                movie.mediumCoverImage ?? "",
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                        );
                      },
                    ),

                    Text(
                      "Summary",
                      style: theme.textTheme.headlineMedium!.copyWith(),
                    ),
                    Text(
                      movies.descriptionFull ?? "",
                      style: theme.textTheme.titleLarge!.copyWith(),
                    ),
                    Text(
                      "Cast",
                      style: theme.textTheme.headlineMedium!.copyWith(),
                    ),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: moviecast.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Color(0xff282A28),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: CastDetails(moviecast: moviecast[index]),
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return Gap(10);
                      },
                    ),

                    Text(
                      "Genres",
                      style: theme.textTheme.headlineMedium!.copyWith(),
                    ),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: movies.genres?.length ?? 0,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3, // 3 items in row
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 2.8,
                      ),
                      itemBuilder: (context, index) {
                        return Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Color(0xff282A28),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: theme.primaryColor),
                          ),
                          child: Text(
                            movies.genres?[index] ?? "",
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
