#!/bin/bash
# Gets the Town Story Engine ready in a cloud session: engine + Hebrew/brand patch + drawing program. Safe to re-run.
set -euo pipefail
K="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
T="${TOWN_HOME:-$HOME/town-video}"
COMMIT=709befbdfc002d8065014fffa1e86fe174f5b930
mkdir -p "$T"

if ! ldconfig -p | grep -q libEGL.so.1; then
  apt-get update -qq
  apt-get install -y -qq libegl1 libegl-mesa0 libgl1 libgl1-mesa-dri libxkbcommon0 libxi6 libxxf86vm1 libsm6 libxrender1 libxfixes3 >/dev/null
fi

if [ ! -d "$T/engine/.git" ]; then
  git clone -q --depth 1 https://github.com/CocajolaOffical/town-story-engine "$T/engine"
  if [ "$(git -C "$T/engine" rev-parse HEAD)" != "$COMMIT" ]; then
    git -C "$T/engine" fetch -q --depth 1 origin "$COMMIT"
    git -C "$T/engine" checkout -q "$COMMIT"
  fi
fi
if [ ! -f "$T/engine/hebrew.py" ]; then
  git -C "$T/engine" apply "$K/engine.patch"
fi
cp "$K/brand/"* "$T/engine/brand/"
[ -f "$T/engine/settings.json" ] || cp "$T/engine/settings.example.json" "$T/engine/settings.json"

[ -x "$T/venv/bin/python" ] || python3 -m venv "$T/venv"
"$T/venv/bin/pip" install -q --disable-pip-version-check -r "$T/engine/requirements.txt" bpy==5.3.1
[ -f "$T/engine/assets/avatars_classic/machluf/avatar.json" ] || (cd "$T/engine" && "$T/venv/bin/python" machluf/make_avatar.py)
# the software graphics need many memory maps; with the default limit the drawing crashes every few frames
sysctl -qw vm.max_map_count=2097152 2>/dev/null || true
printf '#!/bin/sh\nexec "%s/venv/bin/python" "%s/blender_shim.py" "$@"\n' "$T" "$K" > "$T/blender"
chmod +x "$T/blender"
cat > "$T/env.sh" <<X
export BLENDER="$T/blender" PATH="$T/venv/bin:\$PATH"
cd "$T/engine"
X
echo "ready: source $T/env.sh"
