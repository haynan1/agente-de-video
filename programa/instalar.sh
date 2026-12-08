#!/usr/bin/env bash
# Instalador para o RunPod: OpenField + LTX-2.5 (transforma um quadro parado em vídeo).
# Uso, dentro da máquina alugada:   bash /workspace/instalar.sh
# O token do Hugging Face vem do segredo da RunPod (variável HF_TOKEN) ou é pedido na tela.
# Só guardar o token (o agente instala depois):                        bash /workspace/instalar.sh token
# Pode rodar de novo se a internet cair: ele completa só o que falta.
set -eo pipefail
# Trava: o programa de vídeo NUNCA se instala no computador da pessoa, só na máquina alugada (Linux).
[ "$(uname -s)" = Linux ] || { echo; echo "PAROU: este instalador é só para a máquina alugada da RunPod. Nunca rode no computador da pessoa."; exit 1; }
export DEBIAN_FRONTEND=noninteractive
W=/workspace; mkdir -p $W/logs $W/models $W/quadros $W/videos
OF_COMMIT=1c364121cd299da3959d7c8e77e12e9295a37943
COMFY_TAG=v0.38.2
T0=$(date +%s)
diz(){ echo "[$(( ($(date +%s)-T0)/60 )) min] $*"; }
para(){ echo; echo "PAROU: $*"; exit 1; }

# ---- conferências antes de baixar qualquer coisa ----
command -v nvidia-smi >/dev/null || para "esta máquina não tem placa de vídeo. Crie um Pod com GPU."
MEM=$(nvidia-smi --query-gpu=memory.total --format=csv,noheader,nounits | head -1)
[ "$MEM" -ge 44000 ] || para "placa com menos de 48 GB ($MEM MB). O vídeo usa até 43 GB: crie a máquina com uma placa de 48 GB."
LIVRE=$(df -BG --output=avail $W | tail -1 | tr -dc 0-9)
[ "$LIVRE" -ge 60 ] || [ -s $W/.instalado ] || para "só $LIVRE GB livres. Crie o Pod com Container disk de 100 GB."
[ -z "${HF_TOKEN:-}" ] && [ -f /etc/rp_environment ] && . /etc/rp_environment 2>/dev/null || true
case "${HF_TOKEN:-}" in hf_*) (umask 077; printf '%s' "$HF_TOKEN" > /root/.hf_token);; esac
unset HF_TOKEN
if [ -s $W/.instalado ] && [ "${1:-}" != token ]; then bash $W/ligar.sh; exit $?; fi
if [ ! -s /root/.hf_token ]; then
  [ -t 0 ] || para "falta o token. Na máquina, abra o terminal do JupyterLab e rode: bash /workspace/instalar.sh token"
  echo "Cole o token do Hugging Face e aperte Enter (ele não aparece na tela):"
  read -rs TK; echo
  [ -n "$TK" ] || para "token vazio."
  (umask 077; printf '%s' "$TK" > /root/.hf_token); unset TK
fi
COD=$(curl -s -o /dev/null -w '%{http_code}' -L -r 0-0 -H "Authorization: Bearer $(cat /root/.hf_token)" https://huggingface.co/Lightricks/LTX-2.5/resolve/main/vae/ltx-2.5-audio-vae-bf16.safetensors)
case "$COD" in 200|206) ;; *) rm -f /root/.hf_token; para "o Hugging Face recusou (código $COD). Aceite a licença em huggingface.co/Lightricks/LTX-2.5 com a mesma conta e use um token do tipo Read.";; esac
diz "token certo, licença aceita"
[ "${1:-}" = token ] && { echo "TOKEN OK. Volte para a conversa com o agente e escreva: token pronto"; exit 0; }

diz "programas do sistema"
apt-get update -qq >/dev/null 2>&1 || true
apt-get install -y -qq --no-install-recommends ffmpeg xz-utils python3-venv python3-dev build-essential libgl1 libglib2.0-0 git curl >/dev/null 2>&1
command -v node >/dev/null || { curl -fsSL https://nodejs.org/dist/v22.23.4/node-v22.23.4-linux-x64.tar.xz | tar -xJ -C /usr/local --strip-components=1; }
diz "OpenField"
[ -d $W/openfield ] || git clone -q https://github.com/wexloops/openfield.git $W/openfield
git -C $W/openfield checkout -q $OF_COMMIT
(cd $W/openfield && npm ci --no-audit --no-fund > $W/logs/npm.log 2>&1) || para "falhou o npm. Veja /workspace/logs/npm.log"

diz "modelo de vídeo: cerca de 37 GB, baixando junto com o resto"
( cd $W/openfield; export HF_TOKEN="$(cat /root/.hf_token)"; npm run -s models -- --only ltx25 --dest $W/models > $W/logs/modelo.log 2>&1 ) & PM=$!
( while kill -0 $PM 2>/dev/null; do sleep 30; diz "modelo: $(du -sh $W/models 2>/dev/null | cut -f1) de 37G"; done ) & PA=$!
trap 'kill $PA 2>/dev/null || true' EXIT

[ -d $W/ComfyUI ] || git clone -q --filter=blob:none https://github.com/comfyanonymous/ComfyUI.git $W/ComfyUI
git -C $W/ComfyUI checkout -q $COMFY_TAG
[ -x $W/venv/bin/python ] || python3 -m venv $W/venv
$W/venv/bin/pip install -q --upgrade pip wheel 2>&1 | grep -i error || true
$W/venv/bin/python -c "import torch" 2>/dev/null || $W/venv/bin/pip install -q torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu128
$W/venv/bin/pip install -q -r $W/ComfyUI/requirements.txt
diz "motor de vídeo pronto, instalando complementos"
while read -r nome url commit req; do
  case "$nome" in ''|\#*) continue;; esac
  d=$W/ComfyUI/custom_nodes/$nome; [ -d $d ] || git clone -q --filter=blob:none $url $d; git -C $d checkout -q $commit
  [ -f $d/$req ] && $W/venv/bin/pip install -q -r $d/$req
done < <(grep -Ev '^[[:space:]]*(#|$)' $W/openfield/deploy/runpod/nodes.txt)
[ -x $W/proxy/bin/comfy-api-proxy ] || { python3 -m venv $W/proxy; $W/proxy/bin/pip install -q comfy-api-proxy==0.1.6; }
if [ ! -L $W/ComfyUI/models ]; then cp -r --update=none $W/ComfyUI/models/. $W/models/ 2>/dev/null || cp -rn $W/ComfyUI/models/. $W/models/ || true; mv $W/ComfyUI/models $W/ComfyUI/models_original; ln -s $W/models $W/ComfyUI/models; fi

diz "esperando o modelo terminar"
wait $PM || para "o modelo não baixou inteiro. Rode o mesmo comando de novo. Detalhe: /workspace/logs/modelo.log"
kill $PA 2>/dev/null || true
rm -f /root/.hf_token

# ---- o programa que faz o vídeo ----
cat > $W/gerar.py <<'PY'
#!/usr/bin/env python3
"""Quadro parado -> vídeo vertical 1080p.
  python3 /workspace/gerar.py                       (ele pergunta tudo)
  python3 /workspace/gerar.py cena1.png "movimento em inglês" 4"""
import base64, json, os, random, subprocess, sys, time, urllib.error, urllib.request
W = '/workspace'; API = os.environ.get('OPENFIELD_API', 'http://127.0.0.1:3161')
Q = os.environ.get('QUADROS', W + '/quadros'); V = os.environ.get('VIDEOS', W + '/videos')
FIXO = (' Keep the exact scene, person, objects and lighting from the first frame. Realistic cinematic footage.'
        ' No text overlays, no new objects, no deformation, no morphing.')
def api(rota, corpo=None):
    d = json.dumps(corpo).encode() if corpo is not None else None
    r = urllib.request.Request(API + rota, data=d, headers={'content-type': 'application/json'} if d else {})
    try:
        return json.load(urllib.request.urlopen(r, timeout=120))
    except urllib.error.HTTPError as e:
        sys.exit('PAROU: ' + e.read().decode()[:400])
    except urllib.error.URLError:
        sys.exit('PAROU: o OpenField está desligado. Rode: bash /workspace/ligar.sh')
fotos = sorted(f for f in os.listdir(Q) if f.lower().endswith(('.png', '.jpg', '.jpeg', '.webp')) and not f.startswith('.'))
if len(sys.argv) >= 3:
    foto, mov = sys.argv[1], sys.argv[2]; seg = float(sys.argv[3]) if len(sys.argv) > 3 else 4
else:
    if not fotos: sys.exit('Nenhum quadro em /workspace/quadros. Arraste a imagem para essa pasta.')
    print('Quadros:'); [print(f'  {i}. {f}') for i, f in enumerate(fotos, 1)]
    n = input('Número do quadro: ').strip()
    if not n.isdigit() or not 1 <= int(n) <= len(fotos): sys.exit('Número fora da lista.')
    foto = fotos[int(n) - 1]
    mov = input('Movimento (em inglês): ').strip()
    seg = float((input('Segundos (3 a 5, Enter = 4): ').strip() or '4').replace(',', '.'))
if foto not in fotos: sys.exit(f'Não achei {foto} em /workspace/quadros.')
if not mov: sys.exit('Escreva o movimento.')
seg = max(3, min(5, seg)); nome = os.path.splitext(foto)[0]
ext = foto.rsplit('.', 1)[1].lower().replace('jpg', 'jpeg')
img = api('/api/upload', {'name': nome, 'dataUrl': f'data:image/{ext};base64,' + base64.b64encode(open(f'{Q}/{foto}', 'rb').read()).decode()})['name']
for v in (1, 2):
    n = v
    while os.path.exists(f'{V}/{nome}_{n}.mp4'): n += 1
    t = time.time()
    r = api('/api/generate', {'kind': 'video', 'videoModel': 'ltx25', 'prompt': mov + FIXO, 'startImage': img, 'width': 1088, 'height': 1920,
        'count': 1, 'withAudio': False, 'shotName': f'{nome}_{n}', 'seconds': seg, 'fps': 30, 'seed': random.randrange(1, 2**31)})
    print(f'Versão {v} de 2: gerando...', flush=True)
    while True:
        time.sleep(float(os.environ.get('ESPERA', 5)))
        L = api('/api/takes'); L = L.get('takes', L) if isinstance(L, dict) else L
        k = next((x for x in L if x['id'] == r['takeId']), {})
        if k.get('status') == 'done': break
        if k.get('status') in ('error', 'failed', 'canceled'): sys.exit(f"PAROU: {k.get('error') or k['status']}")
        if time.time() - t > 1200: sys.exit('PAROU: passou de 20 minutos. Veja /workspace/logs/comfyui.log')
    subprocess.run(['cp', k['output_path'], f'{V}/{nome}_{n}.mp4'], check=True)
    print(f'Pronto: /workspace/videos/{nome}_{n}.mp4  ({(time.time()-t)/60:.1f} min)', flush=True)
print('Baixe os vídeos da pasta videos. Terminou tudo? Apague a máquina (Terminate).')
PY

cat > $W/ligar.sh <<'SH'
#!/usr/bin/env bash
# Liga o motor de vídeo e o OpenField (só dentro da máquina; nada fica aberto na internet).
W=/workspace; mkdir -p $W/openfield-data $W/openfield-output
curl -fsS -o /dev/null http://127.0.0.1:8188/system_stats 2>/dev/null || (cd $W/ComfyUI && nohup setsid $W/venv/bin/python main.py --listen 127.0.0.1 --port 8188 --preview-method auto > $W/logs/comfyui.log 2>&1 < /dev/null &)
for i in $(seq 1 200); do curl -fsS -o /dev/null http://127.0.0.1:8188/system_stats 2>/dev/null && break; sleep 3; done
export COMFY_MODELS_DIR=$W/models COMFY_URL=http://127.0.0.1:8188 OPENFIELD_DATA=$W/openfield-data OPENFIELD_OUTPUT=$W/openfield-output \
  OPENFIELD_RENDER_TIER=1080p OPENFIELD_VIDEO_DECODE=whole COMFY_PROXY_BIN=$W/proxy/bin/comfy-api-proxy OPENFIELD_JUDGE=0
cd $W/openfield
[ -d dist ] || npm run -s build > $W/logs/build.log 2>&1
curl -fsS -o /dev/null http://127.0.0.1:3161/api/status 2>/dev/null || nohup setsid npm start > $W/logs/openfield.log 2>&1 < /dev/null &
for i in $(seq 1 100); do curl -fsS -o /dev/null http://127.0.0.1:3161/api/status 2>/dev/null && { echo "LIGADO"; exit 0; }; sleep 3; done
echo "PAROU: o OpenField não ligou. Veja /workspace/logs/openfield.log e comfyui.log"; exit 1
SH
diz "ligando o programa"
bash $W/ligar.sh || exit 1
date > $W/.instalado
echo
echo "=============================================="
echo " INSTALADO em $(( ($(date +%s)-T0)/60 )) minutos."
echo " 1. Arraste a imagem para a pasta quadros"
echo " 2. Rode:  python3 /workspace/gerar.py"
echo "=============================================="
