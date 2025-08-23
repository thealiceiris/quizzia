import 'package:flutter/material.dart';
import 'package:quizzia/assets/images/image_name_constants.dart';
import 'package:quizzia/assets/svgs/svg_name_constants.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/theme/appcolors.dart';
import 'package:quizzia/core/theme/apptheme.dart';
import 'package:quizzia/core/widgets/custom_textfield.dart';
import 'package:quizzia/core/widgets/generic_appbar.dart';
import 'package:quizzia/core/widgets/generic_category_card.dart';
import 'package:quizzia/quiz_dialog_impl_outline/dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GenericAppbar(
        label: 'Hi, Emmanuel!',
        image: ImageNameConstants.profilePhoto,
        showBackButton: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      color: quizziaInactive,
                      controller: _searchController,
                      hint: 'Search',
                      icon: const Icon(Icons.search),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: quizziaContainerWhite,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) => const QuizDialog(),
                          );
                        },
                        icon: const Icon(Icons.tune),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: Sizes.height(context, 0.016)),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      "Categories",
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        "See more",
                        style: AppTheme.lightTheme.textTheme.bodyMedium
                            ?.copyWith(
                              color: quizziaOrange,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    GenericCategoryCard(
                      svg: SvgNameConstants.maths,
                      label: "Mathematics",
                      onTap: () {},
                      color: quizziaTextBackground,
                    ),
                    GenericCategoryCard(
                      svg: SvgNameConstants.sports,
                      label: "Sports",
                      onTap: () {},
                      color: quizziaTextBackground,
                    ),
                    GenericCategoryCard(
                      svg: SvgNameConstants.history,
                      label: "History",
                      onTap: () {},
                      color: quizziaTextBackground,
                    ),
                    GenericCategoryCard(
                      svg: SvgNameConstants.animals,
                      label: "Animals",
                      onTap: () {},
                      color: quizziaTextBackground,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: quizziaInactive, width: 1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Score History"),
                        Text(
                          "View All",
                          style: TextStyle(color: quizziaOrange),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      color: quizziaWhite,
                      padding: const EdgeInsets.symmetric(
                        vertical: 36,
                        horizontal: 24,
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.assignment,
                            size: 48,
                            color: quizziaInactive,
                          ),
                          Text(
                            "You have no scores recorded yet.\n"
                            "Select a Category and challenge yourself",
                            textAlign: TextAlign.center,
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(color: quizziaInactive),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
