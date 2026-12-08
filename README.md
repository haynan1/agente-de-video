# Agente de Vídeo

**Um agente de IA que leva qualquer pessoa, do zero, até um vídeo vertical 1080p pronto para Reels e TikTok, com modelos abertos de vídeo rodando numa GPU alugada por hora.**

Você conversa em português com o Claude (aba Code) ou o Codex. O agente planeja as cenas, cria ou recebe as imagens, liga a máquina com você, gera cada cena, confere quadro a quadro, junta tudo e apaga a máquina no fim. Não há instalação pesada no seu computador: o modelo de vídeo roda na nuvem.

```
imagens paradas ──► GPU alugada (RunPod) ──► cenas 9:16 1080p ──► montagem ──► vídeo final
   (Gemini, ChatGPT        │                        ▲
    ou suas fotos)         ├─ LTX-2.5 via OpenField │ cenas curtas, 3 a 5 s
                           └─ MiniMax H3 via ComfyUI┘ plano contínuo de até ~60 s
```

## Por que existe
Modelos abertos de vídeo já entregam qualidade de anúncio, mas pedem uma GPU de 48 a 96 GB, uma instalação frágil e muito ajuste de prompt. Este repositório guarda a **receita operacional**: os guias passo a passo, os instaladores da máquina, as regras de custo e segurança e a estrutura para registrar o que cada produção ensina.

## O que vem aqui (e o que não vem)
Este é o **esqueleto**: a estrutura completa do agente, com a base de conhecimento **zerada**. Ela se preenche com o que você medir nas suas produções.

| Vem | Não vem |
|---|---|
| Instruções do agente (`CLAUDE.md` = `AGENTS.md`) | Vídeos, imagens e projetos gerados |
| Guias das 9 etapas (`guia/`) | Aprendizados de produção de quem criou o projeto |
| Instaladores da GPU (`programa/`, `programa_extra/`) | Material de terceiros (workflows, transcrições) |
| Estrutura da biblioteca de referências e da entrega de imagens | Estado de sessão, chaves e endereços de máquina |
| Modelos de roteiro, movimentos e estado (`modelos/`) | |

## Começo rápido
1. Tenha o **Claude** (plano pago, aba **Code**) ou o **Codex** instalado.
2. Clone este repositório e abra a pasta na sua IA.
3. Escreva **oi**. O agente se apresenta e conduz o resto: contas, recarga, planejamento, máquina e geração.

Detalhes para quem nunca usou: [`COMECE AQUI.md`](COMECE%20AQUI.md).

## Como funciona
| Etapa | Guia | Custo |
|---|---|---|
| 1. Navegador conectado | `guia/1-navegador.md` | — |
| 2. RunPod: conta e recarga | `guia/2-runpod.md` | recarga |
| 3. Hugging Face e chave SSH | `guia/3-preparar-contas.md` | — |
| 4. Planejar cenas e movimentos | `guia/4-planejar.md` | — |
| 4b. Voz (VoiceStudio, opcional) | `guia/4b-voz.md` | — |
| 5. Criar a máquina | `guia/5-maquina.md` | começa a cobrar |
| 6. Instalar | `guia/6-instalar.md` | ~13 min de GPU |
| 7. Gerar (uma cena de teste antes) | `guia/7-gerar.md` | por cena |
| 8. Juntar | `guia/8-juntar.md` | — |
| 9. Apagar a máquina | `guia/9-apagar.md` | para de cobrar |

## Estrutura
```
CLAUDE.md / AGENTS.md     instruções do agente (cópias idênticas)
COMECE AQUI.md            primeiro uso, para iniciantes
guia/                     uma etapa por arquivo + aprendizados.md (zerado) + problemas.md
programa/                 instalador LTX-2.5/OpenField e montagem (rodam só na GPU alugada)
programa_extra/           instalador MiniMax H3 + ComfyUI (plano longo)
entrada/                  onde você entrega as imagens prontas de cada vídeo
biblioteca/               referências: estudo de linguagem, movimento, personagem, produto, cenário, voz
modelos/                  roteiro, movimentos, pedidos de imagem e estado
referencias/              base de conhecimento por modelo (esqueleto) e links de terceiros
```

## Regras que o agente segue
- **Quem gasta é você.** O agente nunca clica em pagar, ligar nem apagar a máquina: ele deixa a tela pronta e diz o valor.
- **Segredos fora da conversa.** Ele nunca pede, lê nem digita senha, token, código ou cartão.
- **Relógio de custo.** Com a máquina ligada, toda mensagem começa com o tempo e o custo.
- **Uma cena de teste antes das outras.** E o resultado é conferido quadro a quadro, não pelo aviso de "pronto".
- **Modelo de vídeo só na máquina alugada.** Computador comum não roda: o modelo usa de 43 a 54 GB de memória de vídeo.
- **Conteúdo:** nada de rosto real sem autorização, depoimento inventado ou cópia de outra marca. Referências servem para estudar a linguagem, nunca para copiar.

## Vídeos que serviram de base
- [Como Gerar Vídeos com IA Local: WanGP, MiniMax H3 e LTX 2.5](https://www.youtube.com/watch?v=uEKxxL7T7eA)
- [How To Use LTX-2 in ComfyUI: FREE AI Videos With Synced Audio (MDMZ)](https://www.youtube.com/watch?v=IVs2uBNyHX0)
- [LTX-2 AI Video: FREE Low VRAM Image to Video with Audio (Wan2GP Tutorial)](https://www.youtube.com/watch?v=TGwog_02a8g)
- [Como instalar o ComfyUI](https://www.youtube.com/watch?v=ByY4LOcs_1Q) (pré-requisito do guia do MiniMax H3)

## Referências técnicas
- MiniMax H3 no ComfyUI: [nó Reference to Video](https://docs.comfy.org/built-in-nodes/MiniMaxH3ReferenceToVideo), [tutorial nativo](https://docs.comfy.org/tutorials/video/minimax/minimax-h3-native), [quadros-chave](https://docs.comfy.org/tutorials/video/minimax/minimax-h3-multiframe)
- [MiniMax H3 (repositório oficial)](https://github.com/MiniMax-AI/MiniMax-H3) · [ComfyUI-MiniMaxH3-Easy](https://github.com/nkxx188/ComfyUI-MiniMaxH3-Easy) · [ComfyUI](https://github.com/comfyanonymous/ComfyUI)
- [RunPod](https://www.runpod.io) · [Hugging Face](https://huggingface.co)

## Licenças dos modelos
O código e os guias deste repositório estão sob a licença MIT. **Os modelos de vídeo não**: cada um tem a própria licença (LTX, MiniMax H3 Community License e os fine-tunes). Confira o uso comercial de cada um antes de veicular anúncio pago.

## Licença
[MIT](LICENSE)
