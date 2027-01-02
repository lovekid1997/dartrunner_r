final class CustomParameterCodec {
  const CustomParameterCodec({required this.encode, required this.decode});

  final String Function(String field) encode;
  final String Function(String field) decode;
}
