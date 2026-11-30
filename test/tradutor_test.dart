import 'package:flutter_test/flutter_test.dart';
import 'package:tradutor_palavras/tradutor.dart';

void main() {
  final palavras = [
    {'pt': 'Casa', 'en': 'House', 'es': 'Casa'},
  ];

  test('recusa entrada vazia', () {
    expect(validarPalavra(''), 'Digite uma palavra para traduzir.');
    expect(() => buscarPalavra(palavras, ''), throwsArgumentError);
  });

  test('recusa entrada só com espaços', () {
    expect(validarPalavra('   '), 'Digite uma palavra para traduzir.');
    expect(() => buscarPalavra(palavras, '   '), throwsArgumentError);
  });

  test('aceita e traduz  palavra válida', () {
    expect(validarPalavra('casa'), isNull);
    expect(buscarPalavra(palavras, 'casa')!['en'], 'House');
  });
}