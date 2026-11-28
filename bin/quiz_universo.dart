import 'dart:io';

void main() {
  print('🌌 EXPLORANDO O UNIVERSO 🌌');
  print('');
  print('Você gosta de assuntos relacionados ao universo?');
  print('O cosmos é fascinante e repleto de mistérios!');
  print('Responda a sete perguntas e teste seus conhecimentos sobre esse universo extraordinário.');
  print('');
  print('🚀 Vamos começar?');
  stdout.write('Digite seu nome: ');

  String nome = (stdin.readLineSync() ?? '').trim();

  while (nome.isEmpty) {
    stdout.write('Por favor, digite seu nome: ');
    nome = (stdin.readLineSync() ?? '').trim();
  }

  final perguntas = [
    {
      'pergunta': 'O que é um ano-luz?',
      'alternativas': [
        'A) O tempo que a Terra leva para orbitar o Sol.',
        'B) A distância que a luz percorre em um ano.',
        'C) A idade média de uma estrela.',
        'D) O tempo que a luz leva para atravessar o Sistema Solar.'
      ],
      'correta': 'B'
    },
    {
      'pergunta': 'O que é uma supernova?',
      'alternativas': [
        'A) Uma explosão extremamente energética no fim da vida de algumas estrelas.',
        'B) Uma estrela recém-formada.',
        'C) Um planeta maior que Júpiter.',
        'D) Uma região sem estrelas.'
      ],
      'correta': 'A'
    },
    {
      'pergunta': 'Qual planeta do Sistema Solar possui a maior temperatura média na superfície?',
      'alternativas': [
        'A) Mercúrio.',
        'B) Marte.',
        'C) Vênus.',
        'D) Júpiter.'
      ],
      'correta': 'C'
    },
    {
      'pergunta': 'Quanto tempo, aproximadamente, a luz do Sol leva para chegar à Terra?',
      'alternativas': [
        'A) 8 minutos.',
        'B) 8 segundos.',
        'C) 1 hora.',
        'D) 1 dia.'
      ],
      'correta': 'A'
    },
    {
      'pergunta': 'O que é a Grande Mancha Vermelha de Júpiter?',
      'alternativas': [
        'A) Uma cratera de impacto recente.',
        'B) Uma gigantesca tempestade observada há séculos.',
        'C) Um oceano de lava.',
        'D) Uma região com vegetação.'
      ],
      'correta': 'B'
    },
    {
      'pergunta': 'O que é um buraco negro?',
      'alternativas': [
        'A) Uma estrela de luz muito fraca.',
        'B) Uma região cuja gravidade impede a luz de escapar após certo limite.',
        'C) Um planeta sem atmosfera.',
        'D) Uma região completamente vazia do universo.'
      ],
      'correta': 'B'
    },
    {
      'pergunta': 'O que a cor de uma estrela pode revelar sobre sua temperatura?',
      'alternativas': [
        'A) Estrelas azuladas são mais quentes que estrelas avermelhadas.',
        'B) Estrelas avermelhadas são sempre mais quentes.',
        'C) Todas as estrelas possuem a mesma temperatura.',
        'D) A cor de uma estrela não tem relação com sua temperatura.'
      ],
      'correta': 'A'
    }
  ];

  int pontos = 0;

  print('\nBem-vindo(a), $nome!');

  for (int i = 0; i < perguntas.length; i++) {
    final pergunta = perguntas[i];
    final alternativas = pergunta['alternativas'] as List<String>;
    final correta = pergunta['correta'] as String;

    print('\n----------------------------------------');
    print('Pergunta ${i + 1} de ${perguntas.length}');
    print(pergunta['pergunta']);
    print('');

    for (final alternativa in alternativas) {
      print(alternativa);
    }

    String resposta = '';

    do {
      stdout.write('\nDigite sua resposta (A, B, C ou D): ');
      resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();

      if (!['A', 'B', 'C', 'D'].contains(resposta)) {
        print('Resposta inválida! Tente novamente.');
      }
    } while (!['A', 'B', 'C', 'D'].contains(resposta));

    if (resposta == correta) {
      print('Parabéns! Você acertou!');
      pontos++;
    } else {
      print('Resposta incorreta.');
      print('Resposta correta: ${alternativas['ABCD'.indexOf(correta)]}');
    }
  }

  print('\n========================================');
  print('RESULTADO FINAL');
  print('========================================');
  print('Participante: $nome');
  print('Acertos: $pontos de ${perguntas.length}');
  print('Erros: ${perguntas.length - pontos}');

  if (pontos == 7) {
    print('Excelente! Você é um verdadeiro explorador do universo!');
  } else if (pontos >= 5) {
    print('Muito bem! Você conhece bastante sobre o universo!');
  } else if (pontos >= 3) {
    print('Bom trabalho! Continue explorando e aprendendo!');
  } else {
    print('Não desanime! O universo ainda tem muito a lhe ensinar!');
  }

  print('\nObrigado por participar!');
}
