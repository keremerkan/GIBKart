#!/bin/zsh
# usage: scripts/userscript.sh [output]
# Builds the userscript (default: build/GIBKart.user.js) from the extension's own files, so both stay the same code.
# password.js and content.css must be in place before the site's scripts run; content.js only watches for the form.
set -euo pipefail

ROOT=${0:a:h:h}
OUT=${1:-$ROOT/build/GIBKart.user.js}
cd $ROOT/extension

VERSION=$(plutil -extract version raw -o - manifest.json)
DESCRIPTION=$(plutil -extract description raw -o - manifest.json)
CSS=$(tr -s ' \n' ' ' < content.css | sed -E 's|/\*[^*]*\*/||g; s/^ +//; s/ +$//')
mkdir -p ${OUT:h}

{
  cat <<HEADER
// ==UserScript==
// @name         GİB Kart Doldurma
// @namespace    https://github.com/keremerkan/GIBKart
// @version      $VERSION
// @description  $DESCRIPTION
// @homepageURL  https://github.com/keremerkan/GIBKart
// @supportURL   https://github.com/keremerkan/GIBKart/issues
// @downloadURL  https://github.com/keremerkan/GIBKart/releases/latest/download/GIBKart.user.js
// @updateURL    https://github.com/keremerkan/GIBKart/releases/latest/download/GIBKart.user.js
// @match        https://spos.gib.gov.tr/Spos/*
// @run-at       document-start
// @grant        none
// @sandbox      raw
// @inject-into  page
// @license      MIT
// ==/UserScript==
// Built by scripts/userscript.sh from extension/. Edit those files, not this one.

HEADER
  print "(() => {"
  cat password.js
  print "})();\n"
  print "(() => {"
  print "  const style = document.createElement(\"style\");"
  print "  style.textContent = ${(qqq)CSS};"
  print "  const add = () => (document.head || document.documentElement).append(style);"
  print "  if (document.documentElement) add();"
  print "  else new MutationObserver((_, observer) => document.documentElement && (observer.disconnect(), add())).observe(document, { childList: true });"
  print "})();\n"
  print "(() => {"
  cat content.js
  print "})();"
} > $OUT

echo $OUT
