#!/usr/bin/env bash
# gen_syscall_macros.sh - generate NASM macros (SC_<name>) for every Linux x86-64 syscall
#
# Usage:
#   ./gen_syscall_macros.sh                      # fetch from syscall.sh, write to stdout
#   ./gen_syscall_macros.sh -o syscalls.inc      # write to a file
#   ./gen_syscall_macros.sh -f syscalls.json     # use a local JSON file instead of fetching
#   ./gen_syscall_macros.sh -x                   # also include x32-ABI entries (off by default)
#
# Requires: jq, and curl or wget (only when fetching)

set -euo pipefail

URL="https://syscall.sh/x64/syscalls.json"
INPUT=""
OUTPUT="/dev/stdout"
INCLUDE_X32=false

usage() { sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit "${1:-0}"; }

while getopts ":f:o:u:xh" opt; do
    case $opt in
        f) INPUT=$OPTARG ;;
        o) OUTPUT=$OPTARG ;;
        u) URL=$OPTARG ;;
        x) INCLUDE_X32=true ;;
        h) usage 0 ;;
        *) usage 1 >&2 ;;
    esac
done

command -v jq >/dev/null || { echo "error: jq is required" >&2; exit 1; }

# --- get the JSON ---------------------------------------------------------
if [[ -z $INPUT ]]; then
    INPUT=$(mktemp)
    trap 'rm -f "$INPUT"' EXIT
    if command -v curl >/dev/null; then
        curl -fsSL "$URL" -o "$INPUT"
    elif command -v wget >/dev/null; then
        wget -qO "$INPUT" "$URL"
    else
        echo "error: need curl or wget to download $URL (or pass -f FILE)" >&2
        exit 1
    fi
fi

# --- generate -------------------------------------------------------------
# x86-64 Linux syscall convention: nr in rax, args in rdi, rsi, rdx, r10, r8, r9
{
    printf '; Linux x86-64 syscall macros\n'
    printf '; generated %s from %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$URL"
    printf '; kernel: %s\n\n' "$(jq -r '.latest // "unknown"' "$INPUT")"
    printf '%%ifndef SYSCALL_MACROS_INC\n%%define SYSCALL_MACROS_INC\n\n'

    # unique_by(.name): NASM macro names must be unique
    jq -r --argjson x32 "$INCLUDE_X32" '
        def regs: ["rdi","rsi","rdx","r10","r8","r9"];
        def hex: [recurse(if . >= 16 then (. / 16 | floor) else empty end) % 16]
                 | reverse | map("0123456789ABCDEF"[.:.+1]) | join("")
                 | if length < 2 then "0" + . else . end;

        [ .syscalls[]
          | select($x32 or ((.abi // "") | ascii_downcase) != "x32")
        ]
        | unique_by(.name)
        | sort_by(.nr)
        | .[]
        | . as $s
        | ([range(6) as $i | $s["arg\($i)"]] | map(select(. != null))) as $declared
        | ($s.nargs // ($declared | length)) as $n
        | (
            "; \($s.nr): \($s.name)(\($declared[:$n] | join(", ")))"
              + (if $s.removed_in then "  [removed in \($s.removed_in)]" else "" end),
            "%macro SC_\($s.name) \($n)",
            "\tmov rax, 0x\($s.nr | hex)",
            ( range($n) as $i | "\tmov \(regs[$i]), %\($i + 1)" ),
            "\tsyscall",
            "%endmacro",
            ""
          )
    ' "$INPUT"

    printf '%%endif ; SYSCALL_MACROS_INC\n'
} > "$OUTPUT"

[[ $OUTPUT != /dev/stdout ]] && echo "wrote $(grep -c '^%macro' "$OUTPUT") macros to $OUTPUT" >&2
exit 0
