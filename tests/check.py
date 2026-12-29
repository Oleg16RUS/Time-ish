from pathlib import Path
import tempfile,subprocess,sys,os
os.chdir(Path(__file__).resolve().parents[1])
with tempfile.TemporaryDirectory() as td:
 test=Path(td)/'full.lua'
 test.write_bytes(Path('app/lockscreen.lua').read_bytes()+b'\n'+Path('tests/check.lua').read_bytes())
 subprocess.run([sys.executable,'lua54.py',str(test)],check=True)
