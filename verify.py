import zipfile,json,hashlib,plistlib,collections
z=zipfile.ZipFile('PukiOffline-unsigned.ipa')
root='Payload/PukiOffline.app/'
v=root+'Vault/'
info=plistlib.loads(z.read(root+'Info.plist'))
assert info['MinimumOSVersion']=='16.1'
a,m,ids=[json.loads(z.read(v+k+'.json')) for k in ['assets','motion','pets']]
assert 3010 in ids and len(ids)>=470
for k,n in [('att_1',20),('att_2',31),('die',5)]:
 assert len(m['flash_pet_3010_'+k])==n
assert all(x in a for seq in m.values() for x in seq)
assert all('flash_pet_%s_idle'%i in m for i in ids)
assert all('diamond_'+str(i) in a for i in range(1,7))
files=collections.defaultdict(list)
for k,(b,p,l) in a.items():files['b%d.pack'%b].append((k,p,l))
for line in z.read(v+'sha256.txt').decode().splitlines():
 digest,file=line.split()
 raw=z.read(v+file)
 assert hashlib.sha256(raw).hexdigest()==digest
 for k,p,l in files.pop(file):
  assert 0<=p<p+l<=len(raw)
  assert raw[p+8:p+12]==b'WEBP' or raw[p+4:p+8]==b'ftyp'
assert not files
print('VERIFIED', len(a),len(ids),len(m),info['MinimumOSVersion'])
skills=json.loads(z.read(v+'skills.json'))
assert len(skills)==46 and all(int(i) in ids and 'card_%04d'%int(i) in a for i in skills)
assert sum(bool(r['controls']) for r in skills.values())==18
assert len(json.loads(z.read(v+'frames.json')))==1593
assert 'INCREASE_CRIT_3007' in json.loads(z.read(v+'effects.json'))
assert z.read(root+'PukiOffline')[:4]==bytes.fromhex('cffaedfe')
print('SKILLS VERIFIED',len(skills), 'IPA bytes',__import__('os').stat(z.filename).st_size)
assert info['CFBundleShortVersionString']=='1.2'
for key,count in [('roster',463),('lore',47),('campaign',199),('fairy',266),('spirits',5),('glossary',75),('wardrobe',2)]:
 raw=z.read(v+key+'.json')
 assert len(json.loads(raw))==count and b'$oid' not in raw and b'"_id"' not in raw
 print(key,count)
for item in ['index.html','play.js','style.css']:
 assert b'pukiasset:' in z.read(v+'web/'+item)
assert len(json.loads(z.read(v+'layout.json'))['islands'])==50
