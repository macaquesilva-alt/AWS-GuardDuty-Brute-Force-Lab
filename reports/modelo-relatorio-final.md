# Relatório final — Investigação SSH Brute Force

## 1. Identificação

- ID do finding: PREENCHER
- Tipo: `UnauthorizedAccess:EC2/SSHBruteForce`
- Severidade: 8.0 — alta (conforme cenário)
- Conta/região: PREENCHER
- Instance ID: PREENCHER
- Analista/data: PREENCHER

## 2. Resumo executivo

Descreva alerta, recurso afetado, impacto observado e conclusão baseada nas evidências. Diferencie tentativa de acesso e acesso confirmado.

## 3. Escopo

- Janela e fuso: PREENCHER
- IP(s) de origem: PREENCHER
- Porta/protocolo: TCP/22
- Fontes consultadas: PREENCHER
- Limitações de cobertura: PREENCHER

## 4. Evidências

| Fonte | Evidência | Interpretação | Referência |
|---|---|---|---|
| GuardDuty | PREENCHER | PREENCHER | PREENCHER |
| Linux auth log | PREENCHER | PREENCHER | PREENCHER |
| VPC Flow Logs | PREENCHER | PREENCHER | PREENCHER |
| CloudTrail | PREENCHER | PREENCHER | PREENCHER |
| VPN/EDR/outras | PREENCHER | PREENCHER | PREENCHER |

## 5. Análise de autenticação

- Autenticação aceita? SIM / NÃO IDENTIFICADA / INCONCLUSIVO
- Usuários e origens: PREENCHER
- Sessões/comandos suspeitos: PREENCHER
- Cobertura e lacunas dos logs: PREENCHER

## 6. Contenção e correção

- Alterações realizadas: PREENCHER
- Regra SSH anterior/posterior: PREENCHER
- Validação de acesso legítimo: PREENCHER
- Responsável e horário: PREENCHER

## 7. Conclusão

Classificação: TENTATIVA SEM ACESSO CONFIRMADO / COMPROMETIMENTO CONFIRMADO / INCONCLUSIVO.

Justificativa: PREENCHER.

Não use “sem comprometimento” quando houver lacunas relevantes de telemetria. Explique o que foi confirmado e o que permaneceu desconhecido.

## 8. Ações preventivas

- [ ] Restringir SSH a origens autorizadas.
- [ ] Avaliar Session Manager ou solução aprovada.
- [ ] Revisar Security Groups expostos.
- [ ] Centralizar e reter logs de autenticação.
- [ ] Criar alertas e processo de triagem.
- [ ] Revisar acessos e chaves periodicamente.

## 9. Aprovação

- Responsável técnico: PREENCHER
- Revisor: PREENCHER
- Data de encerramento: PREENCHER
