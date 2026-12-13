import 'dart:io';
import 'dart:ui';

import 'package:design_to_code/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

/// "Se aparece na tela, precisa funcionar."
///
/// Abre cada rota do app real ([MorentApp], com a navegação ligada) e, para
/// cada elemento que se apresenta como tocável (botão, link, ícone, imagem
/// clicável, checkbox, radio, aba…), faz o toque pela semântica e confere se
/// ALGO aconteceu: navegação (push/pop), ou mudança visível na tela (estado
/// marcado/selecionado, texto, conteúdo novo, painel aberto…).
///
/// Falha quando:
/// - o toque não muda nada (callback vazio `() {}`, ação esquecida);
/// - o elemento aparece como botão/link mas está desabilitado (callback null).
///
/// Exceção só com registro: `interacoes_pendentes` no manifesto da tela, com
/// o rótulo do elemento e o motivo (ex.: tela de destino ainda não existe).
/// Ver a skill `.claude/skills/validar-funcionalidade`.
const _telas = {
  'home': MorentApp.homeRoute,
  'category': MorentApp.categoryRoute,
  'detail': MorentApp.detailRoute,
  'payment': MorentApp.paymentRoute,
  'dashboard': MorentApp.dashboardRoute,
};

class _Navegacao extends NavigatorObserver {
  int eventos = 0;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      eventos++;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => eventos++;

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      eventos++;

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      eventos++;
}

/// Um elemento tocável encontrado na tela.
class _Alvo {
  _Alvo(this.nome, {required this.tocavel, required this.jaSelecionado});

  final String nome;

  /// Item de grupo exclusivo que já está escolhido.
  final bool jaSelecionado;

  /// false = aparece como botão/link mas não aceita toque.
  final bool tocavel;
}

/// Nós visíveis em ordem de árvore (os ocultos/offstage ficam de fora).
List<SemanticsNode> _nos(WidgetTester tester) {
  final nos = <SemanticsNode>[];
  void visitar(SemanticsNode no) {
    if (no.isInvisible || no.isMergedIntoParent) return;
    nos.add(no);
    no.visitChildren((filho) {
      visitar(filho);
      return true;
    });
  }

  for (final view in tester.binding.renderViews) {
    final raiz = view.owner?.semanticsOwner?.rootSemanticsNode;
    if (raiz != null) visitar(raiz);
  }
  return nos;
}

bool _pareceTocavel(SemanticsData d) {
  final f = d.flagsCollection;
  return f.isButton ||
      f.isLink ||
      d.hasAction(SemanticsAction.tap) ||
      f.isChecked != CheckedState.none ||
      f.isToggled != Tristate.none ||
      f.isInMutuallyExclusiveGroup;
}

bool _jaSelecionado(SemanticsData d) {
  final f = d.flagsCollection;
  return f.isSelected == Tristate.isTrue ||
      (f.isInMutuallyExclusiveGroup && f.isChecked == CheckedState.isTrue);
}

bool _ehCampoDeTexto(SemanticsData d) => d.flagsCollection.isTextField;

String _nome(SemanticsNode no) {
  final d = no.getSemanticsData();
  final texto = [
    d.label,
    d.value,
    d.tooltip,
  ].where((t) => t.trim().isNotEmpty).join(' / ');
  if (texto.isNotEmpty) return texto.replaceAll('\n', ' ');
  // Sem rótulo próprio: usa o do primeiro filho que tiver (área de toque
  // que envolve um link, por exemplo).
  String? doFilho;
  void procurar(SemanticsNode n) {
    n.visitChildren((filho) {
      if (doFilho == null && filho.label.trim().isNotEmpty) {
        doFilho = filho.label.replaceAll('\n', ' ');
      } else if (doFilho == null) {
        procurar(filho);
      }
      return doFilho == null;
    });
  }

  procurar(no);
  if (doFilho case final label?) return '$label (área de toque)';
  final r = no.rect;
  return 'sem rótulo @ ${r.left.round()},${r.top.round()}';
}

/// Retrato do que o usuário vê: rótulos, valores, estados e posições.
/// Foco fica de fora (tocar só para focar não conta como "funcionar").
String _retrato(WidgetTester tester) {
  final b = StringBuffer();
  for (final no in _nos(tester)) {
    final d = no.getSemanticsData();
    final f = d.flagsCollection;
    final r = no.rect;
    b.writeln(
      [
        d.label,
        d.value,
        d.hint,
        f.isChecked,
        f.isSelected,
        f.isToggled,
        f.isExpanded,
        f.isEnabled,
        r.left.round(),
        r.top.round(),
        r.width.round(),
        r.height.round(),
      ].join('|'),
    );
  }
  return b.toString();
}

Future<_Navegacao> _abrir(WidgetTester tester, String rota) async {
  final nav = _Navegacao();
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    MorentApp(initialRoute: rota, navigatorObservers: [nav]),
  );
  await tester.pumpAndSettle();
  nav.eventos = 0;
  return nav;
}

List<_Alvo> _alvos(WidgetTester tester) => [
  for (final no in _nos(tester))
    if (_pareceTocavel(no.getSemanticsData()) &&
        !_ehCampoDeTexto(no.getSemanticsData()))
      _Alvo(
        _nome(no),
        tocavel: no.getSemanticsData().hasAction(SemanticsAction.tap),
        jaSelecionado: _jaSelecionado(no.getSemanticsData()),
      ),
];

/// Lê `interacoes_pendentes` do manifesto: linhas `- "rótulo: motivo"`.
Set<String> _pendentes(String tela) {
  final linhas = File('design/manifestos/$tela.yaml').readAsLinesSync();
  final pendentes = <String>{};
  var dentro = false;
  for (final linha in linhas) {
    if (linha.startsWith('interacoes_pendentes:')) {
      dentro = true;
      continue;
    }
    if (dentro) {
      final item = RegExp(r'^\s+-\s+"(.+)"\s*$').firstMatch(linha);
      if (item == null) {
        if (linha.trim().isEmpty || linha.trimLeft().startsWith('#')) continue;
        break;
      }
      final texto = item.group(1)!;
      final i = texto.lastIndexOf(': ');
      pendentes.add(i < 0 ? texto : texto.substring(0, i));
    }
  }
  return pendentes;
}

void main() {
  for (final MapEntry(key: tela, value: rota) in _telas.entries) {
    testWidgets('$tela: tudo que aparece como tocável funciona', (
      tester,
    ) async {
      final semantica = tester.ensureSemantics();
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(1440, 6000);
      addTearDown(tester.view.reset);

      await _abrir(tester, rota);
      final alvos = _alvos(tester);
      expect(alvos, isNotEmpty, reason: '$tela sem nenhum elemento tocável?');

      final pendentes = _pendentes(tela);
      final falhas = <String>[];
      final usados = <String>{};

      for (var i = 0; i < alvos.length; i++) {
        final alvo = alvos[i];
        bool pendente() {
          if (pendentes.contains(alvo.nome)) {
            usados.add(alvo.nome);
            return true;
          }
          return false;
        }

        // Já selecionado (aba, radio, miniatura): tocar de novo não muda
        // nada, e está certo.
        if (alvo.jaSelecionado) continue;

        if (!alvo.tocavel) {
          if (!pendente()) {
            falhas.add('${alvo.nome}: aparece mas está desabilitado');
          }
          continue;
        }

        final nav = await _abrir(tester, rota);
        final antes = _retrato(tester);
        final no = _nos(tester)
            .where(
              (n) =>
                  _pareceTocavel(n.getSemanticsData()) &&
                  !_ehCampoDeTexto(n.getSemanticsData()),
            )
            .elementAt(i);
        no.owner!.performAction(no.id, SemanticsAction.tap);
        await tester.pumpAndSettle();
        final mudou = nav.eventos > 0 || _retrato(tester) != antes;
        if (!mudou && !pendente()) {
          falhas.add('${alvo.nome}: o toque não faz nada');
        }
      }

      final sobrando = pendentes.difference(usados);
      expect(
        falhas,
        isEmpty,
        reason:
            '\n$tela: elementos que aparecem e não funcionam '
            '(ligue a ação ou registre em interacoes_pendentes do manifesto '
            'com o motivo):\n  ${falhas.join('\n  ')}\n',
      );
      expect(
        sobrando,
        isEmpty,
        reason:
            '\n$tela: interacoes_pendentes que já funcionam ou não existem '
            'mais (tire do manifesto):\n  ${sobrando.join('\n  ')}\n',
      );
      semantica.dispose();
    });
  }
}
