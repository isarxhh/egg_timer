
class EggType {
  final String id;
  final String name;
  final int seconds;
  final String asset;
  final String assets;

  const EggType({
    required this.id,
    required this.name,
    required this.seconds,
    required this.asset,
    required this.assets
  });
}

const List<EggType> defaultEggTypes = [
  EggType(
    id: "raw",
    name: "Half boiled",
    seconds: 180,
    asset: 'assets/eggs/egg_raw.png',
    assets: 'assets/eggs/egg_raw.svg',
  ),
  EggType(
    id: "half",
    name: "Runny Yolk",
    seconds: 240,
    asset: 'assets/eggs/egg_half.png',
    assets: 'assets/eggs/egg_half.svg',

  ),
  EggType(
    id: "soft",
    name: "Soft boiled",
    seconds: 300,
    asset: 'assets/eggs/egg_soft.png',
    assets: 'assets/eggs/egg_soft.svg',

  ),
  EggType(
    id: "medium",
    name: "Softly set yolk, hard boiled white",
    seconds: 360,
    asset: 'assets/eggs/egg_medium.png',
    assets: 'assets/eggs/egg_medium.svg',

  ),
  EggType(
    id: "hard",
    name: "Hard boiled",
    seconds: 420,
    asset: 'assets/eggs/egg_hard.png',
    assets: 'assets/eggs/egg_hard.svg',

  ),
  EggType(
    id: "fully hard",
    name: "Fully Hard boiled",
    seconds: 600,
    asset: 'assets/eggs/egg_fullyhard.png',
    assets: 'assets/eggs/egg_fullyhard.svg',

  ),
];
