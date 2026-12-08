"use strict";
const el = id => document.getElementById(id);
const palette = ["#a6e599","#78c6df","#f2bf80","#c3a7ff","#e59eb4","#80e6c6"];
const numeric = value => value != null && Number.isFinite(Number(value));
const value = (n, suffix="") => numeric(n) ? Number(n).toLocaleString("zh-CN") + suffix : "—";
const gib = n => numeric(n) ? (Number(n)/1024).toFixed(1) + " GiB" : "—";
const key = card => [card.id,card.chip].join(".");
const localTime = sec => new Date(sec * 1000).toLocaleTimeString("zh-CN",{timeZone:"Asia/Shanghai",hour12:false});
function node(tag,text,cls) {
  const n=document.createElement(tag);
  if(text!=null)n.textContent=String(text);
  if(cls)n.className=cls;
  return n;
}
let data=null, range=300, networkError=false;
let servers=[], selectedId=null, manualSelection=false, liveSelection=false, legacy=false;
function live(sample) {
  return Boolean(sample?.snapshot && !sample.error && !sample.snapshot.error && !sample.ended &&
    sample.received && Date.now()/1000-sample.received <= Math.max(12, (sample.interval||3)*3));
}
function fleetState(sample) {
  if(networkError)return "监控服务断开";
  if(sample?.ended)return "已结束";
  if(live(sample))return "实时";
  if(sample?.error||sample?.snapshot?.error)return sample?.snapshot?"更新失败":"采样失败";
  return sample?.snapshot?"数据过期":"连接中";
}
function selectServer(id, manual) {
  const server=servers.find(s=>s.id===id);
  if(!server)return;
  if(manual)manualSelection=true;
  if(id!==selectedId){
    el("card-filter").value="";
    el("proc-search").value="";
  }
  selectedId=id;
  data=server.status;
  liveSelection ||= live(data);
  render();
}
function renderFleet() {
  const fleet=el("fleet");
  fleet.hidden=servers.length<2;
  const ids=new Set(servers.map(s=>s.id));
  for(const button of [...fleet.children]){
    if(!ids.has(button.dataset.id))button.remove();
  }
  for(const server of servers){
    let button=[...fleet.children].find(b=>b.dataset.id===server.id);
    if(!button){
      button=node("button",null,"server");
      button.type="button";
      button.dataset.id=server.id;
      const head=node("span",null,"server-head");
      head.append(node("strong"),node("span",null,"server-state"));
      button.append(head,node("span",null,"server-summary"));
      button.onclick=()=>selectServer(server.id,true);
      fleet.append(button);
    }
    const sample=server.status,cards=sample?.snapshot?.cards||[];
    const state=fleetState(sample);
    button.classList.toggle("selected",server.id===selectedId);
    button.classList.toggle("live",state==="实时");
    button.setAttribute("aria-pressed",String(server.id===selectedId));
    button.children[0].children[0].textContent=server.label;
    button.children[0].children[1].textContent=state;
    const utilization=cards.filter(c=>numeric(c.util_pct)).map(c=>Number(c.util_pct));
    const error=sample?.error||sample?.snapshot?.error;
    const usable=cards.length>0&&cards.every(c=>numeric(c.hbm_used_mib)&&numeric(c.hbm_total_mib));
    const hbm=usable?gib(cards.reduce((n,c)=>n+Number(c.hbm_used_mib),0))+" / "+gib(cards.reduce((n,c)=>n+Number(c.hbm_total_mib),0)):"—";
    const summary=cards.length?new Set(cards.map(c=>c.id)).size+" 张 "+([...new Set(cards.map(c=>c.model).filter(Boolean))].join("/")||"NPU")+" · 最高利用率 "+
      value(utilization.length?Math.max(...utilization):null,"%")+" · HBM "+hbm:"等待设备数据";
    button.children[1].textContent=error ? error : summary;
    button.title=error || summary;
  }
}
function status() {
  const age=data?.received ? Date.now()/1000-data.received : Infinity;
  const err=networkError?"无法连接本地监控服务":data?.error || data?.snapshot?.error;
  const stale=Boolean(err)||age>Math.max(12,(data?.interval||3)*3);
  document.body.classList.toggle("stale",stale);
  el("state").textContent=data?.ended?"采样已结束":!data?.snapshot&&!err?"正在连接":stale?"数据未更新":"实时采样中";
  el("warning").hidden=!err;
  if(err)el("warning").textContent=err+(data?.received?"。页面保留最近一次样本。":"");
  const stamp=Date.parse(data?.snapshot?.timestamp||"");
  el("stamp").textContent=Number.isFinite(stamp)?"服务器采样 "+localTime(stamp/1000):"等待首个样本";
  el("stamp").title=data?.received?"本机收到 "+localTime(data.received)+"（北京时间）":"";
}
function cardTiles(cards){
  const items=cards.map((c,i)=>{
    const tile=node("article",null,"card"), head=node("div",null,"cardhead");
    head.append(node("h3","NPU "+c.id+" · "+(c.model||"—")),node("small","芯片 "+(c.chip??"—")+" / "+(c.health||"未知")));
    const metrics=node("div",null,"metrics"), usage=node("div"), num=node("div",value(c.util_pct),"metric");
    num.style.color=palette[i%palette.length];num.append(node("i","%"));
    usage.append(num,node("span","AI Core 利用率","metric-label"));
    metrics.append(usage,node("small",value(c.temperature_c," °C")+"  /  "+value(c.power_w," W")));
    const mem=node("div",null,"memline");mem.append(node("span","HBM 显存"),node("strong",gib(c.hbm_used_mib)+" / "+gib(c.hbm_total_mib)));
    const bar=node("div",null,"bar"),fill=node("b");
    if(numeric(c.hbm_used_mib)&&c.hbm_total_mib>0){fill.style.width=Math.min(100,100*c.hbm_used_mib/c.hbm_total_mib)+"%"; fill.style.background=palette[i%palette.length];bar.append(fill);}
    tile.append(head,metrics,mem,bar);
    const attached=(data?.snapshot?.processes||[]).filter(p=>p.card_id===c.id&&p.chip===c.chip);
    if(numeric(c.hbm_used_mib)&&attached.every(p=>numeric(p.memory_mib))){
      const sum=attached.reduce((a,p)=>a+Number(p.memory_mib),0);
      tile.append(node("small","进程表合计 "+gib(sum)+" · 与卡总量差额 "+gib(c.hbm_used_mib-sum),"accounting"));
    }
    return tile;
  });
  el("cards").replaceChildren(...items);
}
function trend(){
  if(!data?.snapshot)return;
  const history=data?.history||[],cards=data?.snapshot?.cards||[],showHbm=el("trend-mode").value==="hbm";
  const cv=el("trend"), w=cv.clientWidth,h=cv.clientHeight,dpr=window.devicePixelRatio||1;
  cv.width=Math.round(w*dpr);cv.height=Math.round(h*dpr);
  const ctx=cv.getContext("2d");ctx.scale(dpr,dpr);
  const x0=36,x1=w-10,y0=12,y1=h-20;
  const end=data?.received||Date.now()/1000,start=end-range;
  const X=t=>x0+(x1-x0)*(t-start)/range;
  const Y=u=>y1-(y1-y0)*Math.max(0,Math.min(100,u))/100;
  ctx.font="11px monospace";
  for(const u of [0,25,50,75,100]){const y=Y(u);ctx.fillStyle="#acbab9";ctx.fillText(u+"%",0,y+3);ctx.strokeStyle="#354041";ctx.lineWidth=1;ctx.beginPath();ctx.moveTo(x0,y);ctx.lineTo(x1,y);ctx.stroke();}
  const legend=[];
  cards.forEach((c,i)=>{
    const color=palette[i%palette.length],label=node("span"),mark=node("b");mark.style.background=color;label.append(mark,document.createTextNode("NPU "+key(c)));legend.push(label);
    ctx.strokeStyle=color;ctx.fillStyle=color;ctx.lineWidth=2;
    // Keep identical zero readings visible using distinct marker shapes.
    ctx.setLineDash(i%2?[4,3]:[]);ctx.beginPath();
    let prev=null,last=null;
    for(const [stamp,dev] of history){
      if(stamp<start)continue;
      const current=dev.find(v=>key(v)===key(c));
      const amount=showHbm?(numeric(current?.hbm_used_mib)&&current?.hbm_total_mib>0?100*current.hbm_used_mib/current.hbm_total_mib:null):current?.util_pct;
      if(!numeric(amount)){prev=null;continue;}
      const x=X(stamp),y=Y(amount);
      if(prev===null||stamp-prev>Math.max(10,3*data.interval))ctx.moveTo(x,y);else ctx.lineTo(x,y);
      prev=stamp;last=[x,y];
    }
    ctx.stroke();ctx.setLineDash([]);
    if(last){ctx.beginPath();ctx.arc(...last,3+i%2,0,Math.PI*2);ctx.stroke();}
  });
  el("legend").replaceChildren(...legend);
  el("span").textContent=localTime(start)+"  —  "+localTime(end)+" · "+Math.round(range/60)+" 分钟";
}
function rows(id,list,empty,nCols){
  const target=el(id);target.replaceChildren();
  if(!list.length){const tr=node("tr"),td=node("td",empty);td.colSpan=nCols;tr.append(td);target.append(tr);return;}
  for(const values of list){const tr=node("tr");for(const v of values)tr.append(node("td",v??"—"));target.append(tr);}
}
function tables(){
  const snap=data?.snapshot;if(!snap)return;
  const all=snap.processes||[],ctrs=snap.containers||[],v=snap.visibility||{};
  const filter=el("card-filter").value;
  const ps=all.filter(p=>!filter||String(p.card_id)===filter);
  const label=c=>c.name?c.name+" · "+c.id.slice(0,12):c.id.slice(0,12);
  rows("procs",ps.map(p=>[p.card_id+" / "+(p.chip??"—"),p.name,p.task||"未识别",p.pid,p.container_pid,
    numeric(p.memory_mib)?value(p.memory_mib," MiB"):"—",p.container_name || (p.container_id?String(p.container_id).slice(0,12):"无法确定")]),
    snap.error?"进程数据不可用":"当前采样未发现占卡进程",7);
  el("pcount").textContent=ps.length+" 条";
  el("scope").textContent=v.note||"以采集环境可见范围为准";
  el("ccount").textContent=ctrs.length?ctrs.length+" 个可见":"";
  rows("containers",ctrs.map(c=>{
    const attached=all.filter(p=>p.container_id&&p.container_id===c.id);
    return [label(c),c.state||"未知",[...new Set(attached.map(p=>p.card_id))].join(", ")||"—",new Set(attached.map(p=>p.pid)).size];
  }),"本次采样未取得容器列表",4);
}
function systemRows(){
  const src=data?.snapshot?.os_processes||[];
  const q=el("proc-search").value.toLowerCase().trim();
  const states={R:"运行",S:"睡眠",D:"等待 I/O",Z:"僵尸",T:"已暂停",I:"空闲"};
  const keep=src.filter(p=>!q||String(p.pid).includes(q)||(p.name||"").toLowerCase().includes(q)||(p.task||"").toLowerCase().includes(q))
    .sort((a,b)=>(b.cpu_pct??-1)-(a.cpu_pct??-1)||(b.rss_mib??0)-(a.rss_mib??0));
  rows("system",keep.map(p=>[p.pid,p.name,p.task||"—",p.ppid,states[p.state]||p.state,value(p.cpu_pct,"%"),value(p.rss_mib," MiB")]),"没有匹配的进程",7);
  el("scount").textContent=keep.length+" / "+src.length;
}
el("proc-search").oninput=systemRows;
function render(){
  renderFleet();
  status();
  const s=data?.snapshot,server=servers.find(item=>item.id===selectedId);
  el("detail").hidden=!s;
  el("empty").hidden=Boolean(s);
  el("empty").textContent=data?.ended?"这台服务器的采样已结束":data?.error?"这台服务器目前没有可显示的样本":"等待这台服务器的首个样本";
  el("host").textContent=[server?.label,s?.architecture,s?.host].filter(Boolean).join(" / ")||"Ascend · 远程服务器";
  el("poll").textContent=data?.interval?"采样周期 "+data.interval+" 秒":"";
  if(!s){
    el("cards").replaceChildren();el("legend").replaceChildren();
    for(const id of ["procs","containers","system","recent"])el(id).replaceChildren();
    return;
  }
  const cards=s.cards||[],select=el("card-filter"),selected=select.value;
  const ids=[...new Set(cards.map(c=>String(c.id)))];
  if(select.dataset.ids!==ids.join(",")){
    select.replaceChildren(new Option("全部 NPU",""),...ids.map(id=>new Option("NPU "+id,id)));
    select.value=ids.includes(selected)?selected:"";select.dataset.ids=ids.join(",");
  }
  cardTiles(cards);trend();tables();systemRows();
  const recent=[...(data.recent||[])].sort((a,b)=>b.last-a.last||a.card-b.card);
  rows("recent",recent.map(p=>[p.card+" / "+p.pid,p.task||p.name,localTime(p.first),localTime(p.last),gib(p.peak_mib),p.current?"可见":"未见"]),"尚无占卡样本",6);
}
async function refresh(){
  try{
    let response=await fetch(legacy?"/api/status":"/api/fleet",{cache:"no-store"});
    if(!legacy && [404,405].includes(response.status)){
      legacy=true;
      response=await fetch("/api/status",{cache:"no-store"});
    }
    if(!response.ok)throw Error(response.status);
    const body=await response.json();
    const next=legacy?[{id:"single",label:"远程服务器",status:body}]:body.servers;
    if(!Array.isArray(next)||!next.length||next.some(s=>typeof s.id!=="string"||!s.status))throw Error("invalid response");
    servers=next;
    networkError=false;
    let server=servers.find(s=>s.id===selectedId);
    if(!server){manualSelection=false;liveSelection=false;}
    if(!server||(!manualSelection&&!liveSelection)){
      server=servers.find(s=>live(s.status))||server||servers[0];
    }
    selectServer(server.id,false);
  }catch{networkError=true;renderFleet();status();}
  const intervals=servers.map(s=>Number(s.status?.interval)).filter(x=>Number.isFinite(x)&&x>0);
  window.setTimeout(refresh,Math.max(1000,(intervals.length?Math.min(...intervals):2)*1000));
}
document.querySelectorAll("[data-window]").forEach(btn=>btn.onclick=()=>{
  range=Number(btn.dataset.window);
  document.querySelectorAll("[data-window]").forEach(b=>{b.classList.toggle("active",b===btn);b.setAttribute("aria-pressed",String(b===btn));});trend();
});
el("trend-mode").onchange=trend;el("card-filter").onchange=tables;window.addEventListener("resize",trend);refresh();
