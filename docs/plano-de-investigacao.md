# Plano de investigação

## 1. Preservar o finding

No GuardDuty, registre ID, tipo, severidade, primeira/última observação, recurso, região, IP de origem, porta, protocolo e detalhes do achado. Preserve horário original e fuso.

## 2. Delimitar a janela

- Início/fim e fuso: PREENCHER
- Região AWS: PREENCHER
- Instance ID: PREENCHER
- IP suspeito: PREENCHER

Amplie a busca para antes e depois do alerta, justificando a janela.

## 3. Verificar autenticação Linux

Em Debian/Ubuntu, examine `/var/log/auth.log`; em sistemas RHEL, `/var/log/secure`. O journald também pode conter eventos SSH.

Comandos de leitura:

```bash
sudo grep -Ei 'Failed password|Invalid user|Accepted publickey|Accepted password|session opened|session closed' /var/log/auth.log
sudo journalctl -u ssh --since '<INICIO>' --until '<FIM>'
```

Procure falhas, autenticações aceitas, usuários, IPs de origem, sessões e alterações em contas/chaves. O serviço pode se chamar `sshd`.

## 4. Correlacionar VPC Flow Logs

Filtre pela ENI ou IP privado da instância e porta de destino 22. Correlacione origem, destino, protocolo, ação ACCEPT/REJECT e intervalo.

ACCEPT significa que o tráfego foi permitido no ponto observado; não comprova autenticação SSH. REJECT indica bloqueio no ponto registrado.

## 5. Revisar CloudTrail

Procure alterações em Security Groups, regras de entrada, interfaces de rede e atributos da instância. CloudTrail registra chamadas de API AWS; não registra login SSH nem comandos dentro do Linux.

## 6. Correlacionar outras fontes

- Outros achados GuardDuty para instância/IP.
- Inventário oficial de IPs do escritório e VPN.
- Logs do provedor de VPN.
- EDR/antimalware e monitoramento de integridade.
- Histórico de mudanças e janelas de manutenção.

## 7. Conclusão

Para cada hipótese, registre fonte, período coberto, evidência favorável/contrária e lacunas. Não conclua invasão apenas por tentativas. Não conclua ausência de comprometimento se os registros forem incompletos.
