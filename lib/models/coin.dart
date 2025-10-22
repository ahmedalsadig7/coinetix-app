class CoinInfo {
  final String id;
  final String name;
  CoinInfo({required this.id, required this.name});
  @override
  String toString() => name; // helpful for debugging
}