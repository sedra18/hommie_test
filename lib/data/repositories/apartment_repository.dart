
import 'package:hommie_test/data/models/apartment_model.dart';
import 'package:hommie_test/data/services/apartment_api.dart';
import 'package:get/get.dart';
class ApartmentRepository {
  final ApartmentApi api;
  ApartmentRepository(this.api);

  
  final apartments = <ApartmentModel>[].obs;

  Future<void> load() async {
    apartments.value = await api.fetchAll();
  }

  Future<void> add(ApartmentModel apt) async {
    await api.create(apt);
    await load();
  }

  Future<void> edit(ApartmentModel apt) async {
    await api.update(apt);
    await load();
  }

  Future<void> remove(String id) async {
    await api.delete(id);
    await load();
  }
}