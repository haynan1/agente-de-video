# 7. Gerar as cenas
Releia `aprendizados.md`.
1. Envie cada imagem de `quadros` para `/workspace/quadros/`.
2. **Só a cena 1:** `ssh ... "cd /workspace && nohup python3 gerar.py cena1.png 'MOVIMENTO EM INGLES' 4 > logs/cena1.log 2>&1 < /dev/null &"`. O movimento não pode ter aspas, `$`, crase nem quebra de linha.
3. Acompanhe `logs/cena1.log`. Saem 2 versões: `videos/cena1_1.mp4` e `cena1_2.mp4`. A primeira demora mais; depois, cerca de 3 minutos cada (na L40S). Fim = "Baixe os vídeos". PAROU = erro.
4. Baixe para a pasta `videos` daqui, confira como em `aprendizados.md` (olhe os quadros você mesmo), diga qual versão recomenda e por quê, e peça para ela assistir.
5. **Aprovou a cena 1?** Faça as outras, uma por vez, sem parar: a próxima começa assim que a anterior acaba, para a máquina não ficar ociosa. Confira cada uma enquanto a seguinte gera.
6. **Ficou ruim?** Primeiro: movimento mais simples ou 3 segundos. Segunda vez ruim: o problema é a imagem; conserte a imagem. No máximo 2 tentativas por cena sem perguntar, porque cada uma custa.
Baixe cada cena assim que ficar pronta.
