# Biblioteca de referências

Cada coisa tem uma pasta, e a pasta define o destino: **estudar** (eu assisto e traduzo em direção) ou **gerar** (entra no MiniMax H3 como `<Picture N>`, `<Video N>` ou `<Audio N>`).

| Pasta | O que colocar | Destino |
|---|---|---|
| `1-estudo-linguagem/` | Pixar, Disney, DreamWorks, trailers, anúncios de outras marcas | **Só estudo.** Nunca vai para a máquina. |
| `2-movimento/` | Vídeos de movimento: corrida, andar, gestos, reação | **Estudo meu.** Eu meço ritmo, peso e tempo e traduzo em direção no prompt. Não vai para a máquina. |
| `3-personagens/` | Personagens **originais nossos** (folha de modelo: frente, 3/4, perfil, costas) | `<Picture N>` |
| `4-produto/` | Fotos do produto (macro da textura, cor fiel) | `<Picture N>` |
| `5-cenarios/` | Cenários gerados por nós ou com licença livre | `<Picture N>`, só no trecho 1 |
| `6-audio-voz/` | Timbre de voz (voz própria ou licenciada), ambiente | `<Audio N>` |
| `7-previz-3d/` | Renders cinza do Blender/Mixamo para bloquear câmera e corpo | `<Video N>` |
| `_analises/` | Onde eu salvo folhas de quadros, ritmo medido e notas | Gerado por mim |
| `../entrada/` | Imagens prontas de cada vídeo + roteiro | Modelo em `entrada/_modelo-projeto/` |

## Como nomear (para eu achar e entender sem perguntar)
`assunto_o-que-observar_fonte.ext`. Exemplos:
- `corrida-vitrine_freio-brusco_pexels-123456.mp4`
- `ratatouille_timing-da-reacao_estudo.mp4`
- `ana_folha-frente-perfil-costas_v2.png`

Link em vez de arquivo também serve: coloque em `links.md` dentro da pasta, uma linha por link com o que observar.

## Limites do H3 por trecho
| Tipo | Máximo | Regra |
|---|---|---|
| Imagens | **9** | Numeradas na ordem em que entram no trecho 1 |
| Vídeos | **3** | 2 a 15 s cada, no máximo 15 s somando os vídeos |
| Áudios | **3** | 2 a 15 s cada, no máximo 15 s somando os áudios |
| Total | **12** | Não dá para lotar os três tipos ao mesmo tempo |

Na prática: **3 a 5 imagens** por cadeia (personagem, produto, cenário, e um segundo personagem se houver). Cada referência entra em todos os passos da geração: mais referências deixam o trecho mais lento, e referências que se contradizem confundem a identidade.

Os trechos seguintes de uma cadeia longa herdam as referências compartilhadas do trecho 1. Para trocar de cenário ou de personagem, começa uma cadeia nova (um novo plano, com corte).

## Regras que não mudam
- Material da Pixar, da Disney ou de qualquer estúdio e marca serve para **estudar linguagem**: ritmo, atuação, timing, câmera, luz. Não entra como referência na geração, e não recriamos cena nem personagem deles.
- Rosto de pessoa real só com autorização por escrito.
- Vídeo de movimento só com licença que permita uso comercial (veja `FONTES.md`).
