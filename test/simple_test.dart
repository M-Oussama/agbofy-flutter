import '../lib/main.dart';

void main() {
  String domainBase64 =
      domainName.codeUnits.map((e) => e.toRadixString(16)).join();

  print(domainBase64);
}
