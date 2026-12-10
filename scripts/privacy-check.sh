#!/usr/bin/env bash
# Pre-commit privacy check for this public repository.
# Blocks staged changes that contain personal data. Works with macOS bash 3.2.
#
# Private terms (real names, family names, employer names, IDs ...) go in
#   ~/.config/humyna-site/deny-terms.txt
# one term per line. That file lives outside the repo and is never committed.
set -u

deny_file="${HOME}/.config/humyna-site/deny-terms.txt"
allow_email='@(users\.noreply\.github\.com|example\.(com|org|net)|anthropic\.com)$'
fail=0

report() {
  echo "  BLOCK ${1}: ${2}"
  fail=1
}

files=$(git diff --cached --name-only --diff-filter=ACMR)
if [ -z "${files}" ]; then
  exit 0
fi

echo "privacy check: scanning staged files ..."
while IFS= read -r f; do
  [ -n "${f}" ] || continue
  case "${f}" in
    themes/*|scripts/privacy-check.sh) continue ;;
  esac
  case "${f}" in
    *.jpg|*.jpeg|*.JPG|*.JPEG|*.heic|*.HEIC|*.png|*.PNG|*.webp|*.WEBP)
      if [ -f "${f}" ] && command -v mdls >/dev/null 2>&1; then
        lat=$(mdls -raw -name kMDItemLatitude "${f}" 2>/dev/null)
        if [ -n "${lat}" ] && [ "${lat}" != "(null)" ]; then
          report "${f}" "image carries GPS location metadata, strip it first"
        fi
      fi
      continue
      ;;
  esac

  tmp=$(mktemp)
  if ! git show ":${f}" > "${tmp}" 2>/dev/null; then
    rm -f "${tmp}"
    continue
  fi
  if ! grep -Iq . "${tmp}"; then
    rm -f "${tmp}"
    continue
  fi

  emails=$(grep -o -E '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "${tmp}" | grep -v -E "${allow_email}" | sort -u | head -3)
  if [ -n "${emails}" ]; then
    report "${f}" "email address: $(echo ${emails})"
  fi
  if grep -q -E '(^|[^0-9])1[3-9][0-9]{9}([^0-9]|$)' "${tmp}"; then
    report "${f}" "looks like a mainland China mobile number"
  fi
  if grep -q -E '\+65[ -]?[3689][0-9]{3}[ -]?[0-9]{4}' "${tmp}"; then
    report "${f}" "looks like a Singapore phone number"
  fi
  if grep -q -E '(^|[^0-9])[1-9][0-9]{16}[0-9Xx]([^0-9]|$)' "${tmp}"; then
    report "${f}" "looks like a national ID number"
  fi
  if grep -q -E '(^|[^A-Za-z0-9])[STFGM][0-9]{7}[A-Z]([^A-Za-z0-9]|$)' "${tmp}"; then
    report "${f}" "looks like a Singapore NRIC/FIN"
  fi
  if grep -q -i -E '(微信号|wechat id|wxid_)' "${tmp}"; then
    report "${f}" "WeChat ID"
  fi
  if [ -f "${deny_file}" ]; then
    while IFS= read -r term; do
      case "${term}" in
        ''|'#'*) continue ;;
      esac
      if grep -q -i -F -- "${term}" "${tmp}"; then
        report "${f}" "contains a private term listed in deny-terms.txt"
      fi
    done < "${deny_file}"
  fi
  rm -f "${tmp}"
done <<EOF_FILES
${files}
EOF_FILES

if [ "${fail}" -ne 0 ]; then
  echo "privacy check FAILED. Fix the files above, then commit again."
  exit 1
fi
echo "privacy check passed."
exit 0
