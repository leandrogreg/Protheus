validate_branch_ref() {
    case "$1" in
        refs/heads/main) return 0 ;;
        refs/heads/*) branch_name=${1#refs/heads/} ;;
        *) return 0 ;;
    esac

    if printf '%s\n' "$branch_name" | LC_ALL=C grep -Eq '^(feature|fix|hotfix|refactor|docs|chore)/(CH-[0-9]{4}-)?[a-z0-9]+(-[a-z0-9]+)*$'; then
        return 0
    fi

    printf 'Nome de branch recusado: %s\n' "$branch_name" >&2
    printf '%s\n' \
        'Use tipo/descricao ou tipo/CH-0000-descricao. Se informar o chamado, use quatro dígitos. Escreva a descrição em minúsculas, com hífens entre palavras.' \
        'Tipos aceitos: feature, fix, hotfix, refactor, docs e chore.' \
        'Exemplos: feature/teste ou fix/CH-0123-corrige-saldo' >&2
    return 1
}
