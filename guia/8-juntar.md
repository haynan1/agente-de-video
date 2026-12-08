# 8. Juntar as cenas
1. Pergunte qual versão de cada cena e a ordem. Cena boa só no começo: corte na máquina antes (`cd /workspace && ffmpeg -y -i videos/cena2_1.mp4 -t 2.5 -c:v libx264 -crf 17 -an videos/cena2_9.mp4`) e use `cena2_9`.
2. **Voz (opcional):** as vozes aprovadas na etapa 4b, uma por cena, na pasta `voz`: `voz-1.wav`, `voz-2.wav` (ou .mp3). Faltou alguma: gere no VoiceStudio (`guia/4b-voz.md`, passo 5) com a máquina ligada só se for rápido; senão siga sem ela. Envie para `/workspace/voz/` (crie a pasta).
3. Rode `bash /workspace/juntar.sh cena1_1 cena2_2 cena3_1`. Sai `/workspace/videos/final.mp4`. AVISO de voz maior que a cena: encurte a frase, não corte no susto.
4. Baixe para `videos/final.mp4`, confira duração e peça para ela assistir com som.
O agente junta cenas e voz. Legenda e música não estão incluídas: diga isso se ela pedir.
