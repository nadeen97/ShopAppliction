import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_task/bloc/home/home_bloc.dart';
import 'package:project_task/ui/pages/home/search_results_page.dart';
import 'package:project_task/utils/app_colors.dart';
import 'package:project_task/utils/responsive_extension.dart';
import 'package:project_task/utils/search_filter_enum.dart';

import '../../utils/app_strings.dart';

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  SearchFilter? selectedFilter;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    final query = _searchController.text;
    if (query.isNotEmpty) {
      final homeBloc = context.read<HomeBloc>();
      homeBloc.add(
        SearchProviders(query: query, sortBy: selectedFilter?.value),
      );
      
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: homeBloc,
            child: const SearchResultsPage(),
          ),
        ),
      );
    }
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Filter Options'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<SearchFilter>(
                title: Text(AppStrings.filterByRate.tr()),
                value: SearchFilter.rate,
                groupValue: selectedFilter,
                onChanged: (SearchFilter? value) {
                  setState(() {
                    selectedFilter = value;
                  });
                  Navigator.pop(context);
                },
              ),
              RadioListTile<SearchFilter>(
                title: Text(AppStrings.filterByNear.tr()),
                value: SearchFilter.near,
                groupValue: selectedFilter,
                onChanged: (SearchFilter? value) {
                  setState(() {
                    selectedFilter = value;
                  });
                  Navigator.pop(context);
                },
              ),
              RadioListTile<SearchFilter>(
                title: Text(AppStrings.filterByLatestDeals.tr()),
                value: SearchFilter.latestDeals,
                groupValue: selectedFilter,
                onChanged: (SearchFilter? value) {
                  setState(() {
                    selectedFilter = value;
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: _showFilterDialog,
          child: Container(
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(15.sp),
              border: Border.all(color: AppColors.grayColor.withOpacity(0.3)),
            ),
            child: Icon(Icons.tune, color: AppColors.blackColor, size: 24.sp),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Container(
            height: 50.h,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(25.sp),
              border: Border.all(color: AppColors.grayColor.withOpacity(0.3)),
            ),
            child: TextField(
              controller: _searchController,
              textAlign: TextAlign.right,
              onSubmitted: (_) => _performSearch(),
              decoration: InputDecoration(
                hintText: AppStrings.search.tr(),
                hintStyle: TextStyle(
                  color: AppColors.grayColor,
                  fontSize: 14.sp,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
