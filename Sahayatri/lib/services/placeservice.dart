import 'package:sahayatri/models/places.dart';

class PlaceService {
  static List<Place> getPlaces() {
    return [
      Place(
        name: "Netarhat",
        tagline: "Known as the 'Queen of Chotanagpur'",
        imageUrl: "https://picsum.photos/id/1018/600/300",
      ),
      Place(
        name: "Betla",
        tagline: "Wildlife and Natural Forests",
        imageUrl: "https://picsum.photos/id/1015/600/300",
      ),
      Place(
        name: "Hundru Falls",
        tagline: "Scenic waterfalls of Jharkhand",
        imageUrl: "https://picsum.photos/id/1016/600/300",
      ),
      Place(
        name: "Patratu Valley",
        tagline: "Switzerland of the East",
        imageUrl: "https://picsum.photos/id/1020/600/300",
      ),
      Place(
        name: "Rajrappa",
        tagline: "Maa Chhinnamasta Temple",
        imageUrl: "https://picsum.photos/id/1025/600/300",
      ),
    ];
  }
}
