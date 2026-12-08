"""Conta as palavras de prosa de uma nota: o que o leitor lê de fato como explicação.

Fica de fora o cabeçalho, os blocos de código, as tabelas, as imagens e as seções finais
(Termos, Relacionados, O que ficou para depois).

    python contar.py "<caminho da nota>"
"""
import re
import sys

FINAIS = ("termos", "relacionados", "o que ficou para depois")


def prosa(texto: str) -> int:
    if texto.startswith("---"):
        texto = texto.split("---", 2)[2]
    total, em_codigo, em_final = 0, False, False
    for linha in texto.splitlines():
        s = linha.strip()
        if s.startswith("```"):
            em_codigo = not em_codigo
            continue
        if em_codigo:
            continue
        titulo = re.match(r"#{1,6}\s+(.*)", s)
        if titulo:
            em_final = titulo.group(1).strip().lower().startswith(FINAIS)
        if em_final or s.startswith("|") or s.startswith("![") or re.fullmatch(r"-{3,}", s):
            continue
        total += len(s.split())
    return total


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    for caminho in sys.argv[1:]:
        with open(caminho, encoding="utf-8") as f:
            texto = f.read()
        print(f"{prosa(texto):>5} palavras de prosa  {caminho}")
