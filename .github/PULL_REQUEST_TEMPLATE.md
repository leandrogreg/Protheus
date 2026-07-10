# Pull Request

## ?? Resumo

Descreva de forma objetiva o que foi desenvolvido.

Exemplo:
Correção da rotina MATA330 para otimizar o cálculo do custo médio e eliminar consultas duplicadas na SD3.

---

## ?? Objetivo

Qual problema esta alteração resolve?

- [ ] Correção de Bug
- [ ] Nova Funcionalidade
- [ ] Melhoria
- [ ] Refatoração
- [ ] Performance
- [ ] Atualização Técnica

Número da Issue/Chamado:

#

---

## ?? Módulo

- [ ] Estoque
- [ ] Compras
- [ ] PCP
- [ ] Faturamento
- [ ] Financeiro
- [ ] Fiscal
- [ ] RH
- [ ] Framework
- [ ] Outro

---

## ?? Fontes Alterados

| Fonte | Tipo | Descrição |
|--------|------|-----------|
| PLPE040015.PRW | PE | Validação da MATA330 |
| MATA330.PRX | Padrão | Consulta utilizada como referência |
| PLFU040021.PRW | Função | Nova função de cálculo |

---

## ??? Objetos Impactados

- [ ] Tabelas
- [ ] Índices
- [ ] Campos
- [ ] Menus
- [ ] Parâmetros
- [ ] Perguntas SX1
- [ ] Gatilhos
- [ ] Schedule
- [ ] APIs
- [ ] WebServices
- [ ] Jobs
- [ ] Relatórios


---

## ?? Impacto Técnico

Explique resumidamente o impacto da alteração.

Exemplo:

Foi removida uma consulta repetitiva na SD3, reduzindo aproximadamente 70% do tempo de processamento.

---

## ?? Testes Realizados

Ambiente

- [ ] Desenvolvimento
- [ ] Homologação

Testes executados

- [ ] Inclusão
- [ ] Alteração
- [ ] Exclusão
- [ ] Cancelamento
- [ ] Reprocessamento
- [ ] Performance
- [ ] Regressão

Resultado

? Sucesso

---

## ?? Evidências

Adicionar:

- Prints
- Vídeos
- Logs
- SQL
- Relatórios

---



---

## ?? Rollback

Como desfazer esta alteração?

Exemplo:

Restaurar os fontes:

PLPE040015.PRW

PLFU040021.PRW

Remover parâmetros criados.

---

## ?? Dependências

Existe alguma dependência?

- [ ] Sim
- [ ] Não

Se sim, descrever.

---

## ?? Deploy

Necessário executar:

- [ ] UPDDISTR
- [ ] APSDU
- [ ] Compatibilizador
- [ ] Rebuild
- [ ] Atualização SX
- [ ] Schedule
- [ ] Serviço Windows
- [ ] AppServer

---

# ? Checklist

## Desenvolvimento

- [ ] Código compilado sem erro
- [ ] Seguiu padrão de nomenclatura
- [ ] Comentários adicionados
- [ ] Sem código comentado
- [ ] Sem variáveis não utilizadas
- [ ] Sem mensagens de teste

---

## Banco de Dados

- [ ] Scripts revisados
- [ ] Índices revisados
- [ ] Performance validada

---

## Git

- [ ] Branch atualizada
- [ ] Sem conflito
- [ ] Commits organizados
- [ ] Issue vinculada

---

## Homologação

- [ ] Usuário homologou
- [ ] Evidências anexadas
- [ ] Rollback definido

---

## Aprovação

### Desenvolvedor

Nome:

---

### Revisor Técnico

Nome:

---

### Tech Lead

Nome:

---

### Data

____/____/____