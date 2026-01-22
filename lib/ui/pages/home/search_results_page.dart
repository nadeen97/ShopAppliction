import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_task/bloc/home/home_bloc.dart';
import 'package:project_task/ui/widgets/shop_widget.dart';
import 'package:project_task/utils/app_strings.dart';
import 'package:project_task/utils/responsive_extension.dart';

import '../../../generated/assets.dart';

class SearchResultsPage extends StatelessWidget {
  const SearchResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.search.tr()),
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is SearchLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is SearchLoaded) {
            final homeBloc = context.read<HomeBloc>();
            
            if (homeBloc.searchResults.isEmpty) {
              return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(Assets.imagesSearchEngines),
                      Text(AppStrings.searchEmpty.tr()),
                    ],
                  ));
            }

            return Padding(
              padding: EdgeInsets.all(16.w),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16.h,
                  crossAxisSpacing: 16.w,
                  childAspectRatio: 0.75,
                ),
                itemCount: homeBloc.searchResults.length,
                itemBuilder: (context, index) {
                  return ShopWidget(shopStore: homeBloc.searchResults[index]);
                },
              ),
            );
          }

          if (state is HomeError) {
            return Center(
              child: Text(
                state.error,
                style: TextStyle(fontSize: 16.sp, color: Colors.red),
              ),
            );
          }

          return Center(
            child: Text(
              'Start searching',
              style: TextStyle(fontSize: 16.sp),
            ),
          );
        },
      ),
    );
  }
}
