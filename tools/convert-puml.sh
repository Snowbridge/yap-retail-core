#!/usr/bin/env bash
# Конвертация .puml в .png через plantuml.jar в корне репозитория.
# Jar: PlantUML 1.2026.10 (GPL), файл plantuml-1.2026.10.jar с GitHub.
# SHA256: e9bc9e6b2eb715e8c0c929f3dcb5fc1923be13f37599b09c293c66d354e88686
#
# Без аргументов обрабатывает все .puml в репозитории.
# PNG появляется рядом с исходным файлом.
# Пример: ./convert-puml.sh Task3/to-be-context.puml

set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
jar="$root/plantuml.jar"
GRAPHVIZ_DOT=/c/Program\ Files/Graphviz/bin/dot.exe

if ! command -v java >/dev/null 2>&1; then
  echo "Java не найдена в PATH." >&2
  exit 1
fi

if [[ ! -f "$jar" ]]; then
  echo "Нет $jar" >&2
  exit 1
fi

if [[ $# -eq 0 ]]; then
  files=()
  while IFS= read -r -d '' file; do
    files+=("$file")
  done < <(find "$root" -name '*.puml' -print0)
  if [[ ${#files[@]} -eq 0 ]]; then
    echo "Файлов .puml не найдено." >&2
    exit 1
  fi
  set -- "${files[@]}"
fi

java -jar "$jar" -charset UTF-8 -tpng "$@"
