# Problemas e soluções
| O que aparece | O que fazer |
|---|---|
| Não acho a aba Code | Plano pago do Claude e aplicativo atualizado (claude.com/download) |
| Codex não segue o agente | Abrir a pasta **Agente de Video** no Codex (ele lê o `AGENTS.md` dela) e escrever: leia o AGENTS.md desta pasta e comece |
| Codex: comando sem internet, "network", "sandbox" ou "permission" | Ela aprova o comando; continuou sem rede: liberar acesso à rede nas permissões do Codex. Nunca escolher "pular todas as aprovações" |
| Codex: não acho o Codex for Chrome nos Plugins | Atualizar o aplicativo. Não apareceu: seguir sem o Chrome (fim do guia 1) |
| O Chrome não conecta | Mesma conta nos dois; reiniciar; guia 1. Se não for, seguir sem ele |
| Pagamento recusado na RunPod | Banco bloqueou compra internacional: liberar no app do banco ou outro cartão |
| Recarregou errado (ex.: US$200) | Suporte da RunPod: menu **Support & resources**. Não prometa reembolso |
| Out of capacity | Sem estoque: outra placa de 48 GB ou tentar mais tarde |
| Permission denied (publickey) | Chave salva depois da máquina: apagar e criar outra |
| Connection refused, timeout | Ligando: esperar 1 minuto. Depois de 5, apagar e criar outra |
| Host key verification failed | Usar outro nome em UserKnownHostsFile |
| Hugging Face recusou (401/403) | Aceitar a licença com a MESMA conta do token e criar token Read novo; atualizar o segredo |
| falta o token | Fim do guia 6 |
| só X GB livres | Criar de novo com Container disk 100 |
| o OpenField está desligado | `bash /workspace/ligar.sh` |
| out of memory | Placa com menos de 48 GB ou cena longa: 4 segundos |
| `\r: command not found` | `sed -i 's/\r$//' /workspace/*.sh` |
| "este instalador é só para a máquina alugada" | Você rodou no computador dela: pare. Rode só por SSH, na máquina |
| "placa com menos de 48 GB" | Apagar a máquina e criar outra com placa de 48 GB |
| VoiceStudio "danificado" ou "não verificado" (Mac) | `guia/4b-voz.md`, passo 2 |
| VoiceStudio não abre ou trava na preparação | Fechar e abrir uma vez. Repetiu: seguir sem ele (fim do `guia/4b-voz.md`) |
| Vídeo deformado | Ver a tabela "O que dá errado" em `aprendizados.md` |
| Saldo acabou no meio | A máquina desliga e pode apagar tudo: recarregar e conferir em Pods |
