import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/models/List_movies.dart';
import 'package:movies_app/network/network_services.dart';
import 'package:movies_app/screens/widgets/cardItem.dart';

class ProfileTap extends StatefulWidget {
  const ProfileTap({super.key, required this.movieId});
  final int movieId;

  @override
  State<ProfileTap> createState() => _ProfileTapState();
}

class _ProfileTapState extends State<ProfileTap> {
  late Future<ListMovies?> moviesFuture;
  @override
  void initState() {
    super.initState();
    moviesFuture = NetworkServices.getListMovies("3D");
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: BoxDecoration(
              color: Color(0xFF212121),
              borderRadius: BorderRadius.circular(20),
            ),
            height: 400,
            width: double.infinity,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage(
                              Assets.images.gamer1.path,
                            ),
                          ),
                          const Gap(10),
                          Text(
                            "Ahmed",
                            style: theme.textTheme.displayLarge!.copyWith(
                              color: const Color(0xffADADAD),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        children: [
                          Text("12", style: theme.textTheme.displayLarge),
                          const Gap(10),
                          Text(
                            "Wish List",
                            style: theme.textTheme.displaySmall,
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        children: [
                          Text("10", style: theme.textTheme.displayLarge),
                          const Gap(10),
                          Text("History", style: theme.textTheme.displaySmall),
                        ],
                      ),
                    ),
                  ],
                ),

                Gap(30),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow,
                          foregroundColor: Colors.black,
                          minimumSize: const Size.fromHeight(55),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          "Edit Profile",
                          style: theme.textTheme.displayLarge!.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const Gap(12),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          minimumSize: const Size.fromHeight(55),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Exit",
                              style: theme.textTheme.displayLarge!.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            Gap(8),
                            //  SvgPicture.asset(Assets.icons.exit.path),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                Gap(30),

                Column(
                  children: [
                    TabBar(
                      dividerHeight: 3,
                      indicatorColor: Colors.yellow[700],
                      indicatorWeight: 3,
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.grey,
                      tabs: [
                        Tab(
                          icon: SvgPicture.asset(
                            Assets.icons.watchList.path,
                            height: 24,
                          ),
                          text: "Watch List",
                        ),
                        Tab(
                          icon: SvgPicture.asset(
                            Assets.icons.history.path,
                            height: 40,
                          ),

                          text: "History",
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Gap(20),
          Expanded(
            child: TabBarView(
              children: [
                Center(
                  child: Lottie.asset(Assets.lottis.popCorn.path, width: 300),
                ),

                GridView.builder(
                  itemCount: 20,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    return FutureBuilder<ListMovies?>(
                      future: moviesFuture,
                      builder: (context, asyncSnapshot) {
                        if (asyncSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        } else if (asyncSnapshot.hasError) {
                          return Center(
                            child: Text(asyncSnapshot.error.toString()),
                          );
                        }
                        ListMovies? resourcesModel = asyncSnapshot.data;
                        if (resourcesModel == null ||
                            resourcesModel.data == null ||
                            resourcesModel.data!.movies!.isEmpty) {
                          return Center(
                            child: Text(
                              "somthing  went wrong \n try again later",
                            ),
                          );
                        }
                        List<Movies> movies = resourcesModel.data!.movies!;
                        return MovieCard(movie: movies[index]);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
