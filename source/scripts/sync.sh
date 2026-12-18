#!/bin/bash
# usage: sync.sh manifest.xml destdir
M=$1; D=$2; TAG=android-2.3.7_r1
mkdir -p "$D"
python3 -I - "$M" <<'PY' > /work/projects.txt
import sys, xml.etree.ElementTree as ET
r = ET.parse(sys.argv[1]).getroot()
for p in r.findall('project'):
    path = p.get('path') or p.get('name'); name = p.get('name')
    if path.startswith(('cts','device/htc','device/samsung')): continue
    print(path, name)
PY
fetch() {
  path=$1; name=$2; D=$3; TAG=$4
  repo=$(echo "$name" | tr '/' '_')
  [ -d "$D/$path/.git" ] && { echo "SKIP $path"; return; }
  for i in 1 2 3; do
    if timeout 1200 git clone -q --depth 1 -b $TAG "https://github.com/aosp-mirror/$repo" "$D/$path" 2>/tmp/err.$$.$repo; then echo "OK $path"; return; fi
    rm -rf "$D/$path"; sleep 5
  done
  echo "FAIL $path $repo $(tail -1 /tmp/err.$$.$repo)"
}
export -f fetch
cat /work/projects.txt | xargs -P 4 -L 1 bash -c 'fetch "$0" "$1" '"$D $TAG"
