# Print to the Top · artes para a Godot

Todas as imagens são PNG com fundo transparente (menos os cenários e as cenas da abertura, que são imagens inteiras).
As medidas exatas de cada peça estão em `sprites.json`. Os GIFs em `previews/` mostram como cada animação deve ficar.

## Como importar

1. Na importação das texturas, deixe **Filter** ligado (Linear) e **Mipmaps** ligado: as artes estão em alta resolução e vão ser reduzidas na tela. Pixel perfeito (Nearest) não combina com elas.
2. Cada animação é uma **tira horizontal**: os quadros estão lado a lado, todos do mesmo tamanho. No `SpriteFrames`, use "Adicionar quadros de uma folha de sprites" com **hframes = quadros** e **vframes = 1**.
3. **Escala:** `sprites.json` traz `escala` = largura na tela ÷ largura do quadro, pensando numa tela de 400 × 640. Se o projeto usa outra resolução, multiplique (tela de 800 × 1280 → escala × 2).
4. **Personagem:** todos os quadros estão alinhados pelo centro do corpo (`ancora`). Use esse ponto como origem do `AnimatedSprite2D` (offset = -âncora + metade do quadro) para o corpo não pular quando a animação troca.

## O que tem em cada pasta

| Pasta | Conteúdo |
| --- | --- |
| `personagem/` | Printer Guy: `idle`, `fly`, `fall`, `no_paper`, `paper_jam` e `nitro` |
| `obstaculos/` | andaime, pombo (olha para a direita; espelhe para a esquerda), copiadora e café |
| `itens/` | resma (+40% de papel) e cartucho (power-up do nitro, com brilho piscando) |
| `efeitos/` | rastro de papel, impacto da morte, fumaça do sem-papel, aviso "!" |
| `efeitos/tinta/` | rastro do nitro: gotas e respingos (4 cores, sorteie uma), jato de tinta e linhas de velocidade |
| `cenario/` | fachada (um andar, emenda na vertical sem costura), céu em pé e céu deitado |
| `abertura/` | cenas da abertura (1 a 7) e o carimbo URGENTE |
| `ui/` | logo |

## Animações

| Animação | Quadros | fps | Repete |
| --- | --- | --- | --- |
| idle | 4 | 6 | sim |
| fly | 6 | 12 | sim; depois da 1ª volta, só os quadros 3 a 5 |
| fall | 4 | 10 | sim; depois da 1ª volta, só os quadros 1 a 3 |
| no_paper | 4 | 10 | sim |
| paper_jam | 6 | 12 | não; para no último quadro |
| nitro | 6 | 14 | sim |
| andaime | 2 | 3 | sim |
| pombo | 4 | 10 | sim |
| copiadora, café | 2 | 8 | sim |
| cartucho | 4 | 8 | sim |
| jato de tinta, linhas de velocidade | 3 e 2 | 12 | sim |
| impacto, fumaça | 3 | 12 | não |

## Cena de abertura (carta da diretoria)

1. `1_sala_vazia` ou `2_sala_panico` de fundo.
2. `3_envelope` aparece; ao tocar, troca para `4_memorando`.
3. O texto da carta entra por cima do memorando num `RichTextLabel`, com `Tween` em `visible_ratio` de 0 a 1 (efeito de máquina de escrever). Fonte sugerida: Courier Prime (gratuita, Google Fonts).
4. `carimbo_urgente` bate no papel: `rotation_degrees = -14`, `modulate.a = 0.88`, `Tween` de `scale` 2.2 → 1.0 em 0,25 s.
5. Botão: primeiro toque completa o texto, segundo toque ("Aceitar a missão") segue para a virada.
6. `5_olhar_impressoras`: ele olha para as impressoras e a fita. Segure uns 2 s, com um zoom lento (`Tween` de `scale` 1.0 → 1.05) para dar suspense.
7. `6_ideia_fita`: a ideia. Um "ding" e um leve tremor da câmera vendem o momento da lâmpada.
8. `7_decolagem`: ele sai pela janela. Um corte rápido (ou flash branco de 0,1 s) leva direto para a gameplay.

Texto da carta:

> MEMORANDO INTERNO Nº 0042/26
> DE: Diretoria Executiva · PARA: Setor de Impressão · ASSUNTO: Entrega de memorando
>
> Prezado colaborador,
> O memorando em anexo deve ser entregue em mãos ao Chefão, no último andar, HOJE.
> Informamos que os elevadores estão em manutenção, as escadas foram interditadas pelo RH e a verba de deslocamento foi cortada.
> Disponibilizamos, em caráter excepcional, duas impressoras e um rolo de fita adesiva.
> Contamos com sua proatividade.
> A Diretoria
>
> P.S.: o não cumprimento acarretará demissão imediata.

As cenas da abertura e o céu horizontal são 16:9 (deitados). Se o jogo for em pé, centralize e corte as laterais, ou use a cena dentro de uma moldura.

## Cores da interface

Ciano `#00A6D6` · Magenta `#E6007E` · Amarelo `#FFD400` · Tinta `#15151A` · Papel `#F4F1EA` · Visor LCD `#0E1A12` com texto `#7DFF9A`. Fontes: Archivo (interface) e VT323 (HUD). Guia completo no design system do Printer Guy.
