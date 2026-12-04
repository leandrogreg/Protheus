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

## Ativar os hooks pelo CMD

A configuração é feita uma vez por clone. Antes de trocar de branch, salve as alterações em andamento. O Git precisa estar disponível no CMD.

1. Abra o Prompt de Comando e entre na raiz do clone do Protheus. Ajuste o caminho abaixo.

   ```cmd
   cd /d "C:\caminho\do\Protheus"
   ```

2. Se o arquivo `AtivarHooks.bat` ainda não estiver na pasta, atualize o clone para obtê-lo.

   ```cmd
   git switch main
   git pull --ff-only origin main
   ```

3. Na raiz do clone, execute o script.

   ```cmd
   AtivarHooks.bat
   ```

4. Confirme que a última linha exibida foi `.githooks`. O script entra na `main`, atualiza a branch com `--ff-only`, configura os hooks neste clone e exibe o caminho configurado. Se um comando do Git falhar, corrija o erro exibido e execute o script novamente.

Crie as próximas branches de trabalho a partir da `main` atualizada. Para uma branch em andamento, incorpore a `main` para trazer os arquivos dos hooks.

O hook `commit-msg` recusa o commit no clone se a primeira linha não seguir o padrão. No GitHub, a checagem obrigatória valida todos os commits e o título ao abrir ou atualizar um PR para a `main`. Falhas bloqueiam o merge.
