'use strict'
const $=q=>document.querySelector(q),main=$('main'),dlg=$('dialog')
const defaults={id:3010,foe:2301,mode:0,cam:0,fairy:0,elo:1000,spirit:0,tier:1,avatar:'',support:0,levels:{},mute:false,broken:false}
let s={...defaults},db={},pets={},tab=0,g=null,seq=0,selection=[],pick=false,pressed=-1,music=new Audio(),timer,clock=15,ready=false
try{Object.assign(s,JSON.parse(localStorage.getItem('puki11')||'{}'))}catch{}
const save=()=>{try{localStorage.setItem('puki11',JSON.stringify(s))}catch{notify('Không lưu được tiến trình')}}
const asset=k=>'a/'+encodeURIComponent(k),esc=t=>String(t).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;')
const name=id=>esc(pets[id]?.name||'Pet #'+id),fmt=v=>Math.floor(v).toLocaleString('vi-VN')
const cap=id=>Math.max(12,pets[id]?.card?.r_lv||0),rank=id=>pets[id]?.star?.max||0,profile=id=>s.levels[id]||[cap(id),rank(id)]
const btn=(cmd,t,c='',dis=false)=>'<button data-c="'+cmd+'" class="'+c+'" '+(dis?'disabled':'')+'>'+t+'</button>'
const img=(k,c='')=>'<img class="'+c+'" draggable="false" src="'+asset(k)+'">'
const chip=t=>'<div class="chip">'+t+'</div>',row=(...a)=>'<div class="row">'+a.join('')+'</div>'
const option=(v,t,val)=>'<option value="'+v+'" '+(v==val?'selected':'')+'>'+t+'</option>'
const modes=['Tự do','Phó bản','Đảo Thần Tiên','Đấu trường']
const data=()=>s.mode===1?db.campaign:s.mode===2?db.fairy:[],pos=()=>s.mode===1?'cam':'fairy'
const enemy=()=>data()[s[pos()]]||{bid:s.foe}
const frames=(id,a='idle')=>db.motion['flash_pet_'+id+'_'+a]||db.motion['flash_pet_'+id+'_idle']
const sprite=(id,c='')=>'<img class="sprite '+c+'" data-p="'+id+'" src="'+asset(frames(id)[0])+'">'
let tick=0
setInterval(()=>{tick++;document.querySelectorAll('.sprite').forEach(el=>{let f=frames(el.dataset.p,el.dataset.anim);el.src=asset(f[tick%f.length])})},96)
function sound(){
 if(s.mute){music.pause();return}
 let k=asset(g?'music_fight2':'music_home')
 if(music.getAttribute('src')!==k)music.src=k
 music.loop=true;music.volume=.18;music.play().catch(()=>{})
}
function notify(t){clearTimeout(timer);$('aside').textContent=t;timer=setTimeout(()=>$('aside').textContent='',2200)}
function stats(id,[lv,st]=profile(id)){
 let p=pets[id]||{},n=lv-1,a=[p.hp??600,p.dmg??360,p.ar??50,p.crit??2,...[...'mewfg'].map(k=>p.resist?.[k]||0)]
 return a.map((v,i)=>Math.floor(v*Math.round(1000*(1.1+n/1000)**n*[1.06,1.01,1.07,1.01,1.05,1.05,1.05,1.05,1.05][i]**st)/1000)+(i===3?st:0))
}
function team(){
 let [hp,atk,ar,crit]=stats(s.id),lt=db.spirits.find(x=>x.id===s.spirit),ex=db.wardrobe.avatars[s.avatar]?.ex||{},j=s.tier-1,f=lt?.passive.effect[0].factor[j]||0
 if(s.support && s.support!==s.id){let a=stats(s.support,[cap(s.support),0]);hp+=a[0];atk+=Math.floor(a[1]/4)}
 if([s.support,s.id].includes(1207))hp+=2000
 if(profile(s.id)[0]===13 && [193,383].includes(s.id)){hp+=1000;atk+=20}
 hp+=(lt?.bonus.hp[j]||0)+(ex.hp||0);atk+=(lt?.bonus.dmg[j]||0)+(ex.dmg||0);ar+=(lt?.bonus.ar?.[j]||0)+(ex.ar||0);crit+=ex.crit||0
 const bonus=i=>s.spirit===i?f:0
 return {hp,max:hp,atk:Math.floor(atk*(100+bonus(1))/100),ar:Math.floor(ar*(100+bonus(5))/100),crit,heal:100+bonus(2),energy:100+bonus(3),critDmg:150+bonus(4),reduce:ex.reduce_dmg||0}
}
let stone=7,count=3
function chance(){let lv=profile(s.id)[0];return Math.min(100,count*(stone>lv?75:25/3**(lv-stone))*(lv>=7?lv**.45:1))}
function panel(){
 let id=s.id,p=pets[id],c=p?.card,[lv,st]=profile(id),e=enemy(),n=data().length,i=s[pos()],t=team()
 if(tab===0)return '<h2>'+name(id)+'</h2>'+chip(c?(id===1207?'Nội tại':(c.mp??100)+' mana　•　'+(c.ap??100)+' nộ　•　'+(c.cd??1)+' lượt'):'Ghép đá')+'<p>'+esc(db.lore[id]||(p?'Pet này không có thẻ kỹ năng riêng. Ghép Kiếm để tấn công, Tim để hồi phục và Khiên để tạo giáp.':'Chỉ có hình ảnh, dùng chỉ số mẫu.')).replaceAll('\n','<br>')+'</p><small>Hiệu ứng trong trận được mô phỏng.</small><hr>'+row(btn('anim1','Đánh'),btn('anim2','Ra chiêu'),btn('anim3','Gục'))
 if(tab===1)return '<h2>Nâng cấp</h2>'+chip('Cấp '+lv+'/'+cap(id)+'　•　'+st+'/'+rank(id)+' sao')+'<div class="stones">'+Array.from({length:8},(_,j)=>btn('rock'+(j+1),img('stone_'+(p?.ele||'w')+'_'+(j+1))+'∞',stone===j+1?'on':'')).join('')+'</div>'+btn('quick','Điền nhanh')+'<p>Cấp đá　'+stone+'</p><input class="wide" type="range" min="1" max="8" value="'+stone+'" id="stone">'+row(...[1,2,3].map(k=>btn('stones'+k,k+' đá',count===k?'on':'')))+'<hr>'+btn('up',lv===cap(id)?'Đã đạt cấp tối đa':'Nâng • '+chance().toFixed(2)+'% • 30 vàng','wide gold',lv===cap(id))+row(btn('reset','Cấp 1'),btn('max','Tối đa'))+(rank(id)?'<hr>'+row(btn('less','−','',!st),'★ '+st,btn('more','+','',st>=rank(id))):'')+(id===2301?btn('break',s.broken?'Đột phá ✓':'Đột phá','wide',st<4):'')+'<p><small>Vật liệu vô hạn • Tỷ lệ thử nghiệm</small></p>'
 if(tab===2)return '<h2>Chọn trận</h2>'+modes.map((m,i)=>btn('mode'+i,m,'wide '+(i===s.mode?'on':''))).join('')+'<hr>'+(n?chip((s.mode===1?'Đảo '+e.cpt:'Vùng '+e.land)+' • Ải '+(i+1)+' / '+n)+'<input class="wide" id="stage" type="range" min="0" max="'+(n-1)+'" value="'+i+'">'+row(btn('prev','◀','',!i),btn('next','▶','',i===n-1),'<small>Cấp '+e.lv+'</small>')+'<p>'+fmt(e.hp)+' HP • '+fmt(e.dmg)+' Kiếm</p>':btn('boss','Đổi đối thủ','wide')+(s.mode===3?chip('Elo '+s.elo+'　•　AI ±15'):''))+'<h3>'+name(e.bid)+'</h3>'
 return '<h2>Đội hình</h2>'+chip(fmt(t.hp)+' HP　'+fmt(t.atk)+' Kiếm　'+fmt(t.ar)+' Giáp')+btn('support','Hỗ trợ • '+(s.support?name(s.support):'Chọn Pet'),'wide')+(s.support?btn('off','Bỏ hỗ trợ','wide'):'')+'<hr>'+row('Linh Thú',...[1,2,3].map(i=>btn('tier'+i,i,i===s.tier?'on':'')))+db.spirits.map(x=>btn('lt'+x.id,row(img('image_linhthu_000'+x.id),x.skill_detail['lv_'+s.tier]),'wide '+(s.spirit===x.id?'on':''))).join('')+btn('lt0','Bỏ Linh Thú','wide')+'<hr>Avatar<select class="wide" id="avatar">'+option('','Bỏ Avatar',s.avatar)+Object.entries(db.wardrobe.avatars).map(([k,v])=>option(k,'#'+k+' '+Object.entries(v.ex||{}).map(([a,b])=>a+' +'+b).join(' '),s.avatar)).join('')+'</select>'
}
function head(){return '<header><strong>PUKIWO</strong><small>OFFLINE　1.1</small><span class="push"><b>● Vàng ∞</b>　<span class="sub">◆ Kim cương ∞</span></span>'+btn('sound',s.mute?'Bật nhạc':'Tắt nhạc')+'</header>'}
let view='Home',area=1,chapter=1,land=1,origin='',page=0,element='',special=''
Object.assign(s,{wins:s.wins||{},items:s.items||[3,3,3],record:s.record||{},daily:s.daily||''})
const labels=['Mộc Đảo','Kim Thánh Điện','Yêu Linh Lâm','Hỏa Diệm Sơn','Đảo Master','Thủy Cung','Vệ Thần','Ký Ức']
const exitBtn=(c='goHome')=>btn(c,img('btnClose'),'exit')
function place(c,k,x,y,w,h,z=20,label='',f=false){
 return '<button '+(c?'data-c="'+c+'"':'disabled')+' class="obj" style="left:'+x/14.38+'%;top:'+y/8.05+'%;width:'+w/14.38+'%;height:'+h/8.05+'%;z-index:'+z+'"><div class="'+(f?'bob':'')+'">'+img(k)+(label?'<strong>'+label+'</strong>':'')+'</div></button>'
}
function lobby(){
 return db.layout.layers.filter(o=>o.site!=='WheelTET').map(o=>place(o.site==='Base'?'':'go'+o.site,o.k,o.x,o.y,o.w,o.h,o.z,'',o.floaty)).join('')+
 [['Gifts','chest_0003',1280,48,'Rương Quà'],['Quest','btnQuest',1390,45,'Nhiệm Vụ'],['Bonus','btnTopUpGift',1390,143,'Tích Lũy'],['Daily','btnCheckIn',1390,256,'Điểm Danh'],['Flip','eventFlipCard',1390,368,'Lật Thẻ']].map(([c,k,x,y,n])=>place('go'+c,k,x,y,80,76,30,n)).join('')+
 '<div class="hud">'+btn('goTeam',img(frames(s.id)[0])+'<span>Offline<br><b>Cấp '+profile(s.id)[0]+'</b></span>','user')+'<div>'+row(img('eng'),'∞',img('gold'),'∞',img('gold_star'),'∞')+row('◆ ∞',btn('sound',s.mute?'Bật nhạc':'Tắt nhạc'))+'</div></div>'
}
function mapView(isle){
 let p=isle?area:chapter,all=isle?db.layout.islands:db.campaign,max=Math.max(...all.map(r=>isle?r[0]:r.cpt))
 let list=all.filter(r=>(isle?r[0]:r.cpt)===p)
 let pts=list.map((r,i)=>isle?[r[2],-r[3]]:[i%6+(Math.floor(i/6)%2?5-2*(i%6):0),Math.floor(i/6)+.21*Math.sin(i*2)])
 function coord(i,j){let a=pts.map(q=>q[j]),m=Math.min(...a),d=Math.max(...a)-m;return (j?172:164)+(j?418:1100)*(d?(a[i]-m)/d:.5)}
 let nodes=list.map((r,i)=>[coord(i,0),coord(i,1)])
 return exitBtn()+'<div class="mapnav">'+btn('pagePrev','◀','',p===1)+(isle?'Đảo Thần Tiên • Vùng ':'Phó Bản • Chương ')+p+' / '+max+btn('pageNext','▶','',p===max)+'</div><svg viewBox="0 0 1438 805"><polyline points="'+nodes.map(t=>t.join(',')).join(' ')+'" fill="none" stroke="#fff" stroke-width="5" stroke-dasharray="3 8"/></svg>'+list.map((r,i)=>{
 let [x,y]=nodes[i],idx=all.indexOf(r)
 if(isle)return place('land'+r[1],r[6]||'island',x,y,184,168,20,labels[r[1]-1]||'Đảo '+r[1])
 return place('cam'+idx,frames(r.bid)[0],x,y,135,133,20,(s.wins['1-'+idx]?'★ ':'')+'Ải '+r.node)
 }).join('')
}
function workshop(){
 let id=s.id,p=pets[id],e=enemy(),[lv,st]=profile(id),hero=tab===2?e.bid:id
 return exitBtn()+'<div class="body"><section class="panel info">'+row(img('ele_'+(p?.ele||'w')),'<h2>'+name(id)+'</h2>')+'<small>Cấp '+lv+'　<b>'+'★'.repeat(st)+'</b></small><hr>'+stats(id).map((v,i)=>'<div class="stat">'+img(['hp','att','armor','crit','ele_m','ele_e','ele_w','ele_f','ele_g'][i])+fmt(v)+(i===3?'%':'')+'</div>').join('')+'</section><div class="stage">'+sprite(hero)+'<label>'+name(hero)+'</label></div><section class="panel"><div class="tab">'+['Kỹ năng','Nâng cấp','Chọn ải','Đội hình'].map((v,i)=>btn('tab'+i,v,i===tab?'on':'')).join('')+'</div>'+panel()+'</section></div><footer>'+btn('pets','Xem Pet • '+db.pets.length)+btn('goTeam','Linh Thú')+'<div>'+modes[s.mode]+'　<b>'+name(e.bid)+'</b></div>'+btn('start','Chiến đấu　▶','gold push start')+'</footer>'
}
const challenges={Tower:'Tháp Tinh Anh',WorldBoss:'Boss Cổ Đại',AiVienChinh:'Ải Viễn Chinh',ThanVuc:'Trận Hình Chiến',Arena:'Đấu Trường'}
function prepare(){
 let e=enemy()
 return exitBtn(origin?'go'+origin:'goHome')+'<div class="versus"><div>'+sprite(s.id)+name(s.id)+btn('pets','Đổi Pet')+btn('support','Hỗ trợ • '+(s.support?name(s.support):'Chọn'))+'</div><div><h2>'+(challenges[special]||modes[s.mode])+'</h2>'+chip(s.mode===3?'Elo '+s.elo:special?'Lượt '+(1+(s.record[special]||0)):s.mode===1?'Chương '+e.cpt+' • Ải '+e.node:'Đảo '+e.land)+'<p>'+fmt(e.hp||stats(e.bid)[0]*16)+' HP</p>'+btn('start',img('btnStart'),'launch')+'</div><div>'+sprite(e.bid)+name(e.bid)+(s.mode===3?btn('boss','Đổi đối thủ'):chip(fmt(e.dmg)+' Kiếm'))+'</div></div>'
}
const itemNames=['Mana +100','Nộ +100','Hồi 25% HP'],icons=['diamond_2','diamond_3','diamond_1']
function inventory(){return row(...itemNames.map((v,i)=>btn('buy'+i,img(icons[i])+'<br>'+v+' ×'+s.items[i]+'<br>Nhận +1')))}
function home(){
 main.className='lobby '+view
 let body
 if(view==='Home')body=lobby()
 else if(view==='Upgrade'||view==='Team')body=workshop()
 else if(view==='Campaign'||view==='FairyIsland')body=mapView(view==='FairyIsland')
 else if(view==='Land')body=exitBtn('goFairyIsland')+'<section class="sheet"><h2>'+(labels[land-1]||'Đảo '+land)+'</h2>'+db.fairy.map((x,i)=>x.land===land?btn('fairy'+i,row(img(frames(x.bid)[0]),name(x.bid),fmt(x.hp)+' HP',s.wins['2-'+i]?'★':''),'wide'):'').join('')+'</section>'
 else if(view==='Duel')body=prepare()
 else{
 let n=Object.values(s.wins).reduce((a,b)=>a+b,0),today=new Date().toDateString()
 let box={
 Shop:['Cửa Hàng',inventory()+btn('goTeam','Avatar & Linh Thú')],MysticShop:['Cửa Hàng Thần Bí',inventory()+btn('pets','Xem Pet')],
 Leaderboard:['Thành tích ngoại tuyến','Elo '+s.elo+' • '+n+' trận thắng'+Object.keys(challenges).map(k=>'<p>'+challenges[k]+'　'+(s.record[k]||0)+'</p>').join('')],
 Daily:['Điểm Danh',btn('daily',s.daily===today?'Đã nhận':'Nhận 3 thẻ','gold',s.daily===today)],
 Bonus:['Tích Lũy',n+' trận thắng '+btn('bonus','Nhận 3 thẻ mỗi 5 trận','gold',n<5+(s.bonus||0))],
 Quest:['Nhiệm Vụ','Thắng 1 trận　'+btn('quest','Nhận thưởng','gold',n<1+(s.quest||0))],
 Gifts:['Rương Quà',btn('roll',img('chest_0003')+'Mở rương')],
 Wheel:['Vòng Quay',btn('roll',img('wheel')+'Quay')],
 Flip:['Lật Thẻ',row(...[1,2,3].map(()=>btn('roll',img('eventFlipCard'))))]
 }[view]
 body=exitBtn()+'<section class="sheet"><h2>'+box[0]+'</h2>'+box[1]+'<p>'+itemNames.map((v,i)=>v+' ×'+s.items[i]).join('　')+'</p></section>'
 }
 main.innerHTML=body;save()
}
function travel(c){
 if(c.startsWith('go')){
 view=c.slice(2);special='';origin=''
 if(view==='Upgrade')tab=1
 if(view==='Team')tab=3
 if(challenges[view]){
 special=view;view='Duel'
 if(special==='Arena')s.mode=3
 else{
 s.mode=1
 let z=s.record[special]||0
 s.cam=({Tower:0,AiVienChinh:60,ThanVuc:110,WorldBoss:179}[special]+z)%db.campaign.length
 }
 }
 }else if(c.startsWith('page')){
 let d=c==='pageNext'?1:-1
 if(view==='Campaign')chapter+=d;else area+=d
 }else if(/^land\d/.test(c)){land=+c.slice(4);view='Land'}
 else if(/^(cam|fairy)\d/.test(c)){origin=view;view='Duel';s.mode=c.startsWith('cam')?1:2;s[pos()]=+c.match(/\d+/)[0]}
 else if(c.startsWith('buy')){s.items[+c.at(-1)]++;notify('Đã nhận thẻ')}
 else if(['daily','bonus','quest','roll'].includes(c)){
 if(c==='daily')s.daily=new Date().toDateString()
 if(c==='bonus'||c==='quest')s[c]=(s[c]||0)+(c==='bonus'?5:1)
 let i=rand(3),n=c==='roll'?1:3;s.items[i]+=n;notify('Nhận '+itemNames[i]+' ×'+n)
 }else return false
 home();return true
}
let slot='id',only=false
function library(key){
 slot=key;page=0;element=""
 dlg.className=''
 dlg.innerHTML=row('<h3>'+({id:'Kho Pet',foe:'Đối thủ',support:'Hỗ trợ'})[key]+'</h3>','<input id="q" placeholder="Tên hoặc ID">',btn('filter',only?'✓ Kỹ năng':'Có kỹ năng'),'<small id="total"></small>',btn('close','Đóng','push'))+row(btn('elem','All'),...[...'mewfg'].map(k=>btn('elem'+k,img('ele_'+k))),btn('pgp','◀','push'),'<span id="pg"></span>',btn('pgn','▶'))+'<div class="grid"></div>'
 dlg.showModal();grid();$('#q').focus()
}
function grid(){
 let q=$('#q').value.toLowerCase(),ids=db.pets.filter(i=>(!element||pets[i]?.ele===element)&&(!only||pets[i]?.card)&&(''+i+' '+name(i)).toLowerCase().includes(q)&&(slot==='foe'||i!==s[slot==='id'?'support':'id']))
 $('#total').textContent=ids.length+' Pet'
 let last=Math.max(0,Math.ceil(ids.length/24)-1);page=Math.max(0,Math.min(last,page))
 $('#pg').textContent=(page+1)+' / '+(last+1)
 $('.grid').innerHTML=ids.slice(page*24,page*24+24).map(i=>btn('pet'+i,'<img loading="lazy" src="'+asset(frames(i)[0])+'">'+name(i)+'<small>#'+i+'</small>'+(pets[i]?.card?'<span>★</span>':''),'pet '+(i===s[slot]?'on':''))).join('')
}
function animate(a,side='.sprite'){
 let el=$(side);if(!el)return
 el.dataset.anim=a;setTimeout(()=>delete el.dataset.anim,1100)
}
document.oninput=e=>{if(e.target.id==='q')grid()}
document.onchange=e=>{let {id,value}=e.target;if(id==='avatar')s.avatar=value;else if(id==='stage')s[pos()]=+value;else if(id==='stone')stone=+value;else return;home()}
const all=Array.from({length:64},(_,i)=>i),rand=n=>Math.floor(Math.random()*n),roll=()=>[10,10,10,20,20,30,40,60][rand(8)]+rand(6)
function hits(a){
 let h=new Set()
 for(let i of all)for(let d of [1,8])if((d===1?i%8<6:i<48)&&a[i]%10===a[i+d]%10&&a[i]%10===a[i+2*d]%10)[i,i+d,i+2*d].forEach(j=>h.add(j))
 return [...h]
}
function swap(a,i,j){[a[i],a[j]]=[a[j],a[i]]}
function best(a){
 let score=0,p
 for(let i of all)for(let j of [i+1,i+8])if(j<64&&(j!==i+1||i%8<7)){
 swap(a,i,j);let v=hits(a).reduce((sum,k)=>sum+Math.floor(a[k]/10),0);swap(a,i,j)
 if(v>score){score=v;p=[i,j]}
 }
 return p
}
function refill(a,h){
 let set=new Set(h)
 for(let i=0;i<8;i++){
 let col=all.filter(k=>k%8===i).reverse(),v=col.filter(k=>!set.has(k)).map(k=>a[k])
 col.forEach((k,j)=>a[k]=v[j]??roll())
 }
}
function board(){let a;do{a=all.map(roll);while(hits(a).length)refill(a,hits(a))}while(!best(a));return a}
const wait=n=>new Promise(r=>setTimeout(r,n)),bar=(label,v,max,c)=>'<div class="bar"><div style="background:'+c+';width:'+100*v/max+'%"></div><span>'+label+' '+fmt(v)+' / '+fmt(max)+'</span></div>'
function begin(){
 let id=s.id,e=enemy(),[lv,st]=profile(id),c=pets[id]?.card,[hp,atk,ar]=stats(e.bid,[cap(e.bid),rank(e.bid)]),max=e.hp||hp*(s.mode===3?16:10)
 let fx=c?.effect_stack?.[0]||{},pass=e.passive?.effect||[]
 g={...team(),a:board(),busy:false,id,lv,st,mp:100,ap:100,armor:0,e,boss:max,bmax:max,def:e.ar??ar,power:e.dmg??atk,c,active:c&&id!==1207&&lv>=(c.r_lv||1),cd:0,reflect:0,stacks:0,fx,boost:0,skip:false,weaken:false,pass,done:false}
 selection=[];pick=false;clock=15;seq++
 main.className='fight'
 main.innerHTML='<div class="arena"><div class="side"><section class="panel" id="me"></section>'+sprite(id)+'<div id="buff"></div></div><div class="board"></div><div class="side"><section class="panel" id="them"></section>'+sprite(e.bid,'flip')+'<div id="clock"></div></div></div><footer>'+btn('back','Về nhà')+'<div id="cards"></div><div id="msg"></div>'+btn('hint','Gợi ý')+'<span id="skill"></span></footer>'
 render('Ghép ít nhất 3 ô • Nhấp hoặc kéo');sound()
}
function render(msg,h=[]){
 $('#me').innerHTML='<h3>'+name(g.id)+'</h3>'+bar('HP',g.hp,g.max,'#db293b')+bar('Mana',g.mp,300,'#176fdd')+bar('Nộ',g.ap,300,'#dc641d')
 $('#them').innerHTML='<h3>'+name(g.e.bid)+'</h3>'+bar('HP',g.boss,g.bmax,'#e3425b')+row('⚔ '+fmt(g.power),' ◈ '+fmt(g.def))
 $('#buff').innerHTML=chip('Giáp +'+fmt(g.armor)+(g.stacks?' • '+g.stacks+' điểm':'')+(g.reflect?' • Phản '+g.reflect:''))
 $('#clock').textContent=g.busy?'Đang xử lý':clock+' s'
 $('.board').innerHTML=g.a.map((x,i)=>'<div data-i="'+i+'" class="cell '+(h.includes(i)?'hit':selection.includes(i)?'chosen':'')+'">'+img('diamond_'+[4,6,2,5,3,1][x%10])+(x>=20?'<i>×'+Math.floor(x/10)+'</i>':'')+'</div>').join('')
 $('#cards').innerHTML=itemNames.map((v,i)=>btn('use'+i,img(icons[i])+v+' ×'+s.items[i],'',g.busy||!s.items[i]||g.used)).join('')
 $('#msg').textContent=msg
 $('#skill').innerHTML=g.active?btn('skill',pick?'Hủy chọn':g.cd?'Hồi • '+g.cd:'Chiêu • '+(g.c.mp??100)+' / '+(g.c.ap??100),'gold',g.busy||g.cd||g.mp<(g.c.mp??100)||g.ap<(g.c.ap??100)):''
 for(let k of ['hint','back'])$('[data-c='+k+']').disabled=g.busy
}
function targets(id,st){
 let rows=[3001,3008,3081,200024].includes(id),cross=[3012,3014,3018,3027,200025].includes(id)
 let n=({3005:1,3018:st>=4?2:1,3029:1,3007:2,3008:2,3012:2,3014:st>=3?2:1,3016:2,3027:2,200025:2,3001:3,3081:3,200021:3,200024:3})[id]||0
 return {rows,n,tiles:all.filter(j=>selection.some(i=>rows?(i>>3)===(j>>3):cross?(i>>3)===(j>>3)||i%8===j%8:[3005,200021].includes(id)?dist(i,j)<=1:i===j))}
}
const dist=(i,j)=>Math.abs(i%8-j%8)+Math.abs((i>>3)-(j>>3))
function clickCell(j){
 if(!g||g.busy||g.done||j<0||j>=64)return
 if(pick){
 let {n,rows}=targets(g.id,g.st);if(rows)j-=j%8
 selection=selection.includes(j)?selection.filter(x=>x!==j):[...selection,j]
 if(selection.length===n)return turn(null,1)
 render('Còn chọn '+(n-selection.length)+' ô');return
 }
 if(selection.length!==1){selection=[j];render('Chọn ô bên cạnh');return}
 let i=selection[0];selection=[]
 if(dist(i,j)!==1){render('Cần chọn hai ô kề nhau');return}
 swap(g.a,i,j);if(!hits(g.a).length){swap(g.a,i,j);render('Chưa ghép được 3 ô');return}
 return turn([i,j])
}
document.onpointerdown=e=>{pressed=+(e.target.closest('.cell')?.dataset.i??-1)}
document.onpointerup=e=>{
 let j=+(document.elementFromPoint(e.clientX,e.clientY)?.closest('.cell')?.dataset.i??-1)
 if(pressed>=0&&j>=0&&g&&!g.busy){
 if(j!==pressed&&!pick)selection=[pressed]
 clickCell(j)
 }pressed=-1
}
async function resolve(h,who){
 let sum=[0,0,0,0,0,0],combo=0
 while(h.length){
 for(let j of h)sum[g.a[j]%10]+=Math.floor(g.a[j]/10)
 render(who+' • Chuỗi '+(++combo),h);await wait(180);refill(g.a,h);render(who+' • Chuỗi '+combo);await wait(160);h=hits(g.a)
 }
 if(!best(g.a))g.a=board()
 return sum
}
function gain(n){
 let f=g.fx,max=g.id===3021?20:(g.st>=3?f.max_buff_3star:null)??f.max_buff??0
 n=Math.min(n,max-g.stacks);g.stacks+=n;g.max+=n*(g.id===3021?Math.floor(g.max*.03):f.buff_hp||0);g.atk+=n*(f.buff_atk||0)
}
function heal(n){g.hp=Math.min(g.max,g.hp+Math.floor(n))}
function damage(d){
 let p=pets[g.id],def=Math.max(0,g.def*(100-(p?.arp_p||0))/100-(p?.arp||0))
 let reduction=Math.min(85,g.pass.find(f=>f.id===1)?.v||0)
 let crit=rand(100)<g.crit+(g.boost?15:0)
 let v=Math.floor(d*(crit?(g.critDmg+(g.boost?(g.st===4?35:20):0))/100:1)*1000/(1000+def)*(1-reduction/100))
 g.boss=Math.max(0,g.boss-v);return v
}
function collect(a){
 let v=a.reduce((x,y)=>x+y)
 g.mp=Math.min(300,g.mp+Math.floor((v*4+a[2]*12)*g.energy/100));g.ap=Math.min(300,g.ap+Math.floor((v*4+a[4]*12)*g.energy/100))
 heal((a[5]*145+a[0]*45)*g.heal/100*(1-(g.cut||0)/100));g.armor=Math.min(g.max,g.armor+a[3]*120)
 if(g.id===3021&&v>=5)gain(1)
 if([3025,3033].includes(g.id))gain(a.filter(Boolean).length)
 damage(g.atk*(v+2*a[1])/3)
}
function cast(k){
 let {id,c,st}=g,f=c.factor??5
 g.mp-=c.mp??100;g.ap-=c.ap??100;g.cd=c.cd??1
 if(id===3010){g.reflect=st===4?2:1;if(st>=3){g.mp+=50;g.ap+=50}}
 else if(id===2301){
 gain(1);if(k===1)g.mp+=100;if(k===2)g.ap+=100;if(k===3)g.skip=true
 let d=damage((8-k)*g.atk+(st===4?Math.min(500000,g.boss)*(s.broken?.10:.05):0));if(k===2)heal(d*.1)
 if(g.stacks>=5)heal(g.max*(g.stacks>=20?.6:g.stacks>=10?.3:.1));return
 }else if(id===2005){heal(damage(7*g.atk)*.1);return}
 else {
 if(id!==3027)gain(id===3021?2:1)
 if(id===200025)g.boost=3
 if(id===3018&&rand(100)<(st>=3?33:st===2?11:5))g.weaken=true
 if(id===2001)f=3*k
 else if([3013,3031].includes(id)){if(k===1)f=8;if(k===2)heal(g.max*.5);if(k===3)g.armor+=g.ar*4}
 else if([3011,3015,3017,3019,3021,3023,3025,3033].includes(id)){heal(g.max*.2);g.mp=Math.min(300,g.mp+40);if(id===3011)g.ap=Math.min(300,g.ap+40)}
 else if(id===403)heal(g.max*.3)
 else if([196,1125].includes(id))g.weaken=true
 else if(!targets(id,st).n)g.armor+=g.ar
 }
 damage(f*g.atk)
}
async function turn(pair,k=1){
 if(!g||g.busy||g.done)return
 g.busy=true;pick=false
 let start=g.boss,id=g.id,h=pair?hits(g.a):targets(id,g.st).tiles;selection=[]
 if(pair)g.cd=Math.max(0,g.cd-1);else cast(k)
 if(h.length){
 let a=await resolve(h,'Lượt bạn')
 if(!pair){
 if([3012,3014,200025].includes(id))a[1]*=2
 if(id===3027)gain(a[2])
 if([3027,3029].includes(id)&&g.stacks>=10)heal(g.max/5)
 }
 collect(a)
 }
 animate(pair?'att_1':'att_2');render('Gây '+fmt(start-g.boss)+' sát thương');await wait(900)
 let info='Đối thủ bị choáng • Bạn đi tiếp'
 if(g.boss>0&&!g.skip){
 let [i,j]=best(g.a);selection=[i,j];render('Lượt đối thủ');await wait(600);selection=[];swap(g.a,i,j)
 let a=await resolve(hits(g.a),'Đối thủ'),v=g.power*(5+a.reduce((x,y)=>x+y)+a[1])/7
 if(rand(100)<(g.e.crit||0))v*=1.5
 let raw=Math.max(0,v-g.ar)*(1-g.reduce/100)/(g.weaken?2:1)+(g.dot||0)
 g.dot=0
 for(let f of g.e.attack?.effect||[]){
 if(f.id===17)g.cut=Math.min(100,f.v)
 if(f.id===49)g.dot+=g.max*Math.min(f.v,25)/100
 if(f.id===55)g.dot+=Math.min(f.v,g.max/10)
 }
 let loss=Math.min(g.hp,Math.max(0,Math.floor(raw-g.armor)));g.hp-=loss;g.armor=Math.max(0,Math.floor(g.armor-raw))
 g.weaken=false;g.boost=Math.max(0,g.boost-1)
 let back=0
 if(g.reflect){g.reflect--;if(!g.pass.some(x=>x.id===38))back=Math.min(g.st===4?250000:100000,Math.floor(loss*(g.st===4?.5:.2)));g.boss=Math.max(0,g.boss-back)}
 animate('att_1','.flip');info='Mất '+fmt(loss)+' HP'+(back?' • Phản '+fmt(back):'');render(info);await wait(800)
 }
 g.used=false;g.skip=false;clock=15;g.busy=false;render(info)
 if(g.hp<=0||g.boss<=0)end()
}
function modal(title,body){dlg.className='result';dlg.innerHTML='<h2>'+title+'</h2>'+body;dlg.showModal()}
function end(){
 let win=!g.boss;g.done=true
 if(win){
 let key=s.mode+'-'+(data().length?s[pos()]:s.foe)
 s.wins[key]=(s.wins[key]||0)+1
 if(special)s.record[special]=(s.record[special]||0)+1
 }
 if(s.mode===3)s.elo=Math.max(0,s.elo+(win?15:-15))
 let next=win&&s[pos()]+1<data().length
 if(next)s[pos()]++
 save();modal(win?'Chiến thắng':'Thất bại','<p>'+name(g.e.bid)+(s.mode===3?' • Elo '+s.elo:'')+'</p>'+btn('back','Về nhà')+btn('start',next?'Ải tiếp theo':'Đấu lại','gold'))
}
setInterval(()=>{if(g&&!g.done&&!g.busy&&!pick&&!dlg.open&&!document.hidden){
 $('#clock').textContent=--clock+' s'
 if(clock<=0){let [i,j]=best(g.a);swap(g.a,i,j);turn([i,j])}
}},1000)
dlg.oncancel=e=>{if(g?.done)e.preventDefault()}
document.onclick=e=>{
 let c=e.target.closest('button')?.dataset.c
 if(!c)return
 if(c==='sound'){s.mute=!s.mute;save();sound();e.target.textContent=s.mute?'Bật nhạc':'Tắt nhạc';return}
 sound()
 if(c==='close'){dlg.close();return}
 if(c==='start'){if(view!=='Duel')special='';dlg.close();begin();return}
 if(c==='back'){if(!g.done&&s.mode===3)s.elo=Math.max(0,s.elo-15);dlg.close();g=null;view='Home';home();sound();return}
 if(g){
 if(g.busy||g.done)return
 if(c.startsWith('use')&&!g.used){
 let i=+c.at(-1);if(!s.items[i])return
 s.items[i]--;g.used=true
 if(i===0)g.mp=Math.min(300,g.mp+100)
 if(i===1)g.ap=Math.min(300,g.ap+100)
 if(i===2)heal(g.max*.25)
 save();render(itemNames[i]);return
 }
 if(c==='hint'){pick=false;selection=best(g.a);render('Đổi hai ô viền vàng');return}
 if(c.startsWith('cast')){dlg.close();turn(null,+c.at(-1));return}
 if(c==='skill'){
 selection=[];let {n,rows}=targets(g.id,g.st)
 if(n){pick=!pick;render(pick?'Chọn '+n+(rows?' hàng':' ô'):'Đã hủy chọn');return}
 if([2301,3013,3031,2001].includes(g.id)){
 const a=g.id===2301?['Xanh • 7 Kiếm','Đỏ • 6 Kiếm','Vàng • 5 Kiếm']:g.id===2001?['×1','×2','×3']:['Tấn công','Hồi máu','Tạo giáp']
 modal('Chọn thẻ',a.map((v,i)=>btn('cast'+(i+1),v)).join('')+btn('close','Hủy'));return
 }
 turn(null)
 }return
 }
 if(travel(c))return
 let [lv,st]=profile(s.id),k=+c.at(-1)
 if(c.startsWith('tab'))tab=k
 if(c==='pets'||c==='support'||c==='boss'){library(({pets:'id',support:'support',boss:'foe'})[c]);return}
 if(c.startsWith('elem')){element=c.slice(4);page=0;grid();return}
 if(c==='pgp'||c==='pgn'){page+=c==='pgn'?1:-1;grid();return}
 if(c==='filter'){only=!only;e.target.textContent=only?'✓ Kỹ năng':'Có kỹ năng';grid();return}
 if(/^pet\d/.test(c)){s[slot]=+c.slice(3);dlg.close();if(slot==='id')tab=0}
 if(c.startsWith('anim')){animate(['','att_1','att_2','die'][k]);return}
 if(c.startsWith('mode'))s.mode=k
 if(c==='prev')s[pos()]--
 if(c==='next')s[pos()]++
 if(c==='reset')s.levels[s.id]=[1,0]
 if(c==='max')delete s.levels[s.id]
 if(c==='more'||c==='less')s.levels[s.id]=[lv,st+(c==='more'?1:-1)]
 if(c.startsWith('rock'))stone=k
 if(c==='quick'){stone=8;count=3}
 if(c.startsWith('stones'))count=k
 if(c==='break')s.broken=!s.broken
 if(c==='up'){let success=Math.random()*100<chance();if(success)s.levels[s.id]=[lv+1,st];notify(success?'Thành công • Cấp '+(lv+1):'Chưa thành công')}
 if(c==='off')s.support=0
 if(c.startsWith('tier'))s.tier=k
 if(c.startsWith('lt'))s.spirit=k
 home()
}
const loading=(async()=>{
 await Promise.all(['layout','roster','pets','motion','lore','campaign','fairy','spirits','wardrobe'].map(async k=>{db[k]=await (await fetch('data/'+k+'.json')).json()}))
 pets=Object.fromEntries(db.roster.map(p=>[p.id,p]));home();ready=true
})()
loading.catch(e=>main.textContent='Không mở được dữ liệu. Hãy giải nén toàn bộ thư mục. '+e)
window.smoke=async()=>{
 await loading
 const prev=JSON.stringify(s),check=x=>{if(!x)throw Error('Kiểm tra thất bại')},click=c=>$('[data-c="'+c+'"]').click()
 try{
 check(db.pets.length===473&&db.roster.length===463&&db.fairy.length+db.campaign.length===465)
 check(stats(3010,[12,4]).join()==='3818,1291,375,10,464,464,464,851,464')
 check(stats(22003,[12,0])[0]===1909)
 check($('.Home'));click('goFairyIsland');click('land1');click('fairy0');check(enemy().land===1);click('goLand');click('goFairyIsland');click('goHome');click('goCampaign');click('cam0');check(enemy().cpt===1);click('goCampaign');click('goHome');click('goUpgrade')
 s.id=3010;s.mode=0;s.foe=2301;s.support=0;s.mute=true;s.tier=3;s.spirit=2;home()
 const fixed=new Image();fixed.src=$('.sprite').src;await fixed.decode();click('pets');check($('#total').textContent==='473 Pet');click('filter');check($('#total').textContent==='47 Pet');$('#q').value='3010';grid();click('pet3010');only=false
 click('tab1');click('reset');click('up');check(profile(3010)[0]===2);click('max');click('tab3');click('lt1');click('tab2');click('mode1');s.cam=179;home();click('start')
 check(g.boss===443322&&document.querySelectorAll('.cell').length===64)
 await $('.cell img').decode();click('hint');let [i,j]=selection;selection=[];clickCell(i);await clickCell(j);check(!g.busy&&g.boss<443322);if(!g.done){await turn(null);check(g.cd===2)}
 return {ok:true,foe:g.e.bid,hp:g.boss}
 }finally{dlg.close();g=null;s=JSON.parse(prev);tab=0;view='Home';home()}
}
