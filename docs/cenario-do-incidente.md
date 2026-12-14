# Cenário do incidente

## Resumo

O GuardDuty gerou o achado `UnauthorizedAccess:EC2/SSHBruteForce`, severidade 8.0 (alta), para uma EC2 em sub-rede pública que hospeda uma API de homologação de e-commerce. Foram observadas tentativas repetidas de SSH na porta TCP/22, originadas de um IP externo, por aproximadamente 90 minutos.

## Contexto conhecido

| Item | Informação |
|---|---|
| Uso | QA/homologação |
| Acesso SSH legítimo | Escritório e VPN |
| Security Group | Regra legada permite SSH de qualquer origem |
| Autenticação | Par de chaves; senha não é esperada |
| Telemetria | CloudTrail e VPC Flow Logs habilitados |
| Acesso confirmado | Não confirmado no início |

## Premissas

O exercício começa no Cenário A: não há acesso confirmado. Tentativa de conexão não equivale a autenticação bem-sucedida. IP, região, Instance ID, horários exatos e CIDRs autorizados devem ser extraídos das evidências reais, nunca inventados.

## Hipóteses a validar

1. Varredura automatizada da internet contra SSH exposto.
2. Tentativa automatizada de força bruta.
3. Tentativa direcionada contra o endereço público.
4. Atividade legítima não reconhecida, originada de IP não cadastrado.

Essas hipóteses não são conclusões. Registre evidências favoráveis, contrárias e limitações.

## Perguntas centrais

- Houve autenticação SSH aceita durante ou após a janela?
- O IP pertence ao escritório, VPN ou fornecedor autorizado?
- Há outros achados relacionados à instância ou ao IP?
- O Security Group sofreu alterações recentes?
- Existem sinais de execução de comandos, persistência ou atividade posterior?
- Os registros cobrem integralmente o período?

Se houver lacunas de telemetria, classifique como inconclusivo em vez de afirmar ausência de comprometimento.
