# Resposta a incidentes

## Contenção prioritária

1. Confirme com os responsáveis os CIDRs públicos oficiais do escritório e da VPN.
2. Revise a regra TCP/22 do Security Group associado à EC2.
3. Substitua a origem ampla somente pelos CIDRs autorizados e necessários.
4. Valide o acesso administrativo por caminho autorizado.
5. Registre responsável, horário, regra alterada e resultado.

Não use IPs presumidos: um CIDR incorreto pode bloquear acesso legítimo. Siga o processo de mudança da organização e, quando possível, mantenha uma sessão administrativa autorizada durante a alteração.

## Preservação

- Preserve o finding GuardDuty e seus detalhes.
- Salve logs com origem, período e fuso.
- Registre alterações no Security Group e recursos relacionados.
- Restrinja acesso às evidências e mantenha rastreabilidade.
- Evite reiniciar, desligar ou reconstruir a instância antes de avaliar o impacto na coleta.

## Se houver autenticação suspeita confirmada

Escale pelo processo formal de resposta a incidentes. Preserve evidências e avalie isolamento de rede controlado, rotação de credenciais/chaves potencialmente expostas, revisão de usuários e tarefas agendadas, busca por persistência e reconstrução a partir de imagem confiável, conforme plano aprovado.

Não exclua a instância nem apague logs como primeira medida.

## Prevenção

- Remova regras SSH públicas desnecessárias.
- Avalie AWS Systems Manager Session Manager ou bastion host controlado.
- Aplique menor privilégio nos Security Groups.
- Mantenha Linux e OpenSSH atualizados.
- Centralize e retenha logs de autenticação.
- Configure alertas e revise regras de entrada periodicamente.

## Checklist de encerramento

- [ ] IP e janela documentados.
- [ ] Logs de autenticação analisados; cobertura registrada.
- [ ] VPC Flow Logs correlacionados.
- [ ] CloudTrail revisado.
- [ ] Outros achados e fontes verificados.
- [ ] SSH restrito a origens aprovadas ou substituído por acesso gerenciado.
- [ ] Atividade suspeita adicional descartada com evidências, ou limitações explicitadas.
- [ ] Relatório final revisado.

A ausência de login suspeito nos registros disponíveis é relevante, mas não prova isoladamente que não houve acesso.
