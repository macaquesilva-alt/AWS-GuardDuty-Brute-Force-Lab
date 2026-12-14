# Consultas — CloudWatch Logs Insights

Exemplos defensivos. Pressupõem que logs de autenticação Linux já foram enviados a um log group do CloudWatch Logs e estão disponíveis em `@message`. Ajuste o período no console.

## Eventos SSH relevantes

```sql
fields @timestamp, @message
| filter @message like /Failed password|Invalid user|Accepted publickey|Accepted password|session opened|session closed/
| sort @timestamp asc
| limit 500
```

## Falhas de um IP específico

```sql
fields @timestamp, @message
| filter @message like /Failed password|Invalid user/
| filter @message like /<IP_SUSPEITO>/
| sort @timestamp asc
| limit 500
```

## Autenticações aceitas

```sql
fields @timestamp, @message
| filter @message like /Accepted publickey|Accepted password/
| sort @timestamp asc
| limit 500
```

## Contagem exploratória

```sql
fields @message
| filter @message like /Failed password|Invalid user|Accepted publickey|Accepted password/
| parse @message /(?<event>Failed password|Invalid user|Accepted publickey|Accepted password)/
| stats count(*) as total by event
| sort total desc
```

## Observações

- O formato varia por distribuição e configuração OpenSSH; adapte os padrões aos eventos reais.
- Sem ingestão dos logs do host, as consultas não encontrarão eventos. Verifique agente, permissões e retenção.
- As consultas não substituem análise dos arquivos originais nem correlação com GuardDuty, VPC Flow Logs e VPN.
- CloudTrail não contém eventos de autenticação SSH do sistema operacional.
- Uma falha não prova que todas as tentativas falharam; procure eventos de autenticação aceita e valide a cobertura.
