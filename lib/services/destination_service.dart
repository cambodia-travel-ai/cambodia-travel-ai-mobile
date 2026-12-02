class DestinationService {
  DestinationService._();

  static final DestinationService instance = DestinationService._();

  Future<List<Map<String, dynamic>>> getDestinations() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [];
  }
}
