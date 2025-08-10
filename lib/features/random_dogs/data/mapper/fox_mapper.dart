import 'package:homework/features/random_dogs/data/models/random_fox_model.dart';
import 'package:homework/features/random_dogs/domain/entities/random_fox_entity.dart';

class FoxMapper {
  static RandomFoxEntity toEntity(RandomFoxModel model) =>
      RandomFoxEntity(image: model.image, link: model.link);
}