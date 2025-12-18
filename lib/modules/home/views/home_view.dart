import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hommie_test/app/utils/app_colors.dart';
import 'package:hommie_test/data/repositories/apartment_repository.dart';
import 'package:hommie_test/modules/post_ad/widgets/apartment_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final repo = Get.find<ApartmentRepository>();

  @override
  void initState() {
    super.initState();
    repo.load();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home "),
        backgroundColor: AppColors.primary,
      ),
      body: Obx(() {
        if (repo.apartments.isEmpty) {
          return const Center(child: Text("لا توجد شقق بعد"));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: repo.apartments.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (_, i) => ApartmentCard(
            apartment: repo.apartments[i],
            // في واجهة المستخدم لا نعرض تعديل/حذف
            showOwnerActions: false,
          ),
        );
      }),
    );
  }
}
