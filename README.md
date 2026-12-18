# AWS GuardDuty Brute Force Lab

Laboratório defensivo para investigar e responder ao achado `UnauthorizedAccess:EC2/SSHBruteForce` em uma instância EC2.

## Cenário

Uma EC2 em sub-rede pública hospeda uma API de homologação de e-commerce. O GuardDuty identificou tentativas repetidas de SSH (TCP/22), vindas de um IP externo, durante aproximadamente 90 minutos. Severidade informada: 8.0 (alta).

SSH deveria ser acessível apenas pelo escritório e VPN, mas uma regra legada do Security Group permite qualquer origem. A instância usa par de chaves. CloudTrail e VPC Flow Logs estão habilitados. **Não há acesso confirmado no início da investigação.**

## Portfólio profissional

Consulte a [declaração profissional](docs/declaracao-profissional.md), que apresenta a trajetória em segurança patrimonial, formação complementar em cibersegurança e projetos educacionais.

## Objetivos

- Correlacionar GuardDuty, logs Linux, VPC Flow Logs e CloudTrail.
- Diferenciar tentativa de conexão de autenticação bem-sucedida.
- Conter a exposição sem destruir evidências.
- Produzir relatório técnico com conclusão e limitações.

## Estrutura

- `docs/cenario-do-incidente.md` — cenário e hipóteses.
- `docs/plano-de-investigacao.md` — fontes e etapas.
- `docs/resposta-a-incidentes.md` — contenção e prevenção.
- `queries/cloudwatch-logs-insights.md` — consultas.
- `scripts/coletar-evidencias.sh` — coleta local somente leitura.
- `reports/modelo-relatorio-final.md` — modelo de relatório.

## Fluxo

1. Preservar os detalhes do finding.
2. Identificar recurso, IP e janela temporal.
3. Verificar autenticações no Linux.
4. Correlacionar VPC Flow Logs.
5. Revisar CloudTrail para alterações na infraestrutura.
6. Restringir SSH aos CIDRs oficiais do escritório/VPN.
7. Registrar evidências, lacunas e conclusão.

## Cuidados

Use somente ambientes autorizados. Não publique credenciais, chaves privadas, IPs internos sensíveis ou dados de clientes. CloudTrail registra chamadas de API AWS, não logins SSH ou comandos dentro do Linux. Um Flow Log ACCEPT não comprova autenticação. A ausência de eventos nos logs disponíveis não prova, isoladamente, ausência de comprometimento.

Os dados reais de conta, região, Instance ID, IP, horários e CIDRs devem ser obtidos das fontes originais; não invente valores para preencher o relatório.

## Licença

MIT.
