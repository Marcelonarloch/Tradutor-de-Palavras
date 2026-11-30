/// Retorna mensagem de erro se a entrada for inválida, ou null se estiver ok.
String? validarPalavra(String? entrada) {
  if (entrada == null || entrada.trim().isEmpty) {
    return 'Digite uma palavra para traduzir.';
  }
  return null;
}

/// Busca a palavra (em português) na lista. Retorna null se não achar.
Map<String, String>? buscarPalavra(
    List<Map<String, String>> palavras, String entrada) {
  final erro = validarPalavra(entrada);
  if (erro != null) throw ArgumentError(erro);
  final termo = entrada.trim().toLowerCase();
  for (final p in palavras) {
    if (p['pt']!.toLowerCase() == termo) return p;
  }
  return null;
}