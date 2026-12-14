import zipfile, json, plistlib, hashlib, collections
z=zipfile.ZipFile('PetOffline-unsigned.ipa')
base='Payload/PetOffline.app/'
v=base+'Vault/'
p=plistlib.loads(z.read(base+'Info.plist'))
assert p["MinimumOSVersion"]=="16.1"
print(p['MinimumOSVersion'],p['UISupportedInterfaceOrientations'],p['CFBundleShortVersionString'])
assert all('Landscape' in x for x in p['UISupportedInterfaceOrientations'])
items=json.loads(z.read(v+'library.json'))
assert len(set(a['id'] for a in items))==len(items)==14923
files=collections.defaultdict(list)
for a in items:files[a['loc'][0]].append(a)
for line in z.read(v+'checksums.txt').decode().splitlines():
 digest,file=line.split()
 raw=z.read(v+file)
 assert hashlib.sha256(raw).hexdigest()==digest
 for a in files.pop(int(file.split('.')[0])):
  _,i,n=a['loc']
  assert 0<=i<i+n<=len(raw)
  assert raw[i+4:i+8]==b'ftyp' if a['group']=='Âm thanh' else raw[i:i+4]==b'\x89PNG'
assert not files
print('PASS',collections.Counter(a['group'] for a in items))
