# 5. Criar a máquina (aqui começa a cobrar)
Confirme antes: saldo, segredo hf_token, chave salva, imagens e movimentos aprovados, vozes aprovadas (se tiver fala).
A máquina é SEMPRE a alugada: o programa de vídeo nunca vai no computador dela (regra 10).

Com o Chrome: abra **console.runpod.io/deploy** e preencha você. Sem o Chrome: guie item por item.
1. **Workload** (o que vai rodar): deixe o **PyTorch** que já vem.
2. **Set overrides** (ajustes):
   - **Container image**: `runpod/pytorch:1.0.2-cu1281-torch280-ubuntu2404` (a versão que usamos em produção; se a RunPod não aceitar, deixe a que veio)
   - marcados: **Start Jupyter notebook** e **SSH terminal access**
   - **Container disk**: **100**
   - **Exposed TCP ports**: tem que ter **22**
   - **Environment variables** → adicionar: nome `HF_TOKEN`, valor `{{ RUNPOD_SECRET_hf_token }}` (é só o apelido do segredo, não o segredo)
   - **Set overrides** para salvar
3. **Compute → GPU**: busque uma de **48 GB**: L40S, RTX 6000 Ada ou L40. "Out of capacity" = sem estoque. Nenhuma? Mostre outras de 48 GB ou mais com o preço e deixe ela escolher. Não use menos de 48 GB.
4. **On-Demand** (por hora). Sem volume. Confira **Total disk 100 GB**. O aviso "Nothing mounted" pode ignorar: vamos apagar tudo no fim.
5. Diga o **Total / hour** da tela e quanto tempo deve levar (a conta de `aprendizados.md`: 15 min + 5,5 min por cena). **Ela clica em Deploy Pod.** Grave a hora e o preço no ESTADO.

## Entrar
1. Na lista de **Pods**, abra a máquina → **Connect** → **SSH over exposed TCP**: traz o IP e a porta. (A linha que usa `ssh.runpod.io` não serve para enviar arquivos.)
2. Comando base, com `IP`, `PORTA` e `DATAHORA` (nova a cada máquina), rodado nesta pasta:
   `ssh -i ~/.ssh/agente_video -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=conhecidos_DATAHORA -o ConnectTimeout=15 -o ServerAliveInterval=30 -p PORTA root@IP`
   No Windows use `"%USERPROFILE%\.ssh\agente_video"` dentro de `cmd /c "..."`.
3. Teste: `... "nvidia-smi --query-gpu=name,memory.total --format=csv,noheader"` deve mostrar a placa.
Sem IP ou sem entrar em 5 minutos: ela apaga (guia 9) e cria outra. `Permission denied` = a chave foi salva depois de criar a máquina.

## Enviar e baixar arquivos
- Mac/Linux/Git Bash: enviar `ssh ... "cat > DESTINO" < ARQUIVO` · baixar `ssh ... "cat ORIGEM" > ARQUIVO`
- Windows PowerShell: o mesmo, dentro de `cmd /c "..."` (o `>` do PowerShell estraga vídeo).
Confira sempre o tamanho dos dois lados.
