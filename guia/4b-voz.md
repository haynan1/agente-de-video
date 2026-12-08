# 4b. Voz no computador (VoiceStudio)
O VoiceStudio é um programa de voz gratuito e de código aberto (github.com/debpalash/VoiceStudio). Ele grava a narração no computador dela, sem pagar por palavra. **Instale sempre**, mesmo que este vídeo não tenha fala. Não gasta nada na RunPod: faça antes de ligar a máquina.

Este é o ÚNICO programa que vai no computador dela. O programa de vídeo fica só na máquina alugada (regra 10).

## 1. Conferir o computador
- **Mac:** menu Apple → Sobre este Mac. Chip **Apple M1, M2, M3, M4…** = funciona. **Intel** = a parte de voz não roda: vá para "Sem VoiceStudio".
- **Windows 10 ou 11:** funciona. Com placa NVIDIA fica rápido; sem ela, funciona mais devagar. Windows em chip Snapdragon (ARM) = funciona, mas é mais lento.
- **Espaço livre:** pelo menos 10 GB. Menos que isso: diga quanto tem e peça para liberar.
- **Já tem?** Mac: existe `/Applications/VoiceStudio.app`. Windows: procure VoiceStudio no menu Iniciar. Tem: pule para o passo 3.

## 2. Baixar e instalar
Explique e peça o ok: "vou baixar o VoiceStudio, uns 270 MB, do site oficial dele". Baixe **só** da página oficial de versões: `https://github.com/debpalash/VoiceStudio/releases/latest` (o nome exato do arquivo está lá ou em `https://api.github.com/repos/debpalash/VoiceStudio/releases/latest`).

| Computador | Arquivo |
|---|---|
| Mac com chip Apple | `VoiceStudio-<versão>-mac-arm64.dmg` |
| Windows comum | `VoiceStudio-<versão>-win-x64.exe` |
| Windows Snapdragon | `VoiceStudio-<versão>-win-arm64.exe` |

Confira o arquivo com o `SHA256SUMS.txt` da mesma página (Mac: `shasum -a 256 arquivo` · Windows: `certutil -hashfile arquivo SHA256`). O número não bateu: apague e baixe de novo.

- **Mac:** abra o `.dmg` e arraste o VoiceStudio para **Aplicativos** (ou faça você: `hdiutil attach`, copie para `/Applications`, `hdiutil detach`). Ela abre com dois cliques. Se o Mac reclamar, **não clique em "Mover para o Lixo"**: é porque o programa não vem da loja da Apple.
  - **"O desenvolvedor não pode ser verificado"**: ela clica **OK**, abre **Ajustes do Sistema → Privacidade e Segurança**, desce até o aviso do VoiceStudio e clica **Abrir Mesmo Assim** (clique dela).
  - **"Está danificado"** (esse caminho não aparece): com o arquivo conferido, explique que você vai tirar só deste programa a marca de "baixado da internet", peça o ok e rode `xattr -dr com.apple.quarantine "/Applications/VoiceStudio.app"`.
- **Windows:** ela dá dois cliques no `.exe`. Se aparecer **"O Windows protegeu o computador"**: **Mais informações** → **Executar assim mesmo** (o clique é dela).

## 3. Primeira abertura
- Na primeira vez ele baixa sozinho o que precisa (alguns GB, de 5 a 20 minutos). Diga isso e espere.
- Pergunta sobre **analytics** (mandar dados de uso): a escolha é dela, sugira **não**. Você nunca responde por ela.
- Pediu para baixar um modelo de voz: diga o tamanho e a licença que aparecem na tela e peça o ok.
- Não abriu ou travou na preparação: tente uma vez fechar e abrir de novo. Repetiu: vá para "Sem VoiceStudio" e siga o vídeo.

## 4. Teste (só diga "instalado" depois disto)
Você gera a voz pela ligação local do programa (com ele aberto; ela não precisa mexer em nada):
1. `curl -s http://localhost:3900/health` precisa responder. Não respondeu: peça para ela abrir o VoiceStudio e esperar a preparação terminar.
2. Vozes disponíveis: `curl -s http://localhost:3900/audio/voices`.
3. Gerar: `curl -s -X POST http://localhost:3900/v1/audio/speech -H "Content-Type: application/json" -d '{"model":"omnivoice","input":"Olá, este é um teste de voz.","voice":"default","response_format":"wav"}' -o voz/teste.wav`
4. Confira que o arquivo existe e tem alguns segundos; peça para ela ouvir. Ouviu: instalado.
Recusou porque falta o modelo: rode `curl -s http://localhost:3900/models`, diga o tamanho e a licença do modelo e peça o ok; ela instala pela tela (Model Catalogue) ou você manda `POST /models/install` com o `repo_id`. As outras rotas estão em `http://localhost:3900/openapi.json`. Use só para gerar e salvar áudio.

## 5. A voz de cada cena (se o roteiro tiver fala)
- **Uma fala por cena, curta**: cerca de 2,5 palavras por segundo. Cena de 4 s ≈ 10 palavras. Fala maior que a cena é cortada no fim.
- **Escolha da voz**: gere a mesma frase em 2 ou 3 vozes da lista (passo 4) e ela escolhe ouvindo. Quer uma voz criada por descrição ("voz feminina, 30 anos, calma"): ela cria na tela **Voice design** e te diz o nome; você usa esse nome em `"voice"`. Clonar voz **só da própria pessoa** ou com autorização escrita dela. Nunca voz de famoso.
- Gere, salve na pasta `voz` com o número da cena: `voz-1.wav`, `voz-2.wav` (mp3 também serve). Confira a duração de cada uma contra a cena e peça para ela ouvir e aprovar.
- **Para anúncio pago**: a licença do modelo de voz aparece no gerenciador de modelos (Model Manager). Se disser que não permite uso comercial, avise e sugira ElevenLabs (plano pago).

## Sem VoiceStudio (Mac Intel, pouco espaço, não instalou)
Siga sem voz, ou ela cria a voz em elevenlabs.io (plano pago para anúncio) e salva os arquivos na pasta `voz` com os mesmos nomes. Não insista mais de uma vez: o vídeo continua sem isso.
