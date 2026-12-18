import sys, zipfile, re
src, dst = sys.argv[1], sys.argv[2]
zin = zipfile.ZipFile(src); zout = zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED)
drop_lines = ('assert(getprop("ro.product.device")', 'package_extract_dir("recovery"', 'backuptool', 'modelid_cfg', 'verify_cache_partition_size')
for it in zin.infolist():
    n = it.filename
    if n.startswith('recovery/') or n.startswith('META-INF/CERT') or n == 'META-INF/MANIFEST.MF' or n.startswith('META-INF/com/android/otacert'):
        continue
    data = zin.read(n)
    if n == 'META-INF/com/google/android/updater-script':
        lines = [l for l in data.decode().split('\n') if not any(d in l for d in drop_lines)]
        lines.insert(0, 'ui_print("CyanogenMod 7 (Android 2.3.7) for Galaxy Pocket Neo - UNTESTED");')
        data = '\n'.join(lines).encode()
    zi = zipfile.ZipInfo(n, it.date_time); zi.external_attr = it.external_attr; zi.compress_type = zipfile.ZIP_DEFLATED
    zout.writestr(zi, data)
zout.close()
