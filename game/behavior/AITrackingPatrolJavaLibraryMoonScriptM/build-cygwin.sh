#!/usr/bin/env bash

# Checks the MoonScript files the MoonScript converter generated (the Lua converter's output translated to MoonScript by
# LuaToMoonScriptTranslator: one module per class, loaded with require like Lua).
# 1. lint: moonc -l with only the global_access stage on every .moon of this project: a name that is no local and no
#    standard Lua global (lint_config.moon adds Lua 5.3's utf8, which the Lua 5.1 based lint does not know) fails the
#    module, and so does a syntax error;
# 2. compile: moonc compiles the project, the dependencies (the unpacked META-INF/moonscript of the dependency jars) and
#    the hand written runtime (J2SEForMoonScriptLibraryMoonScriptM) to Lua: a compile error of the project fails it;
# 3. load: planned_language_build/moonscript/jcheck.moon (compiled with moonc) runs on Cygwin's Lua 5.3 (the Lua the
#    converted code is written for; moonc's moon.exe is Lua 5.1): first Lua's own load() of every compiled module (Lua's
#    limits, 200 locals / 255 upvalues / nesting, are compile errors), then it requires every module of the project, which
#    runs its top level: the class tables, the base class requires and the static initializers. A module that is not
#    found fails the module; a static initializer that leaves an exception is reported ("MoonScript static initializer
#    <module> left exception <class>: ... (reset)") and reset, not a failure (Fennel Tier 3 precedent); the check ends
#    with "MoonScript static initializers run: N (K left an exception)" and the module fails without that line.
# Then every require('a.b.C') of the project must be a module of the project, its dependencies or the runtime (the Lua
# check), so a missing Maven dependency fails the build.
# The sources are copied to the output folder (META-INF/moonscript of the jar), keeping the package folders.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# compiler: moonc.exe; flags: unused (kept for the planned language pom layout)

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
export LC_ALL=C

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
artifact="${8:-}"
fail_on_error="${9:-true}"
checker="$(cygpath -u "G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/moonscript/jcheck.moon")"
lua="/usr/bin/lua5.3"

if [ ! -d "$source_dir" ]; then
    echo "No MoonScript sources: $source_dir"
    exit 0
fi
if [ ! -f "$runtime_dir/allbinary_java.moon" ]; then
    echo "MoonScript runtime not found: $runtime_dir/allbinary_java.moon" >&2
    exit 1
fi
if [ ! -x "$compiler" ]; then
    echo "MoonScript compiler not found: $compiler" >&2
    exit 1
fi
if [ ! -x "$lua" ]; then
    echo "Lua 5.3 not found: $lua" >&2
    exit 1
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir" "$object_dir"

mapfile -t sources < <(cd "$source_dir" && find . -type f -name '*.moon' | sed 's#^\./##' | LC_ALL=C sort)
if [ "${#sources[@]}" -eq 0 ]; then
    echo "No MoonScript sources: $source_dir"
    exit 0
fi
printf '%s\n' "${sources[@]}" > "$object_dir/modules.txt"

# The check runs in a short temporary tree (project, dependency and runtime sources and their compiled Lua): Windows
# paths over 260 characters fail, and target/moonscript-dependencies/META-INF/moonscript + a package path can be longer.
temp_root="$(cygpath -u "${TMPDIR:-/tmp}")"
check_root="$(mktemp -d "$temp_root/moon.XXXXXX")"
trap 'rm -rf "$check_root"' EXIT
mkdir -p "$check_root/s" "$check_root/d" "$check_root/r" "$check_root/ls" "$check_root/ld" "$check_root/lr"
cp -R "$source_dir/." "$check_root/s/"
if [ -d "$dependency_dir" ]; then
    cp -R "$dependency_dir/." "$check_root/d/"
fi
cp -R "$runtime_dir/." "$check_root/r/"
# The lint finds lint_config.moon in a parent folder of the linted file
cat > "$check_root/lint_config.moon" <<'LINT'
{
  whitelist_globals: {
    ["."]: { "utf8" }
  }
}
LINT

status=0
echo "MoonScript check of $artifact: ${#sources[@]} modules"

lint_output="$(cd "$check_root" && "$compiler" -l --lint-stage global_access s < /dev/null 2>&1)"
lint_status=$?
lint_errors="$(printf '%s\n' "$lint_output" | grep -c -E 'accessing global|failed to parse')"
echo "MoonScript lint (global access): exit $lint_status, $lint_errors errors"
if [ "$lint_status" -ne 0 ]; then
    printf '%s\n' "$lint_output" | grep -E 'accessing global|failed to parse|^\./|^s/|line [0-9]+' | head -60 >&2
    echo "MoonScript lint failed" >&2
    status=1
fi

compile_output="$(cd "$check_root/s" && "$compiler" -t ../ls . < /dev/null 2>&1)"
compile_status=$?
if [ "$compile_status" -ne 0 ]; then
    printf '%s\n' "$compile_output" | grep -v -E '^Built ' | head -40 >&2
    echo "MoonScript compile failed (exit $compile_status)" >&2
    status=1
fi
compiled="$(cd "$check_root/ls" && find . -type f -name '*.lua' | wc -l)"
echo "MoonScript modules compiled: $compiled of ${#sources[@]}"
(cd "$check_root/d" && "$compiler" -t ../ld . < /dev/null > /dev/null 2>&1)
(cd "$check_root/r" && "$compiler" -t ../lr . < /dev/null > /dev/null 2>&1)

if [ "$status" -eq 0 ]; then
    (cd "$check_root" && "$compiler" -o jcheck.lua "$(cygpath -m "$checker")" < /dev/null > /dev/null 2>&1) || { echo "MoonScript check script did not compile: $checker" >&2; exit 1; }
    # The whole checker output goes to the Maven log (every static initializer reset line) and to check.out for the count line
    (cd "$check_root" && "$lua" jcheck.lua "$object_dir/modules.txt" "$check_root/ls;$check_root/ld;$check_root/lr" "$fail_on_error" < /dev/null) | tee "$object_dir/check.out"
    load_status=${PIPESTATUS[0]}
    if [ "$load_status" -ne 0 ]; then
        echo "MoonScript load check failed (exit $load_status)" >&2
        status=1
    fi
    # A crash or an early exit of the checker leaves no count line: that fails the module
    if ! grep -q '^MoonScript static initializers run: [0-9]* ([0-9]* left an exception)' "$object_dir/check.out"; then
        echo "MoonScript check failed: no \"MoonScript static initializers run\" count line" >&2
        status=1
    fi
fi

for source in "${sources[@]}"; do
    mkdir -p "$output_dir/$(dirname "$source")"
    cp "$source_dir/$source" "$output_dir/$source"
done

# Every literal require('a.b.C') of the project must be found (Lua's dependency check)
declare -A module_found=()
missing=()
checked=0
require_pattern="require\\('([^']+)'\\)"
while IFS= read -r line; do
    source="${line%%:*}"
    # MoonScript comments start with -- so a commented out require is not a dependency
    code="${line#*:}"
    code="${code%%--*}"
    while [[ $code =~ $require_pattern ]]; do
        module="${BASH_REMATCH[1]}"
        code="${code#*"${BASH_REMATCH[0]}"}"
        if [ -z "${module_found[$module]+set}" ]; then
            module_path="${module//.//}.moon"
            if [ -f "$source_dir/$module_path" ] || [ -f "$dependency_dir/$module_path" ] || [ -f "$runtime_dir/$module_path" ]; then
                module_found[$module]=1
            else
                module_found[$module]=0
            fi
            checked=$((checked + 1))
        fi
        if [ "${module_found[$module]}" = "0" ]; then
            missing+=("${source#"$source_dir"/} requires $module")
        fi
    done
done < <(cd "$source_dir" && find . -type f -name '*.moon' -print0 | LC_ALL=C sort -z | xargs -0 -r grep -HE "require\\('[^']+'\\)")
echo "MoonScript required modules checked: $checked"
if [ "${#missing[@]}" -gt 0 ]; then
    echo "MoonScript missing dependencies: ${#missing[@]}" >&2
    printf '  %s\n' "${missing[@]}" >&2
    status=1
fi

if [ "$status" -ne 0 ] && [ "$fail_on_error" != "true" ]; then
    echo "MoonScript errors ignored (fail_on_error=$fail_on_error)"
    status=0
fi
exit $status
