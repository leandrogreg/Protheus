validate_branch_ref() {
    case "$1" in
        refs/heads/main) return 0 ;;
        refs/heads/*) branch_name=${1#refs/heads/} ;;
        *) return 0 ;;
    esac

    # O formato antigo só é aceito para continuar o trabalho em branches existentes.
    legacy_ticket=
    if [ "${2:-}" = existing ]; then
        legacy_ticket='(CH-[0-9]{4}-)?'
    fi

    if printf '%s\n' "$branch_name" | LC_ALL=C grep -Eq "^(feature|fix|hotfix|refactor|docs|chore)/${legacy_ticket}[a-z0-9]+(-[a-z0-9]+)*$"; then
        return 0
    fi

    printf 'Nome de branch recusado: %s\n' "$branch_name" >&2
    printf '%s\n' \
        'Use tipo/descricao com palavras minúsculas separadas por hífens. A descrição não inclui o prefixo do chamado.' \
        'Tipos aceitos: feature, fix, hotfix, refactor, docs e chore.' \
        'Exemplos: feature/teste ou fix/corrige-saldo' >&2
    return 1
}
