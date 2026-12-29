"""Build the installable WoW Forever release using only the standard library."""
from pathlib import Path
import re
import zipfile

root = Path(__file__).resolve().parents[1]
folder = root / 'LakoMacros'
toc = (folder / 'LakoMacros.toc').read_text(encoding="utf-8")
version = re.search(r'^## Version: (\d+\.\d+\.\d+)$', toc, re.M)[1]
scripts = [line.strip() for line in toc.splitlines() if line.strip().endswith('.lua')]
if scripts != ['Items.lua', 'Selection.lua', 'Storage.lua', 'LakoMacros.lua']:
    raise ValueError('Unexpected TOC load order')
files = ['LakoMacros.toc', *scripts, 'README.txt']
asset = root / 'dist' / f'LakoMacros-v{version}-forever.zip'
asset.parent.mkdir(exist_ok=True)
with zipfile.ZipFile(asset, 'w') as archive:
    for name in files:
        entry = zipfile.ZipInfo('LakoMacros/' + name, (2026, 1, 1, 0, 0, 0))
        entry.create_system = 3
        entry.external_attr = 0o100644 << 16
        archive.writestr(entry, (folder / name).read_bytes(), zipfile.ZIP_DEFLATED, compresslevel=9)
with zipfile.ZipFile(asset) as archive:
    assert archive.testzip() is None
    assert archive.namelist() == ['LakoMacros/' + name for name in files]
    for name in files:
        assert archive.read('LakoMacros/' + name) == (folder / name).read_bytes()
print(asset.name)
