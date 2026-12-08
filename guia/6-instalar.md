# 6. Instalar
Tudo aqui roda DENTRO da máquina alugada, por SSH. Nunca no computador dela (regra 10): o instalador para sozinho se não for a máquina certa.
1. Envie `programa/instalar.sh` para `/workspace/instalar.sh` e `programa/juntar.sh` para `/workspace/juntar.sh`. No Windows, depois de enviar rode `sed -i 's/\r$//' /workspace/*.sh` na máquina.
2. Rode em segundo plano: `ssh ... "mkdir -p /workspace/logs; nohup bash /workspace/instalar.sh > /workspace/logs/instalar.log 2>&1 < /dev/null &"`
3. A cada 1 a 2 minutos: `tail -3 /workspace/logs/instalar.log`. Conte em uma linha simples ("baixando o modelo, 20 de 37").
4. **INSTALADO** = pronto. **PAROU** = erro (veja problemas). Referência: cerca de 13 minutos.
5. Parado há 10 minutos ou baixando menos de 1 GB por minuto: diga o custo e sugira apagar e criar outra. Passou de 70% e segue avançando: espere.

**Se disser que falta o token** (o segredo não chegou): ela abre **Connect → Jupyter Lab → Terminal** (tela preta de comandos), cola `bash /workspace/instalar.sh token`, cola o token (não aparece na tela, é normal) e aperta Enter. Quando aparecer TOKEN OK, ela avisa e você repete o passo 2. Não olhe essa tela enquanto ela cola.
