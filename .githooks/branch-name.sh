validate_branch_ref() {
    case "$1" in
        refs/heads/main) return 0 ;;
        refs/heads/*) branch_name=${1#refs/heads/} ;;
        *) return 0 ;;
    esac


    if printf '%s\n' "$branch_name" | LC_ALL=C grep -Eq '^(feature|fix|hotfix)/[a-z0-9]+(-[a-z0-9]+)*$'; then
        return 0
    fi

    printf 'Nome de branch recusado: %s\n' "$branch_name" >&2
    printf '%s\n' \
        'Use tipo/descricao com palavras minúsculas separadas por hífens.' \
        'Tipos aceitos: feature, fix, hotfix' \
        'feature/ para funcionalidade;' \
        'fix/ para correção;' \
        'hotfix/ para emergência em produção;' \
        'Exemplo: fix/corrige-saldo' >&2
    return 1
}
