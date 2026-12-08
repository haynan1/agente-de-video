# De onde tirar referências e contexto

Antes de usar, confira a licença na página de origem: a das fontes muda.

## 1. Movimento de corpo (o que mais melhora o controle de cena)
O H3 aceita até 3 vídeos de referência por trecho. O caminho mais controlável é montar o movimento em 3D sem acabamento e deixar o H3 colocar o estilo.

| Fonte | O que é | Licença (conferir) | Uso |
|---|---|---|---|
| **Mixamo** (Adobe) | Milhares de animações prontas: andar, correr, virar, acenar, tropeçar | Gratuito com conta Adobe; permite uso comercial | Aplicar num boneco cinza → Blender → vídeo de 2 a 15 s |
| **Blender** | Programa 3D gratuito | GPL, livre | Previz: posição da câmera, lente, trajeto, tempo de cada batida |
| **CMU Motion Capture Database** | Captura de movimento real, cerca de 2.500 tomadas | Uso livre, inclusive comercial | Movimentos naturais que o Mixamo não tem |
| **Rokoko** (biblioteca de movimentos) | Captura de movimento com pacotes gratuitos e pagos | Varia por pacote | Gestos e atuação mais finos |
| **ActorCore** (Reallusion) | Captura de movimento profissional, parte gratuita | Varia por item | Interação com objeto, emoção |
| **Pexels / Pixabay** (vídeo) | Vídeo real de pessoas andando e correndo | Uso comercial livre, sem marcas nem pessoas em destaque no anúncio | Referência de ritmo e do peso do corpo |
| **Freepik** | Banco de vídeos com licença | Conforme o plano | Busca rápida por "woman running past shop window" |

**Não usar no anúncio:** Bandai Namco Motion Dataset (CC BY-NC-ND, sem uso comercial) e AMASS (só pesquisa). Servem para estudo, não para gerar.

**Fluxo de previz:** 1) boneco do Mixamo com a animação; 2) Blender: cenário em blocos, câmera com a lente e o trajeto do plano; 3) render cinza de 8 s a 24 fps; 4) entra como `<Video 1>` no trecho. O corpo e a câmera ficam travados e o H3 só pinta o estilo. **Confirme antes** que o checkpoint que você roda lê o vídeo como referência de movimento (teste curto de 5 s).

## 2. Linguagem de animação (estudo, vai para `1-estudo-linguagem/`)
- **Pixar in a Box** (Khan Academy, gratuito): narrativa, personagem, câmera e cor, com a própria Pixar explicando.
- **As 22 regras de narrativa da Pixar** (Emma Coats): base para a bíblia de cada vídeo.
- **The Illusion of Life** (Thomas e Johnston): os 12 princípios da animação. Antecipação, exagero e ação secundária são os que mais transformam o prompt.
- **The Animator's Survival Kit** (Richard Williams): ciclos de andar e correr, peso, tempo. Daqui sai o vocabulário para pedir "andar apressado" sem virar deslize.
- **Story Spine** (Kenn Adams): "Era uma vez... Todo dia... Até que um dia... Por causa disso... Até que finalmente...". Estrutura de 30 a 60 s que cabe num anúncio.
- **Making-ofs e "Sweatbox"** dos filmes (extras de Blu-ray, canais oficiais): como decidem câmera e cor.
- **Trailers e cenas oficiais no YouTube**: para medir timing. Você manda o link e eu extraio os quadros e o ritmo.

## 3. Look e materiais (para nossas imagens de referência)
- **Poly Haven** (CC0): HDRIs e texturas. Dá luz consistente se a gente montar cenário em 3D.
- **Fab / Megascans**: materiais realistas (malha, madeira, vidro) para estudo de textura.
- **Gemini** (o que já usamos): gera a folha de modelo do personagem e os cenários originais.

## 4. Desempenho na máquina alugada
| Melhoria | Ganho | Custo |
|---|---|---|
| **Volume de rede na RunPod** guardando os 55 GB de modelos | Corta a instalação de ~13 min para ~2 min a cada sessão | cerca de US$0,07/GB/mês → ~US$7/mês para 100 GB (conferir preço e data center) |
| **Modo rascunho:** 0,6 MP e 4 passos para aprovar a ação; final em 768×1344 (~1 MP, o máximo treinado) e upscale à parte, com a mesma seed | Esperado ~3x mais rápido na fase de testes | Nenhum |
| **SageAttention 2 compilada** | De 2% a 2× conforme a fonte; com atenção INT8 pode deformar o fim do trecho. Medir antes de adotar | ~10 min de compilação, uma vez só (guardar no volume) |
| **Menos referências por trecho** (3 a 5) | Cada referência pesa em todos os passos | Nenhum |
| **`ref_image_size = match`** em vez de `max` | `max` pode ser várias vezes mais lento; detalhes em `referencias/minimax-h3/conhecimento-h3.md` | Nenhum |
| **Previz 3D** | Menos tentativas: acerta na primeira | Tempo de Blender |

## 5. Contexto que me deixa melhor (é você quem me dá)
1. **Bíblia do personagem:** nome, idade, personalidade em 3 palavras, como anda, um tique, o que nunca faria.
2. **Bíblia de estilo:** 3 a 5 quadros-chave aprovados por nós. Viram o padrão de luz, cor e material.
3. **Bíblia da marca:** tom de voz, cores, o que o produto promete (e o que não pode prometer).
4. **Vídeos que você amou e por quê**, em uma frase cada ("o freio de corpo inteiro aos 0:12").
5. **Métrica do anúncio:** onde a pessoa tem que parar de rolar e o que ela tem que sentir no fim.

## 6. Bibliotecas de anúncios (estudo de criativos)
Testadas em 12/2026. Guarde o que baixar em `1-estudo-linguagem/` (só estudo) e registre num CATALOGO.md.
| Plataforma | O que tem | Acesso | Como baixar |
|---|---|---|---|
| **Biblioteca de Anúncios da Meta** | Todo anúncio ativo no Facebook e no Instagram | Grátis, sem conta | `yt-dlp "https://www.facebook.com/ads/library/?id=<ID>"` (funcionou em 15 de 18) |
| **WhatScales** (`/formats/3d-pixar-animations`, `drama-cartoon-ads`, `mini-drama-singing-ads`) | 6 anúncios por formato, no ar, com a estrutura e os tempos | Grátis para 6 por formato; completo a partir de US$49/mês | MP4 direto na página |
| **Ghostfeed** (blog "Pixar-style 3D story ads") | Os 21 anúncios contados, com links para a Meta e os números do formato | Grátis | Links da Meta + yt-dlp |
| **Starpop** (`/disney-pixar-ads-swipe-file`, `/ai-ad-library`) | 12 exemplos grátis; 31 mil anúncios 3D classificados | Grátis parcial; assinatura | MP4 direto na página |
| **AdManage** | 15,7 milhões de anúncios; o filtro "Pixar Style 3D" fica no produto | Conta | Sem download na parte aberta |
| **TikTok Creative Center** (Top Ads) | Anúncios do TikTok ordenados por resultado | Grátis | Pela página |
| **Foreplay, Atria, Gethookd** | Swipe file e busca de anúncios | Pagos | Extensão do navegador |
| **Behance / Vimeo** | Campanhas de estúdio (moda 3D) | Grátis | Behance bloqueia robô; Vimeo às vezes exige senha |
| **Blender Studio** | Curtas 3D profissionais, licença **CC-BY** | Grátis | YouTube do Blender Studio ou studio.blender.org |
