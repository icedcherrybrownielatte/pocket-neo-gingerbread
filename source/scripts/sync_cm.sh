#!/bin/bash
M=$1; D=$2
mkdir -p "$D"
python3 -I - "$M" <<'PY' > /work/projects.txt
import sys, xml.etree.ElementTree as ET
r = ET.parse(sys.argv[1]).getroot()
skip = ('device/htc','device/lge','device/malata','device/motorola','device/semc','device/samsung',
        'hardware/ti','hardware/qcom','hardware/msm7k','vendor/tmobile/themes/Androidian','vendor/qcom')
for p in r.findall('project'):
    path = p.get('path') or p.get('name'); name = p.get('name')
    if path.startswith(skip) or path == 'android': continue
    rev = p.get('revision') or 'gingerbread'
    if p.get('remote') == 'aosp':
        url = 'https://github.com/aosp-mirror/' + name.replace('/','_'); rev = 'android-2.3.7_r1'
    else:
        url = 'https://github.com/' + name
    rev = rev.replace('refs/tags/','').replace('refs/heads/','')
    print(path, url, rev)
PY
fetch() {
  path=$1; url=$2; rev=$3; D=$4
  [ -d "$D/$path/.git" ] && { echo "SKIP $path"; return; }
  for i in 1 2 3; do
    if timeout 1800 git clone -q --depth 1 -b "$rev" "$url" "$D/$path" 2>/tmp/err.$$; then echo "OK $path"; return; fi
    rm -rf "$D/$path"; sleep 10
  done
  echo "FAIL $path $url $rev $(tail -1 /tmp/err.$$)"
}
export -f fetch
cat /work/projects.txt | xargs -P 4 -L 1 bash -c 'fetch "$0" "$1" "$2" '"$D"
echo SYNC_DONE
