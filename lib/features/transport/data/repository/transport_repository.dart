abstract class TransportRepository {
  Future<void> bookTransport({required String from, required String to, required DateTime dateTime});
}
