# Design Tokens — Paleta Ancestral Cerimonial

## Variáveis CSS

```css
:root {
  /* Base — Verde */
  --forest-950: #0a1610;   /* Fundo profundo, intro veil */
  --forest-800: #1a3328;   /* Dominante (40%), header, glass panels */
  --forest-600: #4a7a62;   /* Apoio, transições, hover states */

  /* Luz — Ouro */
  --gold-500: #c4943b;     /* Acento de luz (15%): títulos, cursor, CTA, portais */
  --gold-400: #dab96e;     /* Brilhos, glow, trail, detalhes */
  --gold-200: #f0e2c4;     /* Backgrounds sutis dourados */

  /* Terra — Terracota */
  --terra-500: #b8602a;    /* Acento de calor (10%): cards, dividers, hover */
  --terra-700: #7a3d20;    /* Profundidade quente: stats, overlays */

  /* Respiro */
  --white-ritual: #f5ede0; /* Tipografia principal (25%) */

  /* Contraste */
  --earth-900: #1e140d;    /* Sombras, contraste escuro (10%) */

  /* Derivados */
  --shadow-deep: 0 28px 90px rgba(6, 8, 5, 0.42);
  --border-soft: 1px solid rgba(245, 237, 224, 0.14);
  --border-gold: 1px solid rgba(196, 148, 59, 0.24);
  --border-terra: 1px solid rgba(184, 96, 42, 0.18);
}
```

## Regras de Uso por Componente

| Componente | Background | Text | Border | Accent |
|------------|-----------|------|--------|--------|
| Body | `--forest-950` | `--white-ritual` | — | — |
| Header | `--forest-950` @ 0.7 | `--white-ritual` | `--border-soft` | `--gold-500` (CTA) |
| Glass panel | `--forest-800` @ 0.35 | `--white-ritual` | `--border-gold` | — |
| Format card | `--forest-800` @ 0.4 | `--white-ritual` | `--border-terra` | `--terra-500` (hover) |
| Stat card | `--terra-700` @ 0.6 | `--white-ritual` | — | `--gold-400` (número) |
| Modal | `--forest-950` @ 0.85 | `--white-ritual` | `--border-gold` | `--gold-500` (submit) |
| CTA button | `--gold-500` | `--earth-900` | — | `--gold-400` (hover glow) |
| Portal divider | transparent | — | — | `--gold-500` (line) |
| Quote glow | transparent | `--white-ritual` | — | `--gold-400` (text-shadow) |

## Combinações Proibidas

- Nunca `--gold-500` e `--terra-500` lado a lado como texto (competem)
- Nunca `#FFFFFF` puro — sempre `--white-ritual`
- Nunca violeta, roxo ou azul
- Nunca fundo opaco sólido `--forest-800` sem transparência sobre vídeo
- Nunca terracota como cor dominante (máx 10%)

## Acessibilidade (Contraste WCAG AA)

| Combinação | Ratio | Status |
|------------|-------|--------|
| `--white-ritual` sobre `--forest-950` | 14.2:1 | AAA |
| `--white-ritual` sobre `--forest-800` | 8.9:1 | AAA |
| `--gold-500` sobre `--forest-950` | 5.8:1 | AA |
| `--gold-400` sobre `--forest-950` | 8.1:1 | AAA |
| `--terra-500` sobre `--forest-950` | 4.2:1 | AA (large text) |
| `--earth-900` sobre `--gold-500` | 6.7:1 | AA |

## Rgba Conversions

Para glassmorphism e overlays, usar rgba com alpha:

```
--forest-950: rgba(10, 22, 16, alpha)
--forest-800: rgba(26, 51, 40, alpha)
--forest-600: rgba(74, 122, 98, alpha)
--gold-500:   rgba(196, 148, 59, alpha)
--gold-400:   rgba(218, 185, 110, alpha)
--terra-500:  rgba(184, 96, 42, alpha)
--terra-700:  rgba(122, 61, 32, alpha)
--white-ritual: rgba(245, 237, 224, alpha)
--earth-900:  rgba(30, 20, 13, alpha)
```
