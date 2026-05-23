import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../utils/responsive.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  double _minPrice = 5.32;
  double _maxPrice = 50.32;

  String _selectedCategory = 'Just for you';
  String _selectedGender = 'Men'; // Following the wireframe UI text literally
  String _selectedSortBy = 'Popular';
  int _selectedRating = 5;

  @override
  Widget build(BuildContext context) {
    Responsive.init(context);
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Filter'),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Clear details',
              style: TextStyle(color: AppColors.textGrey),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Categories',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 4.sp),
              ),
              SizedBox(height: 2.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildChip(
                      'Just for you',
                      _selectedCategory == 'Just for you',
                      (val) =>
                          setState(() => _selectedCategory = 'Just for you'),
                    ),
                    _buildChip(
                      'Fruits',
                      _selectedCategory == 'Fruits',
                      (val) => setState(() => _selectedCategory = 'Fruits'),
                    ),
                    _buildChip(
                      'Snacks',
                      _selectedCategory == 'Snacks',
                      (val) => setState(() => _selectedCategory = 'Snacks'),
                    ),
                    _buildChip(
                      'Eggs',
                      _selectedCategory == 'Eggs',
                      (val) => setState(() => _selectedCategory = 'Eggs'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 4.h),
              // According to wireframe, it has 'Gender' section
              Text(
                'Gender',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 4.sp),
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  _buildChip(
                    'All',
                    _selectedGender == 'All',
                    (val) => setState(() => _selectedGender = 'All'),
                  ),
                  _buildChip(
                    'Men',
                    _selectedGender == 'Men',
                    (val) => setState(() => _selectedGender = 'Men'),
                  ),
                  _buildChip(
                    'Women',
                    _selectedGender == 'Women',
                    (val) => setState(() => _selectedGender = 'Women'),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                'Price',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 4.sp),
              ),
              SizedBox(height: 2.h),
              RangeSlider(
                values: RangeValues(_minPrice, _maxPrice),
                min: 0,
                max: 100,
                activeColor: AppColors.primary,
                inactiveColor: AppColors.borderGrey,
                onChanged: (RangeValues values) {
                  setState(() {
                    _minPrice = values.start;
                    _maxPrice = values.end;
                  });
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${_minPrice.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 3.5.sp,
                    ),
                  ),
                  Text(
                    '\$${_maxPrice.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 3.5.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                'Sort By',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 4.sp),
              ),
              SizedBox(height: 2.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildChip(
                      'Popular',
                      _selectedSortBy == 'Popular',
                      (val) => setState(() => _selectedSortBy = 'Popular'),
                    ),
                    _buildChip(
                      'Most Recent',
                      _selectedSortBy == 'Most Recent',
                      (val) => setState(() => _selectedSortBy = 'Most Recent'),
                    ),
                    _buildChip(
                      'Price High',
                      _selectedSortBy == 'Price High',
                      (val) => setState(() => _selectedSortBy = 'Price High'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Stars By',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 4.sp),
              ),
              SizedBox(height: 2.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildRatingChip(0, 'All'),
                    _buildRatingChip(5, '5'),
                    _buildRatingChip(4, '4'),
                    _buildRatingChip(3, '3'),
                    _buildRatingChip(2, '2'),
                  ],
                ),
              ),
              SizedBox(height: 4.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.w),
                    ),
                  ),
                  child: Text('Apply Filter', style: TextStyle(fontSize: 4.sp)),
                ),
              ),
              SizedBox(height: 3.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChip(String label, bool isSelected, Function(bool) onSelected) {
    return GestureDetector(
      onTap: () => onSelected(true),
      child: Container(
        margin: EdgeInsets.only(right: 3.w),
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          border: isSelected ? null : Border.all(color: AppColors.borderGrey),
          borderRadius: BorderRadius.circular(5.w),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.white : AppColors.textDark,
            fontWeight: FontWeight.w500,
            fontSize: 3.5.sp,
          ),
        ),
      ),
    );
  }

  Widget _buildRatingChip(int rating, String label) {
    bool isSelected = _selectedRating == rating;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRating = rating;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 2.w),
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          border: isSelected ? null : Border.all(color: AppColors.borderGrey),
          borderRadius: BorderRadius.circular(5.w),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (rating > 0) ...[
              Icon(
                Icons.star,
                color: isSelected ? AppColors.white : Colors.amber,
                size: 4.w,
              ),
              SizedBox(width: 1.w),
            ],
            Text(
              label,
              style: TextStyle(
                color: isSelected ? AppColors.white : AppColors.textDark,
                fontWeight: FontWeight.w500,
                fontSize: 3.5.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
