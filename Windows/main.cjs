const {app,protocol,BrowserWindow,session}=require('electron'),fs=require('fs'),path=require('path')
const test=process.argv.includes('--self-test')
if(test)app.setPath('userData',fs.mkdtempSync(path.join(app.getPath('temp'),'pukitest-')))
protocol.registerSchemesAsPrivileged([{scheme:'puki',privileges:{standard:true,secure:true,supportFetchAPI:true}}])
app.whenReady().then(async()=>{
 const files=new Map(),vault=path.join(__dirname,'Vault'),index=JSON.parse(fs.readFileSync(path.join(vault,'assets.json')))
 protocol.handle('puki',request=>{
  let u=new URL(request.url),k=decodeURIComponent(u.pathname.slice(1))
  if(u.host!=='local')return new Response(null,{status:403})
  if(['index.html','style.css','play.js'].includes(k))return new Response(fs.readFileSync(path.join(__dirname,k)),{headers:{'Content-Type':({'index.html':'text/html','style.css':'text/css','play.js':'text/javascript'})[k]+'; charset=utf-8'}})
  if(/^data\/[a-z]+\.json$/.test(k))return new Response(fs.readFileSync(path.join(vault,k.slice(5))),{headers:{'Content-Type':'application/json'}})
  if(k.startsWith('a/')&&Object.hasOwn(index,k.slice(2))){
   const [b,start,n]=index[k.slice(2)]
   if(!files.has(b))files.set(b,fs.openSync(path.join(vault,'b'+b+'.pack'),'r'))
   let buf=Buffer.alloc(n)
   if(fs.readSync(files.get(b),buf,0,n,start)!==n)throw Error(k)
   return new Response(buf,{headers:{'Content-Type':k.startsWith('a/music_')?'audio/mp4':'image/webp','Cache-Control':'max-age=86400'}})
  }
  return new Response(null,{status:404})
 })
 session.defaultSession.setPermissionRequestHandler((_,__,cb)=>cb(false))
 const win=new BrowserWindow({width:1360,height:820,minWidth:920,minHeight:620,backgroundColor:'#07162a',autoHideMenuBar:true,show:!test,webPreferences:{sandbox:true,contextIsolation:true,nodeIntegration:false,backgroundThrottling:!test}})
 win.removeMenu()
 win.webContents.setWindowOpenHandler(()=>({action:'deny'}))
 win.webContents.on('will-navigate',e=>e.preventDefault())
 win.webContents.on('before-input-event',(_,i)=>{if(i.type=='keyDown'&&i.key==='F11')win.setFullScreen(!win.isFullScreen())})
 if(test)win.webContents.on('console-message',(_,details)=>fs.appendFileSync('console.log',String(details.message)+'\n'))
 await win.loadURL('puki://local/index.html')
 if(test){
  try{
   const result=await win.webContents.executeJavaScript(`(async()=>{try{return await window.smoke()}catch(e){return {ok:false,detail:String(e),trace:e.stack,ui:document.body.innerText.slice(0,380)}}})()`)
   fs.writeFileSync(path.join(process.cwd(),'test-result.txt'),JSON.stringify(result))
   app.exit(result.ok?0:1)
  }catch(e){fs.writeFileSync('test-result.txt',JSON.stringify([String(e),e.stack,e]));app.exit(1)}
 }
})
app.on('window-all-closed',()=>app.quit())
