#!/usr/bin/env python3
"""Verificador estrutural do pacote CareerFlow.

Uso:
    python validate_skill.py [caminho/da/skill]

Sem argumento, valida a pasta acima de scripts/ (a própria skill). Para validar a skill
companheira: python validate_skill.py ../careerflow-plan
Usa apenas a biblioteca padrão do Python 3.8+.

O que verifica:
  - SKILL.md existe e tem frontmatter YAML com name e description;
  - name é igual ao nome da pasta ("careerflow" ou "careerflow-plan") e description tem tamanho razoável;
  - SKILL.md tem menos de 500 linhas;
  - arquivos esperados existem;
  - links relativos em Markdown apontam para arquivos existentes;
  - não há caminhos pessoais fixos (C:\\Users\\fulano, /home/fulano, /Users/fulano);
  - exemplos e casos de teste não parecem conter dados pessoais reais
    (CPF/CNPJ válidos, e-mails fora de domínios de exemplo, telefones de formato real).

Passar nesta verificação não prova segurança nem compatibilidade com todas as
plataformas. É uma checagem de estrutura e de descuidos comuns.

Código de saída: 0 sem erros, 1 com erros. Avisos não alteram o código.
"""
from __future__ import annotations

import re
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

PLAN_EXPECTED_FILES = [
    "SKILL.md",
    "references/PLAN_METHOD.md",
    "references/PLAN_TEMPLATE.md",
    "references/CAREER_HEALTH_CHECKS.md",
    "references/RESOURCES_AND_COURSES.md",
    "references/LINKEDIN_ALIGNMENT.md",
    "assets/examples/fictional-career-plan.md",
]

EXPECTED_FILES = [
    "SKILL.md",
    "references/WORKFLOW_OVERVIEW.md",
    "references/ATS_SCORING.md",
    "references/ATS_BEST_PRACTICES.md",
    "references/MASTER_CAREER_PROFILE.md",
    "references/JOB_ANALYSIS_AND_MATCHING.md",
    "references/EXPERIENCE_DISCOVERY.md",
    "references/EDUCATION_AND_COURSES.md",
    "references/INTERNATIONAL_CV_GUIDELINES.md",
    "references/RESUME_STRUCTURE_AND_TEMPLATES.md",
    "references/NATURAL_WRITING.md",
    "references/DOCUMENT_ACCESSIBILITY.md",
    "references/PRIVACY_AND_MULTIUSER.md",
    "references/RESEARCH_AND_SOURCE_POLICY.md",
    "references/PHASE_2_INTEGRATIONS.md",
    "references/PHASE_3_EMPLOYABILITY.md",
    "assets/templates/color-palette.md",
    "assets/templates/classic/TEMPLATE_SPEC.md",
    "assets/templates/sand-border/TEMPLATE_SPEC.md",
    "assets/templates/geometric/TEMPLATE_SPEC.md",
    "assets/examples/fictional-master-profile.md",
    "assets/examples/fictional-initial-diagnosis.md",
    "assets/examples/fictional-job-match-report.md",
    "assets/examples/fictional-final-review.md",
    "scripts/validate_skill.py",
    "scripts/check_contrast.py",
    "scripts/extract_text.py",
    "evals/README.md",
]

KNOWN_SKILLS = {"careerflow": EXPECTED_FILES, "careerflow-plan": PLAN_EXPECTED_FILES}

LINK_RE = re.compile(r"\[[^\]]*\]\(([^)\s]+)\)")
PERSONAL_PATH_RE = re.compile(
    r"([A-Za-z]:\\Users\\(?!<|%|\$|SEU|USER|usuario|nome)[A-Za-z0-9._-]+"
    r"|/home/(?!<|\$|usuario|user\b)[a-z0-9._-]+"
    r"|/Users/(?!<|\$|usuario|user\b|SEU)[A-Za-z0-9._-]+)"
)
EMAIL_RE = re.compile(r"[A-Za-z0-9._%+-]+@([A-Za-z0-9.-]+\.[A-Za-z]{2,})")
SAFE_EMAIL_DOMAINS = ("example.com", "example.org", "example.net", "exemplo.com", "exemplo.com.br")
CPF_RE = re.compile(r"\b(\d{3})\.?(\d{3})\.?(\d{3})-?(\d{2})\b")
PHONE_RE = re.compile(r"\(?\b\d{2}\)?\s?9\d{4}-?\d{4}\b")


def parse_frontmatter(text: str) -> dict[str, str] | None:
    if not text.startswith("---"):
        return None
    end = text.find("\n---", 3)
    if end == -1:
        return None
    data: dict[str, str] = {}
    for line in text[3:end].strip().splitlines():
        if ":" in line and not line.startswith((" ", "\t")):
            key, _, value = line.partition(":")
            data[key.strip()] = value.strip().strip('"').strip("'")
    return data


def cpf_is_valid(digits: str) -> bool:
    if len(digits) != 11 or digits == digits[0] * 11:
        return False
    for size in (9, 10):
        total = sum(int(digits[i]) * (size + 1 - i) for i in range(size))
        check = (total * 10) % 11 % 10
        if check != int(digits[size]):
            return False
    return True


def main() -> int:
    _utf8_output()
    root = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent
    errors: list[str] = []
    warnings: list[str] = []
    skill_name = root.name
    if skill_name not in KNOWN_SKILLS:
        print(f"ERRO: pasta '{skill_name}' não é uma skill conhecida do projeto ({', '.join(KNOWN_SKILLS)}).")
        return 1

    skill_md = root / "SKILL.md"
    if not skill_md.is_file():
        print(f"ERRO: SKILL.md não encontrado em {root}")
        return 1

    text = skill_md.read_text(encoding="utf-8")
    fm = parse_frontmatter(text)
    if fm is None:
        errors.append("SKILL.md sem frontmatter YAML válido (--- no início e no fim).")
    else:
        if fm.get("name") != skill_name:
            errors.append(f"name deve ser '{skill_name}' (encontrado: {fm.get('name')!r}).")
        desc = fm.get("description", "")
        if not desc:
            errors.append("description ausente.")
        elif len(desc) > 1024:
            errors.append(f"description com {len(desc)} caracteres; o limite usual é 1024.")
        elif len(desc) < 80:
            warnings.append("description muito curta; pode não acionar a skill nos casos certos.")
        if "<" in desc or ">" in desc:
            errors.append("description não deve conter < ou >.")

    n_lines = text.count("\n") + 1
    if n_lines > 500:
        warnings.append(f"SKILL.md tem {n_lines} linhas; o recomendado é ficar abaixo de 500.")

    for rel in KNOWN_SKILLS[skill_name]:
        if not (root / rel).is_file():
            errors.append(f"arquivo esperado ausente: {rel}")

    md_files = sorted(root.rglob("*.md"))
    for md in md_files:
        content = md.read_text(encoding="utf-8")
        in_code = False
        for lineno, line in enumerate(content.splitlines(), 1):
            if line.strip().startswith("```"):
                in_code = not in_code
                continue
            if in_code:
                continue
            for target in LINK_RE.findall(line):
                if re.match(r"^[a-z]+:", target) or target.startswith("#"):
                    continue
                path_part = target.split("#", 1)[0]
                if not path_part:
                    continue
                if not (md.parent / path_part).exists():
                    errors.append(f"link quebrado em {md.relative_to(root)}:{lineno} -> {target}")

    for f in sorted(p for p in root.rglob("*") if p.is_file() and p.suffix in {".md", ".py", ".yaml", ".yml", ".json", ".sh", ".ps1"}):
        if f.name == "validate_skill.py":
            continue
        content = f.read_text(encoding="utf-8", errors="replace")
        for m in PERSONAL_PATH_RE.finditer(content):
            errors.append(f"caminho pessoal fixo em {f.relative_to(root)}: {m.group(0)}")

    data_dirs = [root / "assets" / "examples", root / "evals"]
    for d in data_dirs:
        if not d.exists():
            continue
        for f in sorted(p for p in d.rglob("*") if p.is_file() and p.suffix in {".md", ".yaml", ".yml", ".json", ".txt"}):
            rel = f.relative_to(root)
            content = f.read_text(encoding="utf-8", errors="replace")
            for m in EMAIL_RE.finditer(content):
                if not m.group(1).lower().endswith(SAFE_EMAIL_DOMAINS):
                    warnings.append(f"e-mail fora de domínio de exemplo em {rel}: {m.group(0)}")
            for m in CPF_RE.finditer(content):
                if cpf_is_valid("".join(m.groups())):
                    errors.append(f"possível CPF válido em {rel}: {m.group(0)}")
            for m in PHONE_RE.finditer(content):
                digits = re.sub(r"\D", "", m.group(0))
                if not re.search(r"0000|9999|1234", digits):
                    warnings.append(f"telefone com formato real em {rel}: {m.group(0)} (use números claramente fictícios)")
            if "fict" not in content.lower() and d.name == "examples":
                warnings.append(f"{rel} não se identifica como fictício.")

    print(f"CareerFlow — validação de {root} ({skill_name})")
    print(f"  arquivos Markdown verificados: {len(md_files)}")
    for w in warnings:
        print(f"  AVISO: {w}")
    for e in errors:
        print(f"  ERRO: {e}")
    if errors:
        print(f"Resultado: {len(errors)} erro(s), {len(warnings)} aviso(s).")
        return 1
    print(f"Resultado: sem erros, {len(warnings)} aviso(s).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
