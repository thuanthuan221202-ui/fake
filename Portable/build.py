import json,subprocess,os,plistlib,zipfile,hashlib,re
from pathlib import Path
def run(*args):
 subprocess.run(args,check=True)
root=Path('Payload/PukiOffline.app')
root.mkdir(parents=True,exist_ok=True)
exe=root/'PukiOffline'
run('clang','-target','arm64-apple-ios16.1','-fno-objc-arc','-fno-stack-protector','-O2','-c','Portable/main.m','-o','entry.o')
# Resolve the exact external symbols required by the object against iOS public libraries.
imports=subprocess.check_output(['llvm-nm','-u','entry.o']).decode().split()
print("iOS imports",imports)
libs={'/usr/lib/libSystem.B.dylib':['dyld_stub_binder'],'/usr/lib/libobjc.A.dylib':[]}
for symbol in imports:
 if symbol.startswith(('_objc_','__objc_','__NSConcrete')):key='/usr/lib/libobjc.A.dylib'
 elif symbol.startswith(('_OBJC_CLASS_$_UI','_OBJC_METACLASS_$_UI','_UIApplicationMain')):key='UIKit'
 elif symbol.startswith('_OBJC_CLASS_$_WK'):key='WebKit'
 elif symbol.startswith(('_OBJC_CLASS_$_NS','_OBJC_METACLASS_$_NS','___CFConstantStringClassReference')):key='Foundation' if 'ConstantString' not in symbol else 'CoreFoundation'
 else:raise RuntimeError(symbol)
 if not key.startswith('/'):key='/System/Library/Frameworks/'+key+'.framework/'+key
 libs.setdefault(key,[]).append(symbol)
stubs=[]
for n,(lib,names) in enumerate(libs.items()):
 f='lib%d.tbd'%n
 Path(f).write_text("""--- !tapi-tbd
tbd-version: 4
targets: [ arm64-ios ]
install-name: '%s'
exports:
  - targets: [ arm64-ios ]
    symbols: %s
...
"""%(lib,json.dumps(names)))
 stubs.append(f)
run('ld64.lld','-arch','arm64','-platform_version','ios','16.1','17.5','-no_adhoc_codesign','-o',str(exe),'entry.o',*stubs)
run('llvm-objdump','--macho','--dylibs-used',str(exe))
info=dict(CFBundleDisplayName='PukiOffline',CFBundleExecutable='PukiOffline',CFBundleIdentifier='dev.local.pukioffline',CFBundleInfoDictionaryVersion='6.0',CFBundleName='PukiOffline',CFBundlePackageType='APPL',CFBundleShortVersionString='1.2',CFBundleVersion='3',CFBundleDevelopmentRegion='vi',CFBundleSupportedPlatforms=['iPhoneOS'],MinimumOSVersion='16.1',UIDeviceFamily=[1],UIRequiredDeviceCapabilities=['arm64'],UIRequiresFullScreen=True,LSRequiresIPhoneOS=True,UILaunchScreen={},UIStatusBarHidden=True,UISupportedInterfaceOrientations=['UIInterfaceOrientationLandscapeLeft','UIInterfaceOrientationLandscapeRight'])
(root/'Info.plist').write_bytes(plistlib.dumps(info))
v=Path('Vault')
a=json.loads((v/'assets.json').read_text())
web=root/'web'
(web/'a').mkdir(parents=True,exist_ok=True)
paths={}
for n,(k,(b,p,l)) in enumerate(a.items()):
 paths[k]='a/'+str(n)+('.m4a' if k.startswith('music_') else '.webp')
with open('webios.py') as f:exec(f.read(),{})
for fn in ['index.html','play.js','style.css']:
 t=(v/'web'/fn).read_text()
 if fn=='index.html':t=t.replace(' pukiasset:','')
 if fn=='style.css':t=re.sub(r'url\(pukiasset://local/([^)]*)\)',lambda m:'url('+paths[m[1]]+')',t)
 if fn=='play.js':
  t=t.replace("const asset=k=>'pukiasset://local/'+encodeURIComponent(k)","const files="+json.dumps(paths)+", asset=k=>files[k]")
 assert 'pukiasset:' not in t
 (web/fn).write_text(t)
run('node','--check',str(web/'play.js'))
packs={}
digests={}
ipa='PukiOffline-unsigned.ipa'
with zipfile.ZipFile(ipa,'w') as z:
 for file in root.rglob('*'):
  if file.is_file():z.write(file)
 for k,(b,p,l) in a.items():
  if b not in packs:packs[b]=(v/('b%d.pack'%b)).open('rb')
  f=packs[b];f.seek(p);data=f.read(l)
  path=str(web/paths[k])
  digests[path]=hashlib.sha256(data).digest()
  z.writestr(path,data)
with zipfile.ZipFile(ipa) as z:
 assert z.testzip() is None
 assert z.read(str(exe))[:8]==bytes.fromhex('cffaedfe0c000001')
 assert plistlib.loads(z.read(str(root/'Info.plist')))==info
 assert len(digests)==len(a)
 for k,h in digests.items():assert hashlib.sha256(z.read(k)).digest()==h
 print('Verified',len(a),'packed assets')
