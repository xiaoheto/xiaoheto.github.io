#!/usr/bin/env bash
set -euo pipefail

tmp_dir="$(mktemp -d)"
cleanup() {
  rm -rf "${tmp_dir}"
}
trap cleanup EXIT

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

site_no_compat="${tmp_dir}/site-no-compat"
site_with_compat="${tmp_dir}/site-with-compat"
override_file="${tmp_dir}/compat-override.yml"

bundle exec jekyll build -d "${site_no_compat}" >/dev/null

# The homepage has its own HTML and CSS. The projects page uses al-folio's
# shared head and scripts, where the compatibility switch takes effect.
home="${site_no_compat}/index.html"
projects="${site_no_compat}/projects/index.html"
grep -qF '/assets/home/home.css' "${home}" || fail "homepage stylesheet missing from ${home}"
grep -qF '/assets/css/tailwind.css' "${projects}" || fail "Tailwind stylesheet missing from ${projects}"
for page in "${home}" "${projects}"; do
  if grep -qE '/assets/(css/bootstrap-compat\.css|js/bootstrap-compat\.js)' "${page}"; then
    fail "unexpected Bootstrap compatibility assets in ${page}"
  fi
  if grep -qiE '<script[^>]+src=["'"'"'][^"'"'"']*jquery[^"'"'"']*["'"'"']' "${page}"; then
    fail "unexpected jQuery runtime script in ${page}"
  fi
done

cat >"${override_file}" <<'YAML'
al_folio:
  compat:
    bootstrap:
      enabled: true
YAML

bundle exec jekyll build --config "_config.yml,${override_file}" -d "${site_with_compat}" >/dev/null

projects_with_compat="${site_with_compat}/projects/index.html"
for asset in /assets/css/bootstrap-compat.css /assets/js/bootstrap-compat.js; do
  grep -qF "${asset}" "${projects_with_compat}" || fail "${asset} missing from ${projects_with_compat}"
  [ -f "${site_with_compat}${asset}" ] || fail "${asset} referenced but not published"
done

echo "bootstrap compatibility integration checks passed"
