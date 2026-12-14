from pathlib import Path
import json
root=Path('Vault')
web=root/'web'
web.mkdir(exist_ok=True)
for k in ['index.html','play.js','style.css']:
 t=(Path('Windows')/k).read_text()
 t=t.replace("default-src 'self';","default-src 'self'; img-src 'self' pukiasset:; media-src 'self' pukiasset:;").replace('initial-scale=1','initial-scale=1,maximum-scale=1,viewport-fit=cover')
 t=t.replace("k=>'a/'","k=>'pukiasset://local/'").replace('url(a/','url(pukiasset://local/')
 if k=='play.js':
  d={i:json.loads((root/(i+'.json')).read_text()) for i in ['layout','roster','pets','motion','lore','campaign','fairy','spirits','wardrobe']}
  t=t[:t.index(' await Promise.all(')]+' db='+json.dumps(d,separators=(',',':'))+';\n'+t[t.index(' pets=Object.fromEntries'):]
  assert 'fetch(' not in t
 (web/k).write_text(t)
