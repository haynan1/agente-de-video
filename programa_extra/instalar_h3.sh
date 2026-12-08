#!/bin/bash
# MiniMax H3 Long Take (Motion Context V2) no ComfyUI, para Pod Linux da RunPod (RTX 5090 / L40S).
# Adaptado de referencias/minimax-h3 (guia Windows). Uso: nohup setsid bash /workspace/instalar_h3.sh > /workspace/h3_install.log 2>&1 &
set -uo pipefail
export PIP_BREAK_SYSTEM_PACKAGES=1   # Ubuntu 24.04 (PEP 668); a maquina e descartavel
W=/workspace; C=$W/ComfyUI; M=$C/models
log(){ echo "$(date -u +%H:%M:%S) $*"; }

log "1/6 pacotes do sistema"
apt-get update -qq && apt-get install -y -qq aria2 ffmpeg git > /dev/null

log "2/6 ComfyUI"
[ -d $C ] || git clone -q https://github.com/comfyanonymous/ComfyUI.git $C
# ComfyUI >= 0.47 exige PyTorch com CUDA 13 (cu130) para as operacoes int8 otimizadas do comfy-kitchen
pip install -q --upgrade torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu130
cd $C && pip install -q -r requirements.txt

log "3/6 custom nodes (Easy-Media e KJNodes)"
cd $C/custom_nodes
[ -d comfyui-easy-media ] || git clone -q https://github.com/yolain/ComfyUI-Easy-Media.git comfyui-easy-media
[ -d ComfyUI-KJNodes ] || git clone -q https://github.com/kijai/ComfyUI-KJNodes.git ComfyUI-KJNodes
pip install -q -r ComfyUI-KJNodes/requirements.txt
grep -m1 '^version' comfyui-easy-media/pyproject.toml

log "4/6 SageAttention"
pip install -q sageattention && python3 -c "import triton, sageattention; print('sage ok', sageattention.__file__)" || echo "SAGE FALHOU"
# pip so entrega SageAttention 1.x; o patch KJ do H3 exige a 2.x. No workflow: no 27 em bypass e no 13 (comfy kitchen attention) entre UNet e LoRA

log "5/6 modelos (~55 GB)"
H=(); [ -n "${HF_TOKEN:-}" ] && H=(--header="Authorization: Bearer $HF_TOKEN")
baixa(){ mkdir -p "$M/$1"; aria2c -q -c -x16 -s16 -k8M "${H[@]}" -d "$M/$1" -o "$2" "$3" && log "ok $1/$2 $(du -h "$M/$1/$2" | cut -f1)" || log "FALHOU $2"; }
R=https://huggingface.co
baixa diffusion_models Minimax-h3_Singularity_ref2va_Pruned_v1.3_int8.safetensors $R/WarmBloodAban/Minimax-h3_Singularity/resolve/main/Minimax-h3_Singularity_ref2va_Pruned_v1.3_int8.safetensors &
baixa text_encoders qwen3vl_32b_minimax_h3_int8_convrot.safetensors $R/Comfy-Org/MiniMax-H3/resolve/main/text_encoders/qwen3vl_32b_minimax_h3_int8_convrot.safetensors &
baixa vae minimax_h3_video_vae_int8_convrot.safetensors $R/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_video_vae_int8_convrot.safetensors &
baixa vae minimax_h3_audio_vae_fp32.safetensors $R/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_audio_vae_fp32.safetensors &
baixa loras minimax_h3_ref2v_turbo_4step_v0.1_comfyui_bf16.safetensors $R/Comfy-Org/MiniMax-H3/resolve/main/loras/minimax_h3_ref2v_turbo_4step_v0.1_comfyui_bf16.safetensors &
baixa vae_approx taeh3.safetensors $R/Kijai/MiniMax-H3-TAE/resolve/main/vae_approx/taeh3.safetensors &
baixa latent_upscale_models minimax_h3_latent_upscaler_3d_bf16.safetensors $R/LBH-123-AI/Minimax_h3_latent_Upscaler/resolve/main/minimax_h3_latent_upscaler_3d_conv_v1/minimax_h3_latent_upscaler_3d_conv_v1_bf16.safetensors &
wait

log "6/6 workflow e ComfyUI (so em 127.0.0.1, acesso por tunel SSH)"
mkdir -p $C/user/default/workflows
[ -f $W/workflow-minimax-h3-longos.json ] && cp $W/workflow-minimax-h3-longos.json $C/user/default/workflows/
cd $C && nohup setsid python3 main.py --listen 127.0.0.1 --port 8188 > $W/comfyui.log 2>&1 < /dev/null &
for i in $(seq 1 60); do curl -s 127.0.0.1:8188 > /dev/null && break; sleep 5; done
curl -s 127.0.0.1:8188 > /dev/null && log "H3 INSTALADO" || log "COMFYUI NAO SUBIU: ver comfyui.log"
