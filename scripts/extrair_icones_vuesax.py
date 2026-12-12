#!/usr/bin/env python3
"""Extrai um estilo de cada SVG da exportação Vuesax do Figma.

Cada arquivo exportado é uma faixa 56x296 com a moldura tracejada (#7B61FF) e o mesmo
ícone em 6 estilos empilhados a cada 48px, caixa 24x24 em x=16, y=16+48*n:
0 Linear, 1 Bold, 2 Outline, 3 TwoTone, 4 Bulk, 5 Broken.
Gera um SVG 24x24 por ícone, só com os elementos daquela linha (sem a moldura).

Uso: python3 -I scripts/extrair_icones_vuesax.py <pasta-export> assets/icons heart:bold heart:linear ...
Saída: <destino>/<nome>-<estilo>.svg
"""
import re
import sys
import xml.etree.ElementTree as ET

NS = 'http://www.w3.org/2000/svg'
ESTILOS = {'linear': 0, 'bold': 1, 'outline': 2, 'twotone': 3, 'bulk': 4, 'broken': 5}
NUM = re.compile(r'-?\d*\.?\d+(?:e-?\d+)?')
ET.register_namespace('', NS)


def primeiro_y(el):
    for p in ([el] if el.tag == f'{{{NS}}}path' else el.iter(f'{{{NS}}}path')):
        n = NUM.findall(p.get('d', ''))
        if len(n) >= 2:
            return float(n[1])
    raise ValueError(f'elemento sem <path> suportado: {el.tag}')


def extrair(origem, destino, nome, estilo):
    raiz = ET.parse(f'{origem}/{nome}.svg').getroot()
    linha = ESTILOS[estilo]
    manter = [
        el for el in raiz
        if not (el.tag == f'{{{NS}}}rect' and el.get('stroke', '').upper() == '#7B61FF')
        and int((primeiro_y(el) - 4) // 48) == linha
    ]
    if not manter:
        sys.exit(f'{nome}:{estilo}: nenhum elemento na linha {linha}')
    svg = ET.Element(f'{{{NS}}}svg', {
        'width': '24', 'height': '24', 'viewBox': f'16 {16 + 48 * linha} 24 24', 'fill': 'none'})
    svg.extend(manter)
    ET.ElementTree(svg).write(f'{destino}/{nome}-{estilo}.svg', encoding='unicode')
    print(f'{nome}-{estilo}.svg ({len(manter)} elementos)')


if __name__ == '__main__':
    origem, destino, *pedidos = sys.argv[1:]
    for pedido in pedidos:
        extrair(origem, destino, *pedido.split(':'))
