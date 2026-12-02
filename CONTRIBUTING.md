# Padrões de contribuição

## Fluxo obrigatório

1. Atualizar a branch main.
2. Criar uma branch a partir da main.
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

- feature/CH-0000-descricao
- fix/CH-0000-descricao
- hotfix/CH-0000-descricao
- refactor/CH-0000-descricao
- docs/CH-0000-descricao
- chore/CH-0000-descricao

Use quatro dígitos no chamado e escreva a descrição em minúsculas, com hífens entre palavras.

```bash
git switch main
git pull --ff-only origin main
git switch -c fix/CH-0123-corrige-saldo
git push -u origin fix/CH-0123-corrige-saldo
```

Abra o pull request com destino à `main`. A proteção exige uma aprovação de outra pessoa com acesso de escrita e a resolução das conversas de revisão. Um novo commit que altera o que foi revisado invalida a aprovação anterior.

## Padrão de commits

- feat: nova funcionalidade
- fix: correção de erro
- docs: alteração em documentação
- refactor: refatoração sem alterar comportamento
- test: criação ou alteração de testes
- chore: configuração ou manutenção
