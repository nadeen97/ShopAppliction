import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_task/bloc/home/home_bloc.dart';
import 'package:project_task/ui/widgets/banner_carousel.dart';
import 'package:project_task/ui/widgets/category_widget.dart';
import 'package:project_task/ui/widgets/search_bar_widget.dart';
import 'package:project_task/ui/widgets/shop_widget.dart';
import 'package:project_task/utils/responsive_extension.dart';

import '../../../utils/app_strings.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => HomeBloc(), child: HomeContent());
  }
}

class HomeContent extends StatelessWidget {
   HomeContent({super.key});
   SizedBox _titleSizedBox=SizedBox(height: 10.h,);
  TextStyle _titleStyle=TextStyle(fontSize: 20);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoaded ||
                state is SearchLoaded ||
                state is SearchLoading) {
              return Row(
                children: [
                  Icon(Icons.location_on, color: Colors.black, size: 24),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.read<HomeBloc>().addressTitle ?? "",
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
      body: BlocListener<HomeBloc, HomeState>(
        listener: (context, homeState) {
          print("home state $homeState");
          if (homeState is HomeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppStrings.somethingWentWrong.tr()),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoading) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (state is HomeLoaded ||
                      state is SearchLoaded ||
                      state is SearchLoading) {
                    print("yes loaded");
                    HomeBloc homeBloc = context.read<HomeBloc>();
                    print("homeBloc ${homeBloc.shopData.categories?.length}");
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SearchBarWidget(),
                          SizedBox(height: 16.h),
                          BannerCarousel(
                            banners: homeBloc.shopData.banners ?? [],
                          ),
                          SizedBox(height: 16.h),
                          Text(AppStrings.categories.tr(),style: _titleStyle,),
                          _titleSizedBox,
                          SizedBox(
                            height: 120.h,
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    mainAxisSpacing: 10.w,
                                    crossAxisSpacing: 10.h,
                                    childAspectRatio: 104 / 40,
                                  ),
                              itemCount: homeBloc.shopData.categories?.length,
                              itemBuilder: (context, i) {
                                return CategoryWidget(
                                  homeBloc.shopData.categories![i],
                                );
                              },
                            ),
                          ),
                          Text(AppStrings.topRated.tr(),style: _titleStyle,),
                          _titleSizedBox,
                          SizedBox(
                            height: 200.h,
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    mainAxisSpacing: 10.w,
                                    crossAxisSpacing: 10.h,
                                    childAspectRatio: 0.75,
                                  ),
                              itemCount: homeBloc.shopData.topReated?.length,
                              itemBuilder: (context, i) {
                                return ShopWidget(
                                  shopStore: homeBloc.shopData.topReated![i],
                                );
                              },
                            ),
                          ),
                          Text(AppStrings.latestAdvertisers.tr(),style: _titleStyle,),
                          _titleSizedBox,
                          SizedBox(
                            height: 200.h,
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    mainAxisSpacing: 10.w,
                                    crossAxisSpacing: 10.h,
                                    childAspectRatio: 0.75,
                                  ),
                              itemCount:
                                  homeBloc.shopData.latestAdvertisers?.length,
                              itemBuilder: (context, i) {
                                return ShopWidget(
                                  shopStore:
                                      homeBloc.shopData.latestAdvertisers![i],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
