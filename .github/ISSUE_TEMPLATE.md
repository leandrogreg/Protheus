# ?? Título

[MODULO] Resumo da Solicitação

Exemplos:

[ESTOQUE] Correção do cálculo do custo médio
[PCP] Inclusão de validação na abertura da OP
[FATURAMENTO] Ajuste na geração da NF
[FRAMEWORK] Atualização de biblioteca

---

# ?? Descrição

Descreva o problema ou necessidade.

Exemplo:

Ao executar o cálculo do custo médio na rotina MATA330, o processamento está demorando aproximadamente 3 horas para finalizar na filial 0103.

---

# ?? Objetivo

Descreva o resultado esperado.

Exemplo:

Reduzir o tempo de processamento do cálculo do custo médio para menos de 1 hora.

---

# ?? Solicitante

Nome:

Departamento:

---

# ?? Módulo

- [ ] Compras
- [ ] Estoque
- [ ] PCP
- [ ] Produção
- [ ] Faturamento
- [ ] Financeiro
- [ ] Fiscal
- [ ] Contábil
- [ ] RH
- [ ] Framework
- [ ] Infraestrutura
- [ ] Outro

---

# ?? Tipo da Demanda

- [ ] Bug
- [ ] Melhoria
- [ ] Nova Funcionalidade
- [ ] Performance
- [ ] Refatoração
- [ ] Atualização Técnica
- [ ] Correção Emergencial (Hotfix)

---

# ?? Prioridade

- [ ] Baixa
- [ ] Média
- [ ] Alta
- [ ] Crítica

---

# ?? Ambiente

- [ ] Desenvolvimento
- [ ] Homologação
- [ ] Produção

---

# ?? Filial

Exemplo:

0102

0103

0105

---

# ?? Rotina / Programa

Exemplo:

MATA330

SIGACOM

SIGAEST

---

# ?? Fontes Envolvidos (se conhecidos)

Exemplo:

MATA330.PRX

PLPE040015.PRW

PLFU040010.PRW

---

# ??? Tabelas Envolvidas

Exemplo:

SB2

SD3

SC2

TRB01

---

# ? Problema Atual

Descreva exatamente o comportamento atual.

---

# ? Resultado Esperado

Descreva como deverá funcionar após a implementação.

---

# ?? Regras de Negócio

Liste todas as regras.

Exemplo:

- Considerar somente produtos ativos.
- Validar saldo por lote.
- Não permitir saldo negativo.
- Respeitar parametrização da SX6.

---

# ?? Evidências

Anexar:

- Prints
- Vídeos
- Logs
- SQL
- Arquivos
- Documentação

---

# ?? Impacto

Esta alteração impacta:

- [ ] Banco de Dados
- [ ] Performance
- [ ] Integrações
- [ ] APIs
- [ ] Jobs
- [ ] Schedule
- [ ] Relatórios
- [ ] Menus
- [ ] Dicionário de Dados
- [ ] Parâmetros SX6
- [ ] Nenhum

---

# ?? Observações

Informações adicionais relevantes.

---

# ? Critérios de Aceite

A demanda será considerada concluída quando:

- [ ] Funcionar conforme especificado
- [ ] Sem erros
- [ ] Homologada pelo usuário
- [ ] Evidências anexadas
- [ ] Pull Request aprovado