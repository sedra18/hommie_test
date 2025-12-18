import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hommie_test/app/utils/app_colors.dart';
import 'package:hommie_test/modules/post_ad/views/apartment_form_view.dart';
import 'package:hommie_test/modules/post_ad/widgets/apartment_card.dart';

import '../controllers/post_ad_controller.dart';

class PostAdView extends StatefulWidget {
  const PostAdView({super.key});

  @override
  State<PostAdView> createState() => _PostAdViewState();
}

class _PostAdViewState extends State<PostAdView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final c = Get.find<PostAdController>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    c.load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Post Ad "),
        bottom: TabBar(
          labelColor: AppColors.backgroundLight,
          unselectedLabelColor: AppColors.textPrimaryLight,
          controller: _tabController,
          tabs: const [
            Tab(text: "add a flat"),
            Tab(text: "Pending requests"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab1: Add
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),
                    icon: const Icon(
                      Icons.add,
                      color: AppColors.backgroundLight,
                    ),

                    label: const Text(
                      "adding new flat",
                      style: TextStyle(color: AppColors.backgroundLight),
                    ),
                    onPressed: () {
                      c.startNewDraft();
                      Get.to(() => const ApartmentFormView(isEdit: false));
                    },
                  ),
                ),
                const SizedBox(height: 14),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "last flats",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 140,
                  child: Obx(() {
                    final list = c.myApartments;
                    if (list.isEmpty) {
                      return const Center(child: Text("There are no flats yet"));
                    }
                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (_, i) {
                        final apt = list[i];
                        return SizedBox(
                          width: 260,
                          child: ApartmentCard(
                            apartment: apt,
                            showOwnerActions: true,
                          ),
                        );
                      },
                    );
                  }),
                ),

                const SizedBox(height: 14),

       
                Expanded(
                  child: Obx(() {
                    final list = c.myApartments;
                    if (list.isEmpty) {
                      return const Center(child: Text("لا يوجد شقق منشورة"));
                    }
                    return ListView.separated(
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, i) => ApartmentCard(
                        apartment: list[i],
                        showOwnerActions: true,
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Obx(() {
              final list = c.myApartments;
              if (list.isEmpty) return const Center(child: Text("لا يوجد شقق"));
              return ListView.separated(
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) =>
                    ApartmentCard(apartment: list[i], showOwnerActions: true),
              );
            }),
          ),
        ],
      ),
    );
  }
}
