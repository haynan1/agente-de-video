# Entrada: imagens prontas para animar

Aqui você entrega as imagens que gerou (no ChatGPT, no Gemini ou onde for), e eu animo.

## Como entregar
1. Copie a pasta `_modelo-projeto` e renomeie com o nome do vídeo. Exemplo: `entrada/meu-video/`.
2. Coloque as imagens em `imagens/`, numeradas pela ordem do roteiro:
   - `cena01.png`, `cena02.png`, `cena03.png`...
   - Variações da mesma cena: `cena03a.png`, `cena03b.png` (eu escolho, ou você indica).
3. Coloque o roteiro em `roteiro.md`, seja o meu ou o do ChatGPT. Se não tiver, uma linha por cena já basta: o que acontece e quanto tempo dura.
4. Opcional, em `referencias-extras/`: foto do produto, folha do personagem e vídeo de movimento. Elas viram `<Picture N>` e `<Video N>`.
5. Me avise: "projeto meu-video pronto".

## O que eu faço com isso
1. **Confiro cada imagem antes de ligar a máquina:** mãos, rosto, texto, coerência do personagem e do produto entre as cenas, e formato vertical 9:16. Imagem com defeito volta para você com o motivo, antes de gastar GPU.
2. Escrevo o movimento e o prompt de cada cena, e você aprova.
3. Você liga a máquina. Eu gero **uma cena de teste**, você aprova, e eu gero as outras.
4. Confiro cada cena quadro a quadro, monto o vídeo e salvo em `videos/<projeto>/`.

## Para as imagens saírem boas para animar
- **Vertical 9:16**, pelo menos 1080 x 1920.
- **O mesmo personagem em todas as cenas:** gere a partir da mesma folha de modelo e coloque-a em `referencias-extras/`.
- **Pose no começo da ação, não no meio.** Exemplo: "parada, prestes a correr" anima melhor que "no ar, no meio do passo".
- **Sem texto nem logo na imagem.** Legenda e marca entram na edição.
- **Espaço para a câmera:** não corte cabeça nem pés se a cena vai ter movimento.

## Onde roda
A animação roda no ComfyUI da máquina alugada na RunPod. Eu comando tudo daqui: envio as imagens, gero e trago o resultado. Este computador não tem placa de vídeo para o modelo, então nada de geração local nele.
