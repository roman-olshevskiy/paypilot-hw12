#!/usr/bin/env bash
set -euo pipefail
STAND_PATH="${STAND_DIR:-../paypilot-stand}"
L11_PATH="${L11_DIR:-../l11}"
STAND_REF="${STAND_REF:-74f1995ca8e8e64e4526e374535c2c4e71a2bde1}"
L11_REF="${L11_REF:-fb90dde3a4987164560ceee363ce701c5a8aa33e}"
# Fresh CI workspace only: do not change existing local dependency repositories.
for target in "$STAND_PATH" "$L11_PATH"; do
  if [ -e "$target" ]; then
    echo "Refusing to modify existing dependency path: $target" >&2
    exit 1
  fi
done
git clone https://github.com/sergeytkachenko/paypilot-stand-shared.git "$STAND_PATH"
git -C "$STAND_PATH" checkout --detach "$STAND_REF"
git clone https://github.com/roman-olshevskiy/paypilot-hw10.git "$L11_PATH"
git -C "$L11_PATH" checkout --detach "$L11_REF"
test -f "$STAND_PATH/app/engines/disputes.py"
test -f "$L11_PATH/tests/manual/test_fx_manual.py"
test -f "$L11_PATH/tests/generated/test_fx_generated.py"
