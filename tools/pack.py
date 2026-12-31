# Packs every folder in addons/ into build/<id>.eqa.   python tools/pack.py
import json, pathlib, sys, zipfile

root = pathlib.Path(__file__).resolve().parents[1]
build = root / 'build'
build.mkdir(exist_ok=True)
for folder in sorted((root / 'addons').iterdir()):
    about = json.loads((folder / 'addon.json').read_text(encoding='utf-8'))
    if about['id'] != folder.name: sys.exit(f'{folder.name}: the id in addon.json is {about["id"]}')
    with zipfile.ZipFile(build / f'{folder.name}.eqa', 'w', zipfile.ZIP_DEFLATED) as out:
        for file in sorted(p for p in folder.rglob('*') if p.is_file()):
            entry = zipfile.ZipInfo(file.relative_to(folder).as_posix(), (2027, 1, 1, 0, 0, 0))
            entry.compress_type = zipfile.ZIP_DEFLATED
            out.writestr(entry, file.read_bytes())
    print(f'{folder.name} {about["version"]}')
