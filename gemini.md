# gemini.md

## Produto

**Leia `prd/produto.md` para entender o produto completo.** Esse arquivo é a fonte de verdade sobre o que é a Benzeção do Cantuá, quem é a Mestra Gislaine Wahbe e qual é a proposta de valor.

### Resumo do Produto

**Benzeção Sagrada do Cantuá** é o trabalho espiritual da **Mestra Gislaine Wahbe** — benzedeira consagrada na cachoeira por sua avó Sinhá ainda na infância. Ela realiza benzeções para famílias, bebês, grávidas e pessoas de todas as idades que buscam equilíbrio energético, purificação da alma e renovação espiritual.

**O que é benzeção:** direcionamento do fluído energético do universo através de uma pessoa consciente e consagrada, promovendo equilíbrio energético e harmonização.

**Quem é a Mestra Gi:**
- Benzedeira consagrada em Goiânia e em todo o Brasil
- Mentora espiritual guiada pela preta velha Mãe Maria Benedita
- Autora de 500+ páginas de mensagens espirituais, incluindo o livro "Sou Diamante de Luz", "Os 30 Portais Xamânicos"
- Criadora de ferramentas como "Mapa Ascensional: Diagnóstico da Alma", "Mapa Matrix" e "Mapa da Mulher"
- Responsável pela formação de outros benzedeiros pelo "Curso Benzeção do Cantuá"
- Trabalho de 15+ anos no espaço UCCAI Goiânia

**Elementos rituais:** plantas sagradas (arruda, guiné, folha de mangueira), perfumes e mandalas de limpeza.

**Formatos de benzeção:** individual, familiar, para bebês e para grávidas.

**Frase-símbolo:** _"Seja luz para o mundo e não espere que o mundo seja luz para você"_ — Mãe Maria Benedita

**CTA principal:** "QUERO BENZER" via WhatsApp — o botão principal abre conversa direta; o modal continua como fluxo secundário para estruturar a mensagem.

## Projeto (Site)

**Benzeção do Cantuá** — página de vendas imersiva scroll-driven para o trabalho espiritual da Gi (benzedeira). O conceito criativo é o **Jardim Sagrado Digital** com **Funil de Conversão (AIDA)**: cada interação do visitante é parte de um jardim espiritual vivo (cursor=folha dourada, partículas=vaga-lumes, clique=semente de luz, scroll=caminhar pelo jardim).

O site usa 3 vídeos nativos HTML5 (`<video playsinline loop muted autoplay>`) que cobrem todo o fundo, realizando cross-fade de opacidade via GSAP de acordo com o scroll. Textos e elementos flutuam em painéis Glassmorphism (`.glass-panel`) sobre os vídeos — os vídeos nunca ficam ofuscados por fundos opacos.

## Instruções de Construção do Site

**OBRIGATÓRIO:** Antes de escrever qualquer código, você DEVE ler TODOS os arquivos da skill na ordem abaixo. Não pule nenhum. Não comece a construir antes de ler todos. Cada arquivo depende dos anteriores.

Todos os arquivos estão em `.agents/skills/benzecao-do-cantua/`:

```
Leia nesta ordem exata:
  1. SKILL.md              → Conceito geral + regras globais
  2. fundacao.md             → Produto, paleta, 6 atos com vídeos scrubbed
  3. preparacao.md           → Assets, HTML hooks, scrubbed video setup
  4. estilo.md               → CSS: Future Medieval, glassmorphism, animações
  5. js-core.md              → GSAP: scrubbed video, pins, timelines, reveals
  6. js-interacoes.md        → 7 sistemas mágicos
  7. js-audio-detalhes.md    → Jardim Sonoro, modal, WhatsApp, scripts
```

Somente após ler TODOS os 7 arquivos, comece a construir seguindo os steps na ordem em que aparecem.

## Retroalimentação Obrigatória de Skills

**REGRA CRÍTICA:** Toda vez que você corrigir código por pedido do usuário, você DEVE também atualizar o arquivo de skill correspondente em `.agents/skills/` para refletir a correção. Correções que ficam só no código se perdem na próxima conversa.

### Quando atualizar skills:
- Mudança de abordagem técnica (ex: "não use canvas, use video nativo")
- Mudança de restrição técnica (ex: novo valor, nova regra)
- Correção de padrão de código (ex: "use createElementNS, não innerHTML")
- Mudança de arquitetura (ex: de canvas para `<video>`)

### Como atualizar:
1. Identifique QUAL arquivo de skill (01- a 06-) contém a instrução errada
2. Edite a instrução para refletir a correção feita no código
3. Se a correção impacta CLAUDE.md/codex.md/gemini.md, atualize esses também
4. Informe o usuário: "Atualizei [arquivo] para refletir essa correção"

### O que NÃO fazer:
- NÃO salvar correções apenas na memória — memória é complementar, não substituta das skills
- NÃO corrigir só o código sem atualizar a skill correspondente
- NÃO criar arquivos novos de skill para correções simples — edite o existente

## Workflow Principal

1. **Verificar vídeos** — confirmar que `videos/video1.mp4`, `video2.mp4`, `video3.mp4` existem
2. **Scaffold** — `index.html`, `css/style.css`, `js/app.js`, `videos/`, `audio/`, `img/`
3. **Construir HTML** com intro leve, cursor, partículas sutis, header com CTA WhatsApp, hero, 3x `<video>` backgrounds, AIDA em fluxo editorial, scroll container e modal secundário
4. **Construir CSS** com paleta verde/dourado, glassmorphism sobre vídeos, degradês por seção, mobile responsive
5. **Construir JS** com crossfade GSAP dos 3 `<video>`, Lenis, cursor, partículas, áudio opcional, CTA WhatsApp, menu mobile e modal secundário
6. **Servir** via `python -m http.server 8000` ou `npx serve .`

## Arquitetura do Site

```
Intro leve → Header (fixo, com CTA WhatsApp + agenda + mute opcional)
       → Hero (20%+ da jornada, foco editorial e promessa clara)
       → 3x <video> backgrounds (fixos, z-index:-10, loop, muted, autoplay, cover)
       → Crossfade GSAP (opacidade dos 3 vídeos alterna conforme scroll)
       → Painéis translúcidos pontuais, nunca um véu opaco cobrindo tudo
       → Scroll container em fluxo editorial (6 atos)
       → Modal secundário (coleta dados e leva para o WhatsApp)
```

Partículas, cursor e overlay são camadas fixas empilhadas sobre os vídeos de fundo.

## Paleta de Cores — Ancestral Cerimonial

| Grupo | Cor | Hex | Uso |
|-------|-----|-----|-----|
| Base | Verde abismo | #0A1610 | Fundo profundo, intro veil |
| Base | Verde cerimonial | #1A3328 | Dominante (40%), header, painéis |
| Base | Verde sálvia | #4A7A62 | Apoio, transições, hover states |
| Luz | Ouro envelhecido | #C4943B | Acento de luz: títulos, cursor, CTA, portais (15%) |
| Luz | Ouro claro | #DAB96E | Brilhos, glow, trail, detalhes |
| Terra | Terracota viva | #B8602A | Acento de calor: cards, dividers, hover (10%) |
| Terra | Mogno ritual | #7A3D20 | Profundidade quente, stats, overlays |
| Respiro | Creme ritual | #F5EDE0 | Tipografia principal (25%) |
| Contraste | Raiz profunda | #1E140D | Sombras, contraste escuro (10%) |

**Regras cromáticas:** verde cerimonial domina (40%); ouro = luz/energia; terracota = terra/calor; nunca #FFFFFF puro; nunca violeta/roxo/azul.

## Restrições Técnicas

- **Vídeos**: 3x `<video>` nativos em loop, nunca canvas com frames extraídos
- **Crossfade**: opacidade dos vídeos alterna via GSAP ScrollTrigger, transições suaves
- **Glassmorphism**: textos em `.glass-panel` embaçados sobre o vídeo, nunca fundos opacos
- **Hero**: 20%+ do scroll range
- **Scroll height**: 800vh+ para 6+ seções
- **Animações**: 9 tipos, nunca repetir consecutivamente
- **Texto**: sempre nos 40% laterais em glass panels, nunca centralizado (exceto stats)
- **Contadores**: sempre animam de 0, nunca estáticos
- **Áudio**: nunca autoplay, inicia no primeiro clique/scroll
- **Cursor**: SVG customizado no desktop, cursor padrão no mobile
- **Partículas**: 40-60 desktop, 15-20 mobile, 3-4 cores misturadas
- **Cliques**: SVG via createElementNS (nunca innerHTML, nunca emojis)

## Dependências

- **Lenis** (CDN) — smooth scroll
- **GSAP + ScrollTrigger** (CDN) — animações e crossfade dos vídeos
- Sem bundler, sem npm, sem framework — vanilla HTML/CSS/JS

## Assets Atuais

- `fotos/1gi.jpg` — Gi com cocar de penas (para seção "sobre")
- `fotos/2gi.jpg` — Gi em prece junto à árvore (para hero)
- `videos/video1.mp4` — Primeiro vídeo (~5-7s)
- `videos/video2.mp4` — Segundo vídeo (~5-7s)
- `videos/video3.mp4` — Terceiro vídeo (~5-7s)
- Áudio: ainda não fornecido (tambores + natureza em loop)

## Convenções

- Skills ficam em `.agents/skills/<nome>/`
- Cada skill tem SKILL.md como índice + arquivos numerados (01-, 02-, etc.)
- Máximo ~400 linhas por arquivo de skill
- Não criar versões traduzidas (SKILL-PT.md) — manter apenas 1 SKILL.md por skill
- Todo SVG dinâmico deve usar DOM methods (createElementNS), nunca innerHTML
