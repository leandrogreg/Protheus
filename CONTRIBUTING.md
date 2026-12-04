# Padrões de contribuição

## Fluxo obrigatório

1. Atualizar `origin/main` com `git fetch origin`.
2. Criar uma branch de trabalho a partir de `origin/main`.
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

Use `tipo/descricao` ou `tipo/CH-0000-descricao`. Os tipos aceitos são `feature`, `fix`, `hotfix`, `refactor`, `docs` e `chore`.

O chamado é opcional. Quando informado, use `CH-` seguido de quatro dígitos. Escreva a descrição em minúsculas, com hífens entre palavras. Exemplos válidos incluem `feature/teste` e `fix/CH-0123-corrige-saldo`.

Com os hooks ativos, o Git verifica nomes em atualizações de branches locais, inclusive ao criar uma branch. O hook de push também verifica os nomes de origem e destino quando o push aponta para uma branch. A `main` fica dispensada do padrão de nome. Se o Git aceitar um nome fora do padrão ao renomear uma branch com `git branch -m`, o hook recusa o nome no próximo push.

Ao criar uma branch de trabalho, o hook exige o mesmo commit da `origin/main` e consulta o remoto para conferir se a referência local está atualizada. Se a verificação falhar, atualize `origin/main` e repita a criação. O hook faz essa consulta na criação e permite commits em branches existentes mesmo quando o remoto estiver indisponível.

```bash
git fetch origin
git switch --no-track -c feature/teste origin/main
git push -u origin feature/teste
```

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
