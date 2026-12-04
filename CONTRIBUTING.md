# Padrões de contribuição

## Fluxo obrigatório

1. Entrar na `main` e atualizá-la com `git pull --ff-only origin main`.
2. Criar a branch de trabalho a partir da `main` atualizada.
3. Desenvolver e testar em homologação.
4. Realizar commits padronizados.
5. Enviar a branch para o GitHub.
6. Abrir um Pull Request.
7. Anexar evidências.
8. Solicitar revisão técnica.
9. Obter aceite do usuário.
10. Realizar Squash and merge.
11. Excluir a branch após o merge.

## Padrão de branches

Use `tipo/descricao`. Os tipos aceitos são `feature`, `fix`, `hotfix`, `refactor`, `docs` e `chore`. Escreva a descrição em minúsculas e separe as palavras com hífens, como em `feature/teste` ou `fix/corrige-saldo`.

O hook bloqueia a criação de uma branch de trabalho se a branch atual for diferente da `main`, se a `main` local estiver fora de sincronia com o remoto ou se o commit inicial não corresponder à ponta da `main`. Ao bloquear, ele informa os comandos para corrigir. A consulta ao remoto só é feita para criar branches.

```bash
git switch main
git pull --ff-only origin main
git switch -c feature/teste
git push -u origin feature/teste
```

O hook de push verifica os nomes de origem e destino. Em branches já existentes com o formato antigo, ainda é possível fazer commits e atualizar a branch remota que já existe. Novas branches usam `tipo/descricao`.

Abra o pull request com destino à `main`. A proteção exige uma aprovação de outra pessoa com acesso de escrita e a resolução das conversas de revisão. Um novo commit que altera o que foi revisado invalida a aprovação anterior.

## Padrão de commits

Cada mensagem de commit começa com um dos prefixos abaixo, seguido de um espaço e uma descrição da mudança.

- `feat:` para funcionalidade
- `fix:` para correção
- `refactor:` para refatoração
- `docs:` para documentação
- `test:` para testes
- `chore:` para ajustes gerais

```text
fix: corrige liberacao parcial de pedido
```

Use o mesmo padrão no título do pull request. O GitHub usa esse título por padrão na mensagem do squash merge. A checagem **Prefixos de commit** valida o título e os commits dos PRs para a `main`.

### Ativar a validação no clone

Execute na raiz do clone para ativar os hooks de nomes de branches e de mensagens de commit. Se houver trabalho em andamento, salve as alterações antes de trocar de branch.

```bash
git switch main
git pull --ff-only origin main
git config --local core.hooksPath .githooks
git config --local --get core.hooksPath
```

A última linha deve exibir `.githooks`. Faça a configuração uma vez por clone e crie as próximas branches de trabalho a partir da `main` atualizada. Para uma branch em andamento, incorpore a `main` para trazer o hook a essa branch.

O hook `commit-msg` recusa o commit no clone se a primeira linha não seguir o padrão. No GitHub, a checagem obrigatória valida todos os commits e o título ao abrir ou atualizar um PR para a `main`. Falhas bloqueiam o merge.
