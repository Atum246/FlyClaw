#!/usr/bin/env node
const http=require('http'),https=require('https');
const URL=process.env.FLYCLAW_HEALTH||'http://localhost:7862/health',EXT=process.env.NEOCLAW_EXTERNAL_URL||'',KEY=process.env.UPTIMEROBOT_API_KEY||'',INT=parseInt(process.env.SELF_PING_INTERVAL||'300000');
function log(m){console.log(`[⏰] ${m}`)}
function ping(){const u=new URL(URL),c=u.protocol==='https:'?https:http;const r=c.get(URL,{timeout:5000},(s)=>{log(s.statusCode===200?'✅ healthy':`⚠️ ${s.statusCode}`)});r.on('error',e=>log(`❌ ${e.message}`));r.on('timeout',()=>{r.destroy();log('⚠️ timeout')})}
async function main(){log('🪰🦞 FlyClaw Keep-Alive starting...');if(KEY&&EXT){try{const pd=new URLSearchParams({api_key:KEY,format:'json',friendlyName:'FlyClaw Health',url:`${EXT}/health`,type:'1',interval:'300'}).toString();const r=https.request({hostname:'api.uptimerobot.com',path:'/v2/',method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded','Content-Length':Buffer.byteLength(pd)}},(s)=>{let d='';s.on('data',c=>d+=c);s.on('end',()=>{try{const j=JSON.parse(d);if(j.monitor)log(`UptimeRobot: monitor ${j.monitor.id} ✅`)}catch{}})});r.on('error',e=>log(e.message));r.write(pd);r.end()}catch(e){log(e.message)}}if(INT>0)setInterval(ping,INT);log('Ready! 🚀')}
main().catch(e=>{log(e.message);process.exit(1)});
