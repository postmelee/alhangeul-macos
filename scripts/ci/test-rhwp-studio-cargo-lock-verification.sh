#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
VERIFIER="$ROOT/scripts/verify-rhwp-studio-assets.sh"
SYNC="$ROOT/scripts/sync-rhwp-studio.sh"
PRODUCTION_RESOURCE="$ROOT/Sources/HostApp/Resources/rhwp-studio"
TMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/rhwp-studio-cargo-lock-test.XXXXXX")"
COMMAND_STDOUT="$TMP_ROOT/command.stdout"
COMMAND_STDERR="$TMP_ROOT/command.stderr"

cleanup() {
  rm -rf "$TMP_ROOT"
}
trap cleanup EXIT

fail() {
  echo "ERROR: $*" >&2
  exit 1
}

assert_contains() {
  local path="$1"
  local expected="$2"
  local description="$3"
  if ! grep -Fq -- "$expected" "$path"; then
    echo "ERROR: $description" >&2
    echo "Expected to contain: $expected" >&2
    echo "Actual content:" >&2
    sed 's/^/  /' "$path" >&2
    exit 1
  fi
}

assert_files_equal() {
  local expected="$1"
  local actual="$2"
  local description="$3"
  if ! cmp -s "$expected" "$actual"; then
    echo "ERROR: $description" >&2
    diff -u "$expected" "$actual" >&2 || true
    exit 1
  fi
}

expect_failure() {
  local description="$1"
  local expected_stderr="$2"
  shift 2
  if "$@" < /dev/null > "$COMMAND_STDOUT" 2> "$COMMAND_STDERR"; then
    fail "$description unexpectedly succeeded"
  fi
  assert_contains "$COMMAND_STDERR" "$expected_stderr" \
    "$description returned an unexpected error"
}

write_pdf_font_fixtures() {
  local font_dir="$1"
  mkdir -p "$font_dir"
  for pdf_font_name in \
    NotoSansKR-Regular.woff2 \
    NotoSansKR-Bold.woff2 \
    NotoSerifKR-Regular.woff2 \
    NotoSerifKR-Bold.woff2
  do
    printf '\167\117\106\062' > "$font_dir/$pdf_font_name"
  done
}

write_resource() {
  local resource_dir="$1"
  local fingerprint="${2:-}"
  local resolved_commit="${3:-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa}"
  local fingerprint_line=""

  mkdir -p "$resource_dir/assets"
  write_pdf_font_fixtures "$resource_dir/fonts"
  cat > "$resource_dir/index.html" <<'EOF'
<!doctype html>
<link rel="stylesheet" href="./assets/index-fixture.css">
<link rel="stylesheet" href="./alhangeul-wkwebview-overrides.css">
<script type="module" src="./assets/index-fixture.js"></script>
<span class="sb-color-wrap">
  <button id="btn-text-color">Text color</button>
  <input id="text-color-picker" type="color" />
</span>
EOF
  cat > "$resource_dir/alhangeul-wkwebview-overrides.css" <<'EOF'
select.sb-combo,
select.sb-ls-select {
  appearance: none;
}
EOF
  printf '%s\n' 'console.log("fixture");' > "$resource_dir/assets/index-fixture.js"
  printf '%s\n' 'body { color: black; }' > "$resource_dir/assets/index-fixture.css"
  printf '%s\n' 'fixture-wasm' > "$resource_dir/assets/rhwp_bg-fixture.wasm"
  printf '%s\n' 'fixture-service-worker' > "$resource_dir/registerSW.js"
  printf '%s\n' '{}' > "$resource_dir/manifest.webmanifest"

  if [ -n "$fingerprint" ]; then
    fingerprint_line="  \"source_cargo_lock_sha256\": \"$fingerprint\","
  fi

  cat > "$resource_dir/manifest.json" <<EOF
{
  "name": "rhwp-studio",
  "source_release_tag": "v9.9.9",
  "source_resolved_commit": "$resolved_commit",
$fingerprint_line
  "wasm_build_command": "fixture wasm build",
  "recommended_wasm_build_command": "fixture recommended wasm build",
  "actual_wasm_build_command": "fixture wasm build",
  "studio_build_command": "npx tsc && npx vite build --base ./"
}
EOF
}

write_upstream_checkout() {
  local upstream_dir="$1"
  mkdir -p "$upstream_dir/pkg" "$upstream_dir/rhwp-studio/dist/assets"
  write_pdf_font_fixtures "$upstream_dir/rhwp-studio/dist/fonts"
  printf '%s\n' 'fixture Cargo lock contents' > "$upstream_dir/Cargo.lock"
  printf '%s\n' 'fixture-rhwp-js' > "$upstream_dir/pkg/rhwp.js"
  printf '%s\n' 'fixture-rhwp-wasm' > "$upstream_dir/pkg/rhwp_bg.wasm"
  cat > "$upstream_dir/rhwp-studio/dist/index.html" <<'EOF'
<!doctype html>
<link rel="stylesheet" href="./assets/index-sync.css">
<script type="module" crossorigin src="./assets/index-sync.js"></script>
<span class="sb-color-wrap">
  <button id="btn-text-color">Text color</button>
  <input id="text-color-picker" type="color" />
</span>
EOF
  printf '%s\n' 'console.log("sync fixture");' \
    > "$upstream_dir/rhwp-studio/dist/assets/index-sync.js"
  printf '%s\n' 'body { color: blue; }' \
    > "$upstream_dir/rhwp-studio/dist/assets/index-sync.css"
  printf '%s\n' 'sync-fixture-wasm' \
    > "$upstream_dir/rhwp-studio/dist/assets/rhwp_bg-sync.wasm"
  printf '%s\n' 'sync-service-worker' \
    > "$upstream_dir/rhwp-studio/dist/registerSW.js"
  printf '%s\n' '{}' \
    > "$upstream_dir/rhwp-studio/dist/manifest.webmanifest"

  mkdir -p "$upstream_dir/rhwp-studio/src/core" "$upstream_dir/rhwp-studio/src/ui"
  cat > "$upstream_dir/rhwp-studio/src/core/local-fonts.ts" <<'EOF'
export function getLocalFonts(options: GetLocalFontsOptions = {}): string[] {
  return [];
}
EOF
  cat > "$upstream_dir/rhwp-studio/src/core/wasm-bridge.ts" <<'EOF'
import { hasHostFontProvider, getHostFontState } from './local-fonts';
  private canvasMetrics =
    const metafileFontGeneration =
EOF
  cat > "$upstream_dir/rhwp-studio/src/ui/toolbar.ts" <<'EOF'
import { getLocalFonts } from '@/core/local-fonts';
    eventBus.on('local-fonts-changed', () => {
      this.refreshFontDropdown();
    });
EOF

  cat > "$upstream_dir/rhwp-studio/src/ui/options-dialog.ts" <<'EOF'
function createFontPanel() {
    // ── 로컬 글꼴 섹션 ──
}
EOF

  cat > "$upstream_dir/rhwp-studio/src/main.ts" <<'EOF'
import { setHostFontProvider, getHostFontState } from '@/core/local-fonts';
const rhwpStudio = {
  fonts: { setProvider: setHostFontProvider, getState: getHostFontState },
};
EOF

  node --input-type=module - "$ROOT" "$upstream_dir" <<'JS'
import {appendFileSync, mkdirSync} from 'node:fs';
import {dirname, resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
const [root, upstream] = process.argv.slice(2);
const {initialRenderEdits} = await import(pathToFileURL(resolve(root, 'scripts/studio-initial-render-adapter.mjs')));
for (const [path, edits] of Object.entries(initialRenderEdits)) {
  const file = resolve(upstream, 'rhwp-studio', path);
  mkdirSync(dirname(file), {recursive: true});
  appendFileSync(file, edits.map(([before]) => before).join('\n'));
}
JS
  git -C "$upstream_dir" init -q
  git -C "$upstream_dir" config user.name fixture
  git -C "$upstream_dir" config user.email fixture@example.invalid
  git -C "$upstream_dir" add Cargo.lock pkg rhwp-studio/dist rhwp-studio/src
  git -C "$upstream_dir" commit -qm "fixture upstream"
  node --input-type=module - "$ROOT" "$upstream_dir" <<'JS'
import {readFileSync, writeFileSync} from 'node:fs';
import {resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
const [root, upstream] = process.argv.slice(2);
const {adaptSource, sourcePaths, receiptName, buildCommand} = await import(pathToFileURL(resolve(root, 'scripts/studio-font-menu-adapter.mjs')));
const sha = input => createHash('sha256').update(input).digest('hex');
const files = ['scripts/build-rhwp-studio.mjs', 'scripts/studio-font-menu-adapter.mjs', 'scripts/studio-initial-render-adapter.mjs'];
const receipt = {schema: 1, studio_build_command: buildCommand,
  source_resolved_commit: execFileSync('git', ['-C', upstream, 'rev-parse', 'HEAD'], {encoding:'utf8'}).trim(),
  adapter_files: Object.fromEntries(files.map(path => [path, sha(readFileSync(resolve(root, path)))])),
  sources: sourcePaths.map(path => {const original = readFileSync(resolve(upstream, 'rhwp-studio', path), 'utf8');
    return {path, original_sha256:sha(original), adapted_sha256:sha(adaptSource(original, path))};})};
writeFileSync(resolve(upstream, 'rhwp-studio/dist', receiptName), JSON.stringify(receipt,null,2)+'\n');
JS
}

for required_script in "$VERIFIER" "$SYNC"; do
  [ -x "$required_script" ] || fail "missing executable helper: $required_script"
done

production_manifest_before="$TMP_ROOT/production-manifest.before.json"
cp "$PRODUCTION_RESOURCE/manifest.json" "$production_manifest_before"
production_overlay_before="$TMP_ROOT/production-overlay.before.css"
cp "$PRODUCTION_RESOURCE/alhangeul-wkwebview-overrides.css" "$production_overlay_before"

legacy_resource="$TMP_ROOT/legacy-resource"
write_resource "$legacy_resource"
"$VERIFIER" --resource-dir "$legacy_resource" > "$COMMAND_STDOUT"
assert_contains "$COMMAND_STDOUT" "rhwp-studio assets verified" \
  "legacy resource-only verification did not succeed"

# Exercise the HostApp bridge DOM dependency independently from production assets.
color_picker_resource="$TMP_ROOT/color-picker-resource"
write_resource "$color_picker_resource"
color_picker_css="$color_picker_resource/alhangeul-wkwebview-overrides.css"
valid_picker_css="$legacy_resource/alhangeul-wkwebview-overrides.css"
color_picker_checks=1

cp "$valid_picker_css" "$color_picker_css"
sed 's/id="text-color-picker" type="color"/type="color" id="text-color-picker"/' \
  "$legacy_resource/index.html" > "$color_picker_resource/index.html"
"$VERIFIER" --resource-dir "$color_picker_resource" > "$COMMAND_STDOUT"
assert_contains "$COMMAND_STDOUT" "rhwp-studio assets verified" \
  "reordered color input attributes did not succeed"
color_picker_checks=$((color_picker_checks + 1))

while IFS='|' read -r description expected_error transform; do
  sed "$transform" "$legacy_resource/index.html" > "$color_picker_resource/index.html"
  expect_failure "$description" "$expected_error" \
    "$VERIFIER" --resource-dir "$color_picker_resource"
  color_picker_checks=$((color_picker_checks + 1))
done <<'EOF'
missing color button|missing the text color button required by the HostApp bridge|s/id="btn-text-color"/id="retired-text-color"/
missing color input|missing the text color input required by the HostApp bridge|s/id="text-color-picker"/id="retired-color-picker"/
wrong input type with decoy|missing the text color input required by the HostApp bridge|s/type="color" \/>/type="text" \/><input type="color" \/>/
data-id is not id|missing the text color input required by the HostApp bridge|s/id="text-color-picker"/data-id="text-color-picker"/
EOF
[ "$color_picker_checks" -eq 6 ] \
  || fail "expected 6 color picker DOM checks, ran $color_picker_checks"
echo "OK: rhwp-studio color picker DOM fixtures passed ($color_picker_checks cases)"

# Retain independent coverage for the local overlay ownership boundary.
cp "$legacy_resource/index.html" "$color_picker_resource/index.html"
cp "$valid_picker_css" "$color_picker_css"
printf '\n#style-bar { color: red; }\n' >> "$color_picker_css"
expect_failure "upstream toolbar layout selector" \
  "must not own upstream toolbar layout selectors" \
  "$VERIFIER" --resource-dir "$color_picker_resource"

cp "$valid_picker_css" "$color_picker_css"
sed 's/appearance: none;/appearance: none;\
  width: 100%;/' \
  "$valid_picker_css" > "$color_picker_css"
expect_failure "upstream control dimension" \
  "must not own upstream control dimensions" \
  "$VERIFIER" --resource-dir "$color_picker_resource"

missing_font_resource="$TMP_ROOT/missing-font-resource"
write_resource "$missing_font_resource"
rm "$missing_font_resource/fonts/NotoSansKR-Regular.woff2"
expect_failure "resource without required PDF font" \
  "missing PDF font: $missing_font_resource/fonts/NotoSansKR-Regular.woff2" \
  "$VERIFIER" --resource-dir "$missing_font_resource"

invalid_font_resource="$TMP_ROOT/invalid-font-resource"
write_resource "$invalid_font_resource"
printf '%s\n' 'not-woff2' \
  > "$invalid_font_resource/fonts/NotoSerifKR-Bold.woff2"
expect_failure "resource with invalid PDF font signature" \
  "PDF font is not WOFF2: $invalid_font_resource/fonts/NotoSerifKR-Bold.woff2" \
  "$VERIFIER" --resource-dir "$invalid_font_resource"

symlink_font_resource="$TMP_ROOT/symlink-font-resource"
write_resource "$symlink_font_resource"
rm "$symlink_font_resource/fonts/NotoSansKR-Bold.woff2"
ln -s NotoSansKR-Regular.woff2 \
  "$symlink_font_resource/fonts/NotoSansKR-Bold.woff2"
expect_failure "resource with symlinked PDF font" \
  "PDF font must not be a symlink: $symlink_font_resource/fonts/NotoSansKR-Bold.woff2" \
  "$VERIFIER" --resource-dir "$symlink_font_resource"

upstream_dir="$TMP_ROOT/upstream"
write_upstream_checkout "$upstream_dir"
upstream_commit="$(git -C "$upstream_dir" rev-parse HEAD)"
expected_fingerprint="$(shasum -a 256 "$upstream_dir/Cargo.lock" | awk '{print $1}')"

strict_resource="$TMP_ROOT/strict-resource"
write_resource "$strict_resource" "$expected_fingerprint" "$upstream_commit"
"$VERIFIER" \
  --resource-dir "$strict_resource" \
  --upstream-dir "$upstream_dir" \
  > "$COMMAND_STDOUT"
assert_contains "$COMMAND_STDOUT" \
  "upstream checkout HEAD matches $upstream_commit" \
  "strict fingerprint verification did not bind the checkout commit"
assert_contains "$COMMAND_STDOUT" \
  "manifest source_cargo_lock_sha256 matches $upstream_dir/Cargo.lock" \
  "strict fingerprint verification did not report the compared Cargo.lock"

unknown_commit_resource="$TMP_ROOT/unknown-commit-resource"
write_resource "$unknown_commit_resource" "$expected_fingerprint" \
  "cccccccccccccccccccccccccccccccccccccccc"
expect_failure "strict verification with unavailable expected commit" \
  "expected upstream commit is not available in checkout: cccccccccccccccccccccccccccccccccccccccc" \
  "$VERIFIER" --resource-dir "$unknown_commit_resource" --upstream-dir "$upstream_dir"

malformed_resource="$TMP_ROOT/malformed-resource"
write_resource "$malformed_resource" "not-a-sha256"
expect_failure "malformed manifest fingerprint" \
  "manifest source_cargo_lock_sha256 must be a lowercase sha256 hex string" \
  "$VERIFIER" --resource-dir "$malformed_resource"

mismatch_resource="$TMP_ROOT/mismatch-resource"
write_resource "$mismatch_resource" \
  "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb" \
  "$upstream_commit"
expect_failure "upstream fingerprint mismatch" \
  "manifest source_cargo_lock_sha256 does not match upstream root Cargo.lock" \
  "$VERIFIER" --resource-dir "$mismatch_resource" --upstream-dir "$upstream_dir"
assert_contains "$COMMAND_STDERR" "Manifest value:" \
  "fingerprint mismatch omitted the manifest value"
assert_contains "$COMMAND_STDERR" "Actual value:" \
  "fingerprint mismatch omitted the actual value"
assert_contains "$COMMAND_STDERR" "$upstream_dir/Cargo.lock" \
  "fingerprint mismatch omitted the Cargo.lock path"

expect_failure "strict verification without manifest fingerprint" \
  "manifest missing source_cargo_lock_sha256 required for upstream comparison" \
  "$VERIFIER" --resource-dir "$legacy_resource" --upstream-dir "$upstream_dir"

missing_lock_upstream="$TMP_ROOT/missing-lock-upstream"
mkdir -p "$missing_lock_upstream"
expect_failure "strict verification without upstream Cargo.lock" \
  "missing upstream root Cargo.lock: $missing_lock_upstream/Cargo.lock" \
  "$VERIFIER" --resource-dir "$strict_resource" --upstream-dir "$missing_lock_upstream"

expect_failure "strict verification without upstream directory" \
  "missing upstream directory: $TMP_ROOT/missing-upstream" \
  "$VERIFIER" \
    --resource-dir "$strict_resource" \
    --upstream-dir "$TMP_ROOT/missing-upstream"

non_checkout_upstream="$TMP_ROOT/non-checkout-upstream"
mkdir -p "$non_checkout_upstream"
cp "$upstream_dir/Cargo.lock" "$non_checkout_upstream/Cargo.lock"
expect_failure "strict verification without Git checkout" \
  "upstream directory is not a git checkout: $non_checkout_upstream" \
  "$VERIFIER" --resource-dir "$strict_resource" --upstream-dir "$non_checkout_upstream"

expect_failure "upstream option without value" \
  "missing value for --upstream-dir" \
  "$VERIFIER" --upstream-dir

printf '%s\n' 'stale checkout marker' > "$upstream_dir/stale-checkout-marker.txt"
git -C "$upstream_dir" add stale-checkout-marker.txt
git -C "$upstream_dir" commit -qm "advance fixture checkout without changing Cargo.lock"
stale_upstream_head="$(git -C "$upstream_dir" rev-parse HEAD)"
expect_failure "strict verification with stale checkout" \
  "upstream checkout HEAD does not match expected commit" \
  "$VERIFIER" --resource-dir "$strict_resource" --upstream-dir "$upstream_dir"
assert_contains "$COMMAND_STDERR" "Expected commit: $upstream_commit" \
  "stale checkout diagnostic omitted the expected commit"
assert_contains "$COMMAND_STDERR" "Actual HEAD:     $stale_upstream_head" \
  "stale checkout diagnostic omitted the actual HEAD"
assert_contains "$COMMAND_STDERR" "Checkout:        $upstream_dir" \
  "stale checkout diagnostic omitted the checkout path"

sync_target="$TMP_ROOT/sync-target"
write_resource "$sync_target"
upstream_commit="$stale_upstream_head"
node - "$upstream_dir/rhwp-studio/dist/alhangeul-font-menu-adapter.json" "$upstream_commit" <<'JS'
const fs=require('node:fs'), [path, commit]=process.argv.slice(2);
const receipt=JSON.parse(fs.readFileSync(path));receipt.source_resolved_commit=commit;
fs.writeFileSync(path,JSON.stringify(receipt,null,2)+'\n');
JS
cp "$upstream_dir/rhwp-studio/dist/alhangeul-font-menu-adapter.json" "$TMP_ROOT/adapter-receipt.json"
rm "$upstream_dir/rhwp-studio/dist/alhangeul-font-menu-adapter.json"
expect_failure "sync without font menu adapter" "ENOENT" \
  "$SYNC" --check --upstream-dir "$upstream_dir" --target-dir "$sync_target" \
  --tag v9.9.9 --commit "$upstream_commit" --actual-wasm-build-command "fixture wasm build"
cp "$TMP_ROOT/adapter-receipt.json" "$upstream_dir/rhwp-studio/dist/alhangeul-font-menu-adapter.json"
"$SYNC" \
  --check \
  --upstream-dir "$upstream_dir" \
  --target-dir "$sync_target" \
  --tag v9.9.9 \
  --commit "$upstream_commit" \
  --actual-wasm-build-command "fixture wasm build" \
  > "$COMMAND_STDOUT"
assert_contains "$COMMAND_STDOUT" \
  "manifest source_cargo_lock_sha256 matches $upstream_dir/Cargo.lock" \
  "sync self-check did not compare the generated fingerprint"
assert_contains "$COMMAND_STDOUT" "rhwp-studio sync check passed" \
  "sync check did not complete"

printf '%s\n' 'stale bindings' > "$upstream_dir/rhwp-studio/dist/rhwp.js"
"$SYNC" --upstream-dir "$upstream_dir" --target-dir "$sync_target" \
  --tag v9.9.9 --commit "$upstream_commit" --actual-wasm-build-command "fixture wasm build" \
  > "$COMMAND_STDOUT"
assert_files_equal "$upstream_dir/pkg/rhwp.js" "$sync_target/rhwp.js" \
  "sync did not replace stale public bindings with the WASM build output"

# A linked worktree has a .git file, and is a supported source checkout too.
linked_upstream="$TMP_ROOT/linked-upstream"
git -C "$upstream_dir" worktree add -q --detach "$linked_upstream" "$upstream_commit"
cp "$upstream_dir/rhwp-studio/dist/alhangeul-font-menu-adapter.json" "$linked_upstream/rhwp-studio/dist/"
"$SYNC" --check --upstream-dir "$linked_upstream" --target-dir "$sync_target" \
  --tag v9.9.9 --commit "$upstream_commit" --actual-wasm-build-command "fixture wasm build" \
  > "$COMMAND_STDOUT"
assert_contains "$COMMAND_STDOUT" "rhwp-studio sync check passed" \
  "sync check rejected a valid linked worktree"

"$VERIFIER" > "$COMMAND_STDOUT"
assert_files_equal "$production_manifest_before" "$PRODUCTION_RESOURCE/manifest.json" \
  "fixture verification changed the production rhwp-studio manifest"
assert_files_equal "$production_overlay_before" "$PRODUCTION_RESOURCE/alhangeul-wkwebview-overrides.css" \
  "fixture verification changed the production WKWebView override"

echo "OK: rhwp-studio Cargo.lock fingerprint verification fixtures passed"
