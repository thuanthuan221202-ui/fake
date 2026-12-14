from pathlib import Path
import json,hashlib,collections
def verify():
 root=Path('Vault')
 a,m,ids=[json.loads((root/k).read_text()) for k in ('assets.json','motion.json','pets.json')]
 assert len(ids)==473 and len(set(ids))==473
 assert all('flash_pet_%d_idle'%i in m for i in ids)
 assert all(x in a for seq in m.values() for x in seq)
 assert all(x in a for x in ['GameBGArena','bgRoom','card_3010','music_home','music_fight2']+['diamond_%d'%i for i in range(1,7)])
 files=collections.defaultdict(list)
 for k,(b,p,l) in a.items():files['b%d.pack'%b].append((k,p,l))
 for line in (root/'sha256.txt').read_text().splitlines():
  digest,file=line.split()
  raw=(root/file).read_bytes()
  assert hashlib.sha256(raw).hexdigest()==digest
  for k,p,l in files.pop(file):
   assert 0<=p<p+l<=len(raw)
   assert raw[p+8:p+12]==b'WEBP' or raw[p+4:p+8]==b'ftyp'
 assert not files
 print(len(a),len(ids),len(m))
if __name__=='__main__':verify()
