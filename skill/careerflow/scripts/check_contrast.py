#!/usr/bin/env python3
"""Calcula o contraste entre duas cores segundo a WCAG 2.2.

Uso:
    python check_contrast.py "#0D9488"            # contra branco
    python check_contrast.py "#0D9488" "#FAF7F2"  # contra outro fundo

Usado quando a pessoa escolhe uma cor personalizada para o currículo.
Só biblioteca padrão.
"""
from __future__ import annotations

import sys


def _utf8_output() -> None:
    """Evita acentos trocados no console do Windows."""
    for stream in (sys.stdout, sys.stderr):
        if hasattr(stream, "reconfigure"):
            try:
                stream.reconfigure(encoding="utf-8")
            except (ValueError, OSError):
                pass


def _channel(value: int) -> float:
    c = value / 255
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def luminance(hex_color: str) -> float:
    h = hex_color.strip().lstrip("#")
    if len(h) == 3:
        h = "".join(ch * 2 for ch in h)
    if len(h) != 6 or any(ch not in "0123456789abcdefABCDEF" for ch in h):
        raise ValueError(f"cor inválida: {hex_color!r} (use #RRGGBB)")
    r, g, b = (int(h[i : i + 2], 16) for i in (0, 2, 4))
    return 0.2126 * _channel(r) + 0.7152 * _channel(g) + 0.0722 * _channel(b)


def contrast(a: str, b: str) -> float:
    la, lb = sorted((luminance(a), luminance(b)), reverse=True)
    return (la + 0.05) / (lb + 0.05)


def main() -> int:
    _utf8_output()
    if len(sys.argv) not in (2, 3):
        print(__doc__)
        return 2
    fg = sys.argv[1]
    bg = sys.argv[2] if len(sys.argv) == 3 else "#FFFFFF"
    try:
        ratio = contrast(fg, bg)
    except ValueError as exc:
        print(f"Erro: {exc}")
        return 2
    print(f"Contraste {fg} sobre {bg}: {ratio:.2f}:1")
    print(f"  Texto normal (mínimo 4,5:1): {'atende' if ratio >= 4.5 else 'não atende'}")
    print(f"  Texto grande ou elemento gráfico (mínimo 3:1): {'atende' if ratio >= 3 else 'não atende'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
