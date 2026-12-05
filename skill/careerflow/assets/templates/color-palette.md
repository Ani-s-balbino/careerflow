# Paleta de cores

Sempre apresente a cor pelo nome e pelo código. A cor de destaque é usada em nome, títulos de seção e linhas finas. O corpo do texto fica em Grafite ou preto.

Contrastes calculados com a fórmula de luminância relativa da WCAG 2.2, sobre fundo branco `#FFFFFF`. Mínimo para texto normal: 4,5:1. Para texto grande (18 pt, ou 14 pt em negrito) e elementos gráficos: 3:1.

| Nome | Código | Contraste sobre branco | Uso permitido |
|---|---|---:|---|
| Grafite | `#111827` | 17,7:1 | Qualquer texto |
| Azul | `#1E40AF` | 8,7:1 | Qualquer texto |
| Verde-azulado | `#0D9488` | 3,7:1 | Só texto grande (títulos de 14 pt em negrito ou maiores), linhas e bordas |
| Verde-azulado escuro | `#0F766E` | 5,5:1 | Qualquer texto; use quando a pessoa escolher verde-azulado para texto pequeno |
| Vinho | `#991B1B` | 8,3:1 | Qualquer texto |
| Areia (decorativa) | `#D6C4A8` | 1,7:1 | Somente borda decorativa; nunca texto |
| Personalizada | informada pela pessoa | calcular | Verificar contraste antes de usar |

## Cor personalizada

1. Peça o código hexadecimal (ou o nome, e proponha um código).
2. Calcule o contraste com o fundo (se houver Python: `python scripts/check_contrast.py "#RRGGBB"`, a partir da pasta da skill). Se ficar abaixo de 4,5:1, explique e ofereça um tom mais escuro da mesma cor.
3. Lembre que impressão em preto e branco transforma a cor em cinza: os títulos continuam distintos pelo tamanho e peso, não pela cor.

## Regras

- Cor nunca é o único meio de transmitir significado (por exemplo, não marcar habilidades "fortes" só pela cor).
- Uma cor de destaque por documento.
- Fundo branco no corpo do currículo.
