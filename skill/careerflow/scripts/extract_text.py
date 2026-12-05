#!/usr/bin/env python3
"""Extrai o texto de um currículo para leitura ou para conferir a exportação.

Uso:
    python extract_text.py caminho/do/arquivo.(pdf|docx|txt|md)

Formatos:
  - .txt e .md: biblioteca padrão.
  - .docx: requer python-docx (pip install python-docx).
  - .pdf:  requer pypdf (pip install pypdf).

As bibliotecas são opcionais. Se faltarem, o script diz qual falta e sai com
código 3, sem instalar nada. Também avisa quando um PDF parece escaneado
(pouco ou nenhum texto), caso em que é preciso OCR ou outra versão do arquivo.

O arquivo nunca é alterado. A saída vai para o terminal (UTF-8).
"""
from __future__ import annotations

import sys
from pathlib import Path


def _utf8_output() -> None:
    """Evita acentos trocados no console do Windows."""
    for stream in (sys.stdout, sys.stderr):
        if hasattr(stream, "reconfigure"):
            try:
                stream.reconfigure(encoding="utf-8")
            except (ValueError, OSError):
                pass


EXIT_OK, EXIT_USAGE, EXIT_READ, EXIT_MISSING_LIB, EXIT_NO_TEXT = 0, 2, 1, 3, 4


def read_docx(path: Path) -> str:
    try:
        import docx  # type: ignore
    except ImportError:
        print("Falta a biblioteca python-docx. Instale com: pip install python-docx", file=sys.stderr)
        sys.exit(EXIT_MISSING_LIB)
    document = docx.Document(str(path))
    lines: list[str] = []
    for para in document.paragraphs:
        style = (para.style.name or "") if para.style is not None else ""
        text = para.text.strip()
        if not text:
            continue
        if style.lower().startswith(("heading", "título", "titulo")):
            level = "".join(ch for ch in style if ch.isdigit()) or "1"
            lines.append("#" * int(level) + " " + text)
        else:
            lines.append(text)
    if document.tables:
        lines.append("")
        lines.append(f"[aviso: o documento tem {len(document.tables)} tabela(s); o conteúdo delas segue abaixo]")
        for table in document.tables:
            for row in table.rows:
                lines.append(" | ".join(cell.text.strip() for cell in row.cells))
    for section in document.sections:
        header_text = " ".join(p.text.strip() for p in section.header.paragraphs if p.text.strip())
        if header_text:
            lines.append(f"[aviso: há texto no cabeçalho do arquivo, que alguns sistemas ignoram: {header_text}]")
    return "\n".join(lines)


def read_pdf(path: Path) -> str:
    try:
        from pypdf import PdfReader  # type: ignore
    except ImportError:
        print("Falta a biblioteca pypdf. Instale com: pip install pypdf", file=sys.stderr)
        sys.exit(EXIT_MISSING_LIB)
    reader = PdfReader(str(path))
    pages = []
    for i, page in enumerate(reader.pages, 1):
        text = (page.extract_text() or "").strip()
        if not text:
            print(f"[aviso: página {i} sem texto extraível; pode ser imagem escaneada]", file=sys.stderr)
        pages.append(text)
    return "\n\n".join(pages)


def main() -> int:
    _utf8_output()
    if len(sys.argv) != 2:
        print(__doc__)
        return EXIT_USAGE
    path = Path(sys.argv[1])
    if not path.is_file():
        print(f"Arquivo não encontrado: {path}", file=sys.stderr)
        return EXIT_READ
    suffix = path.suffix.lower()
    if suffix in {".txt", ".md", ".markdown"}:
        text = path.read_text(encoding="utf-8", errors="replace")
    elif suffix == ".docx":
        text = read_docx(path)
    elif suffix == ".pdf":
        text = read_pdf(path)
    else:
        print(f"Formato não suportado: {suffix}. Use PDF, DOCX, TXT ou Markdown.", file=sys.stderr)
        return EXIT_USAGE
    if len(text.strip()) < 50:
        print("[aviso: pouco ou nenhum texto extraído; o arquivo pode ser escaneado. É preciso OCR ou outra versão.]", file=sys.stderr)
        if not text.strip():
            return EXIT_NO_TEXT
    print(text)
    return EXIT_OK


if __name__ == "__main__":
    sys.exit(main())
