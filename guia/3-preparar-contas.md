# 3. Hugging Face e chave (uma vez só)

## Hugging Face
É o site, grátis, de onde a máquina baixa o modelo de vídeo.
1. Criar conta em **huggingface.co/join** e confirmar o e-mail (ela faz).
2. Abrir **huggingface.co/Lightricks/LTX-2.5**, ler a licença e, se concordar, clicar em **Agree and Access** (aceitar). Resumo honesto: uso comercial grátis para quem fatura menos de US$10 milhões por ano; o site compartilha o contato dela com a empresa do modelo.
3. Abrir **huggingface.co/settings/tokens** → **New token** → tipo **Read** (só leitura) → dar um nome → criar → copiar. O token é uma senha: nunca aqui na conversa.

## Guardar o token na RunPod (ela cola; você não olha)
1. Na RunPod: menu **Secrets** → **Create secret** (criar segredo).
2. Nome: **hf_token**. Valor: colar o token. Salvar.
Depois que ela disser "salvei", pode conferir que existe um segredo chamado hf_token. Não abra o valor.

## A chave da máquina
É o crachá que deixa este computador conversar com a máquina alugada. Tem duas partes: a pública (pode mostrar) e a privada (nunca sai do computador).
1. Se existir `agente_video` na pasta `.ssh` da pessoa, reaproveite; nunca sobrescreva.
2. Senão, crie:
   - Mac/Linux/Git Bash: `mkdir -p ~/.ssh && ssh-keygen -q -t ed25519 -N "" -C agente-video -f ~/.ssh/agente_video`
   - Windows PowerShell: `New-Item -ItemType Directory -Force "$HOME\.ssh" | Out-Null; cmd /c "ssh-keygen -q -t ed25519 -N """" -C agente-video -f ""%USERPROFILE%\.ssh\agente_video"""`
   - Sem `ssh` no Windows: Configurações → Aplicativos → Recursos opcionais → Cliente OpenSSH.
3. Leia SÓ o arquivo `.pub`. Na RunPod: **Credentials → SSH Public Keys → Add SSH key**. Com o ok dela, cole a linha e salve (ou peça para ela colar).
A chave precisa estar salva **antes** de criar a máquina.
