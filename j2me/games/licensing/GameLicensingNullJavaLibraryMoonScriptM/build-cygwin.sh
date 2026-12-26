#!/usr/bin/env bash

# Checks the MoonScript files the MoonScript converter generated (the Lua converter's output translated to MoonScript by
# LuaToMoonScriptTranslator: one module per class, loaded with require like Lua).
# 1. lint: moonc -l with only the global_access stage on every .moon of this project: a name that is no local and no
#    standard Lua global (lint_config.moon adds Lua 5.3's utf8, which the Lua 5.1 based lint does not know) fails the
#    module, and so does a syntax error;
# 2. compile: moonc compiles the project, the chosen dependency copies and the hand written runtime
#    (J2SEForMoonScriptLibraryMoonScriptM) to Lua: a compile error of the project or of a chosen dependency fails it;
# 3. load: planned_language_build/moonscript/jcheck.moon (compiled with moonc) runs on Cygwin's Lua 5.3 (the Lua the
#    converted code is written for; moonc's moon.exe is Lua 5.1): Lua's own load() of every compiled module (Lua's
#    limits are compile errors), then it requires every module of the project, which runs its top level: the class
#    tables, the base class requires and the static initializers, then the static initializers the Lua output defers for
#    nested classes. Only Java exceptions are reported and reset ("MoonScript static initializer <module> left exception
#    <class>: ... (reset)"); a Lua error that is no Java exception, a module that is not found, any output on stderr, a
#    nonzero exit or a timeout (MOONSCRIPT_RUN_TIMEOUT, default 600 s) fails the module.
#    MoonScript integration s1 (2026-12-25, port of the Fennel integration s1 template): the last two non-empty output
#    lines must be exactly this run's random key line "MoonScript static initializers key: <key>" and
#    "MoonScript static initializers run: N (K left an exception)" with K = the reset lines of the output and N at least
#    the module count, and every project module must have loaded. Success prints "MoonScript run checked: ...".
# The dependencies: each dependency jar has its files under META-INF/moonscript/modules/<artifactId> (this script writes
# them), and planned_language_build/moonscript/jdeps.moon chooses one copy of each file (Java class path order of the
# Java module, java-classpath-order.txt next to the pom; language-only duplicates: superset rule; no order file fails).
# Then every require('a.b.C') of the project must be a module of the project, its chosen dependencies or the runtime.
# The sources are copied to the output folder (META-INF/moonscript of the jar), keeping the package folders, and again
# under META-INF/moonscript/modules/<artifactId>.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# compiler: moonc.exe; flags: unused (kept for the planned language pom layout). fail_on_error other than true is a
# failure (the checks can not be switched off).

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
plb="$(cygpath -u "${MOONSCRIPT_PLB:-G:/mnt/bc/mydev/work/allbinary_src/JavaAsXmlToLanguageLibraryM/planned_language_build/moonscript}")"
checker="$plb/jcheck.moon"
chooser="$plb/jdeps.moon"
run_timeout="${MOONSCRIPT_RUN_TIMEOUT:-600}"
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
if [ ! -f "$checker" ] || [ ! -f "$chooser" ]; then
    echo "MoonScript check scripts not found in $plb" >&2
    exit 1
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir" "$object_dir"

mapfile -t sources < <(cd "$source_dir" && find . -type f -name '*.moon' | cut -c3- | LC_ALL=C sort)
if [ "${#sources[@]}" -eq 0 ]; then
    echo "No MoonScript sources: $source_dir"
    exit 0
fi
printf '%s\n' "${sources[@]}" > "$object_dir/modules.txt"

failures=()
[ "$fail_on_error" != "true" ] && failures+=("fail_on_error is $fail_on_error (the checks can not be switched off)")

# The check runs in a short temporary tree (project, chosen dependency and runtime sources and their compiled Lua):
# Windows paths over 260 characters fail, and target/moonscript-dependencies/META-INF/moonscript + a path can be longer.
temp_root="$(cygpath -u "${TMPDIR:-/tmp}")"
check_root="$(mktemp -d "$temp_root/moon.XXXXXX")"
trap 'rm -rf "$check_root"' EXIT
mkdir -p "$check_root/s" "$check_root/d" "$check_root/r" "$check_root/m" "$check_root/ls" "$check_root/ld" "$check_root/lr"
cp -R "$source_dir/." "$check_root/s/"
cp -R "$runtime_dir/." "$check_root/r/"
# The lint finds lint_config.moon in a parent folder of the linted file
cat > "$check_root/lint_config.moon" <<'LINT'
{
  whitelist_globals: {
    ["."]: { "utf8" }
  }
}
LINT

# The order file of THIS module: <module folder>/java-classpath-order.txt, module folder = the parent of target
# (object_dir = <module>/target/moonscript-objects; Zsh s14 / Jule s9 finding: never a shared or guessed file)
module_dir="$(dirname "$(dirname "$object_dir")")"
order_file="$module_dir/java-classpath-order.txt"
echo "moonscript java order file: $( [ -f "$order_file" ] && echo own || echo missing ) $order_file"
[ -f "$order_file" ] || failures+=("no java-classpath-order.txt")

(cd "$check_root" && "$compiler" -o jdeps.lua "$(cygpath -m "$chooser")" < /dev/null > /dev/null 2>&1) || failures+=("jdeps.moon did not compile")
(cd "$check_root" && "$compiler" -o jcheck.lua "$(cygpath -m "$checker")" < /dev/null > /dev/null 2>&1) || failures+=("jcheck.moon did not compile")

# Dependency files: only the per-module copies count (a dependency .moon outside modules/ that no module copy has means
# a jar from before this layout: fails)
if [ -d "$dependency_dir/modules" ]; then
    cp -R "$dependency_dir/modules/." "$check_root/m/"
fi
(cd "$check_root/m" && find . -type f -name '*.moon' | cut -c3- | LC_ALL=C sort) > "$check_root/candidates.txt"
: > "$check_root/chosen.txt"
if [ -s "$check_root/candidates.txt" ]; then
    (cd "$check_root" && timeout -k 10 "$run_timeout" "$lua" jdeps.lua candidates.txt "$order_file" m chosen.txt < /dev/null)
    chooser_status=$?
    [ "$chooser_status" -ne 0 ] && failures+=("dependency copy choice (exit $chooser_status)")
else
    echo "MoonScript duplicates: 0 files with more copies (no dependency files); order file $( [ -f "$order_file" ] && echo present || echo missing )"
fi
while IFS= read -r chosen; do
    relative="${chosen#*/}"
    mkdir -p "$check_root/d/$(dirname "$relative")"
    cp "$check_root/m/$chosen" "$check_root/d/$relative"
done < "$check_root/chosen.txt"
if [ -d "$dependency_dir" ]; then
    stray=$(cd "$dependency_dir" && find . -path ./modules -prune -o -type f -name '*.moon' -print | cut -c3- | while IFS= read -r f; do [ -f "$check_root/d/$f" ] || echo "$f"; done | head -5)
    if [ -n "$stray" ]; then
        echo "MoonScript dependency files without a module copy (old jar layout):" $stray
        failures+=("dependency files without a module copy")
    fi
fi

echo "MoonScript check of $artifact: ${#sources[@]} modules"

lint_output="$(cd "$check_root" && timeout -k 10 "$run_timeout" "$compiler" -l --lint-stage global_access s < /dev/null 2>&1)"
lint_status=$?
lint_errors="$(printf '%s\n' "$lint_output" | grep -c -E 'accessing global|failed to parse')"
echo "MoonScript lint (global access): exit $lint_status, $lint_errors errors"
if [ "$lint_status" -ne 0 ] || [ "$lint_errors" -ne 0 ]; then
    printf '%s\n' "$lint_output" | grep -E 'accessing global|failed to parse|^\./|^s/|line [0-9]+' | head -60
    failures+=("lint (exit $lint_status, $lint_errors errors)")
fi

compile_output="$(cd "$check_root/s" && timeout -k 10 "$run_timeout" "$compiler" -t ../ls . < /dev/null 2>&1)"
compile_status=$?
if [ "$compile_status" -ne 0 ]; then
    printf '%s\n' "$compile_output" | grep -v -E '^Built ' | head -40
    failures+=("compile (exit $compile_status)")
fi
compiled="$(cd "$check_root/ls" && find . -type f -name '*.lua' | wc -l)"
echo "MoonScript modules compiled: $compiled of ${#sources[@]}"
[ "$compiled" -ne "${#sources[@]}" ] && failures+=("compiled $compiled of ${#sources[@]} modules")
dep_output="$(cd "$check_root/d" && timeout -k 10 "$run_timeout" "$compiler" -t ../ld . < /dev/null 2>&1)"
dep_status=$?
if [ "$dep_status" -ne 0 ]; then
    printf '%s\n' "$dep_output" | grep -v -E '^Built ' | head -20
    failures+=("chosen dependency compile (exit $dep_status)")
fi
rt_output="$(cd "$check_root/r" && timeout -k 10 "$run_timeout" "$compiler" -t ../lr . < /dev/null 2>&1)"
rt_status=$?
if [ "$rt_status" -ne 0 ]; then
    printf '%s\n' "$rt_output" | grep -v -E '^Built ' | head -20
    failures+=("runtime compile (exit $rt_status)")
fi

key="$(head -c 12 /dev/urandom | od -An -tx1 | tr -d ' \n')"
initializers=0
left=0
# stdout goes to the Maven log (every reset line) and check.out; stderr to check.err (and the log): any stderr fails
(cd "$check_root" && timeout -k 10 "$run_timeout" "$lua" jcheck.lua "$object_dir/modules.txt" "$check_root/ls;$check_root/ld;$check_root/lr" "true" "$key" < /dev/null 2> "$object_dir/check.err") | tr -d '\r' | tee "$object_dir/check.out"
check_status=${PIPESTATUS[0]}
if [ -s "$object_dir/check.err" ]; then
    while IFS= read -r line; do echo "stderr: $line"; done < "$object_dir/check.err"
    failures+=("output on stderr ($(wc -l < "$object_dir/check.err") lines)")
fi
{ [ "$check_status" -eq 124 ] || [ "$check_status" -eq 137 ]; } && failures+=("timeout after $run_timeout s")
[ "$check_status" -ne 0 ] && failures+=("checker exit $check_status")
mapfile -t last_two < <(grep -v '^[[:space:]]*$' "$object_dir/check.out" | tail -2)
resets=$(grep -c '^MoonScript static initializer [^ ]* left exception .* (reset)$' "$object_dir/check.out")
if [ "${#last_two[@]}" -ne 2 ] || [ "${last_two[0]}" != "MoonScript static initializers key: $key" ]; then
    failures+=("key line missing or not the last but one line")
elif ! [[ "${last_two[1]}" =~ ^MoonScript\ static\ initializers\ run:\ ([0-9]+)\ \(([0-9]+)\ left\ an\ exception\)$ ]]; then
    failures+=("count line missing or not the last line")
else
    initializers="${BASH_REMATCH[1]}"
    left="${BASH_REMATCH[2]}"
    [ "$left" -ne "$resets" ] && failures+=("count line says $left left an exception, $resets reset lines")
    [ "$initializers" -lt "${#sources[@]}" ] && failures+=("count line says $initializers initializers for ${#sources[@]} modules")
    loaded_line="$(grep '^MoonScript modules loaded: ' "$object_dir/check.out" | tail -1)"
    [ "$loaded_line" != "MoonScript modules loaded: ${#sources[@]} of ${#sources[@]} errors: 0" ] && failures+=("not every module loaded: $loaded_line")
fi

for source in "${sources[@]}"; do
    mkdir -p "$output_dir/$(dirname "$source")" "$output_dir/modules/$artifact/$(dirname "$source")"
    cp "$source_dir/$source" "$output_dir/$source"
    cp "$source_dir/$source" "$output_dir/modules/$artifact/$source"
done

# Every literal require('a.b.C') of the project must be found (Lua's dependency check, Fennel precedent). The java_lazy
# names are not checked here (MoonScript s1: ~30 java.* classes the shared Lua runtime does not have, reported; a lazy
# class is required at its first use, so a static initializer that uses one fails in the load check)
declare -A module_found=()
missing=()
checked=0
require_pattern="(require)\\('([^']+)'\\)"
while IFS= read -r line; do
    source="${line%%:*}"
    # MoonScript comments start with -- so a commented out require is not a dependency
    code="${line#*:}"
    code="${code%%--*}"
    while [[ $code =~ $require_pattern ]]; do
        module="${BASH_REMATCH[2]}"
        code="${code#*"${BASH_REMATCH[0]}"}"
        if [ -z "${module_found[$module]+set}" ]; then
            module_path="${module//.//}.moon"
            if [ -f "$source_dir/$module_path" ] || [ -f "$check_root/d/$module_path" ] || [ -f "$runtime_dir/$module_path" ]; then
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
    echo "MoonScript missing dependencies: ${#missing[@]}"
    printf '  %s\n' "${missing[@]}"
    failures+=("missing dependencies (${#missing[@]})")
fi

if [ "${#failures[@]}" -gt 0 ]; then
    echo "MoonScript build failures: $(IFS=';'; echo "${failures[*]}")"
    echo "MoonScript build failures: $artifact" >&2
    exit 1
fi
echo "MoonScript run checked: $artifact key line ok, ${initializers} initializers, ${left} left an exception"
exit 0
