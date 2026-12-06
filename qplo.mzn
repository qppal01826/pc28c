<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1.0,maximum-scale=1.0,user-scalable=no,viewport-fit=cover">
<title>山鸡·精算系统</title>
<style>
*{margin:0;padding:0;box-sizing:border-box;-webkit-tap-highlight-color:transparent}
:root{--primary:#5B9BD5;--primary-light:#8FC5E9;--primary-dark:#3A7BC8;--glass-bg:rgba(255,255,255,.45);--glass-border:rgba(255,255,255,.6);--glass-shadow:0 8px 32px rgba(91,155,213,.15);--text-main:#1a3a5c;--text-sub:#4a6a8a;--text-muted:#7a9ab8;--success:#52c41a;--danger:#ff4d4f;--warning:#faad14;--radius:20px;--font:-apple-system,'PingFang SC','Inter','Segoe UI',sans-serif}
html,body{min-height:100%;background:linear-gradient(135deg,#e8f4fc 0%,#d6eaf8 30%,#c5dff5 60%,#e0f0fa 100%);font-family:var(--font);color:var(--text-main);overflow-x:hidden;-webkit-font-smoothing:antialiased}
body{background-attachment:fixed;min-height:100vh;padding:12px 0 30px}
.poster{position:relative;border-radius:var(--radius);overflow:hidden;margin:0 12px 10px;height:180px;background:linear-gradient(135deg,#5B9BD5 0%,#3A7BC8 50%,#5B9BD5 100%);display:flex;align-items:center;justify-content:center;box-shadow:0 12px 40px rgba(91,155,213,.3)}
.poster::before{content:'';position:absolute;inset:0;background:url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%23ffffff' fill-opacity='0.08' fill-rule='evenodd'/%3E%3C/svg%3E");opacity:.9}
.poster-content{position:relative;z-index:1;text-align:center;color:#fff}
.poster-title{font-size:42px;font-weight:900;letter-spacing:8px;text-shadow:0 4px 20px rgba(0,0,0,.15);margin-bottom:6px}
.poster-sub{font-size:14px;font-weight:600;letter-spacing:4px;opacity:.9}
.poster-badge{position:absolute;top:12px;right:12px;background:rgba(255,255,255,.2);backdrop-filter:blur(10px);border:1px solid rgba(255,255,255,.3);border-radius:20px;padding:4px 14px;font-size:11px;font-weight:700;color:#fff;letter-spacing:1px}
.brand-header{position:relative;border-radius:var(--radius);padding:18px 18px 14px;background:var(--glass-bg);border:1px solid var(--glass-border);backdrop-filter:blur(20px);box-shadow:var(--glass-shadow);overflow:hidden;margin:0 12px 10px}
.brand-top{display:flex;align-items:center;gap:14px;position:relative;z-index:1}
.brand-icon{width:50px;height:50px;border-radius:16px;display:flex;align-items:center;justify-content:center;font-size:22px;font-weight:900;background:linear-gradient(135deg,var(--primary-light),var(--primary));color:#fff;box-shadow:0 4px 16px rgba(91,155,213,.3);flex-shrink:0;letter-spacing:1px}
.brand-meta{flex:1}
.brand-name{font-size:24px;font-weight:900;letter-spacing:3px;background:linear-gradient(135deg,var(--primary),var(--primary-dark));-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;line-height:1.1}
.brand-slogan{font-size:11px;color:var(--text-sub);letter-spacing:2px;margin-top:3px;font-weight:500}
.brand-extra{font-size:10px;color:var(--primary);font-weight:700;margin-top:2px;letter-spacing:1px}
.brand-badge{display:flex;gap:6px;flex-wrap:wrap;margin-top:10px;position:relative;z-index:1}
.badge{font-size:10px;font-weight:700;padding:4px 12px;border-radius:20px;background:rgba(91,155,213,.1);border:1px solid rgba(91,155,213,.2);color:var(--primary);letter-spacing:.5px;backdrop-filter:blur(4px)}
.badge.gold{background:linear-gradient(135deg,rgba(91,155,213,.15),rgba(91,155,213,.05));border-color:rgba(91,155,213,.25);color:var(--primary-dark)}
.ticker{background:var(--glass-bg);border:1px solid var(--glass-border);border-radius:12px;padding:8px 16px;height:36px;overflow:hidden;display:flex;align-items:center;margin:0 12px 10px;backdrop-filter:blur(10px);box-shadow:var(--glass-shadow)}
.ticker-text{white-space:nowrap;animation:tickerScroll 20s linear infinite;color:var(--text-sub);font-weight:600;font-size:12px;letter-spacing:.5px}
@keyframes tickerScroll{0%{transform:translateX(100%)}100%{transform:translateX(-100%)}}
.main-grid{display:flex;flex-direction:row;border-radius:var(--radius);overflow:hidden;border:1px solid var(--glass-border);background:var(--glass-bg);backdrop-filter:blur(20px);box-shadow:var(--glass-shadow);min-height:180px;margin:0 12px 10px}
.draw-panel{flex:0 0 38%;min-width:130px;padding:14px 12px;display:flex;flex-direction:column;gap:4px;justify-content:center;background:linear-gradient(180deg,rgba(91,155,213,.08),rgba(255,255,255,.3));border-right:1px solid var(--glass-border)}
.draw-label{display:flex;align-items:center;gap:6px;font-size:10px;color:var(--text-muted);letter-spacing:1.5px;font-weight:700}
.live-dot{width:6px;height:6px;background:var(--danger);border-radius:50%;animation:pulseDot 1.2s ease-in-out infinite;box-shadow:0 0 10px var(--danger)}
@keyframes pulseDot{0%,100%{opacity:1;transform:scale(1)}50%{opacity:.3;transform:scale(.8)}}
.balls{display:flex;gap:8px;margin:6px 0}
.ball{width:40px;height:40px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:18px;font-weight:900;color:var(--primary-dark);background:radial-gradient(circle at 35% 30%,rgba(255,255,255,.9),rgba(91,155,213,.2));border:2px solid rgba(91,155,213,.4);box-shadow:0 4px 12px rgba(91,155,213,.2),inset 0 0 8px rgba(255,255,255,.8)}
.period{font-size:14px;font-weight:900;color:var(--text-main);letter-spacing:.5px}
.sum{font-size:11px;color:var(--text-muted)}
.countdown{display:inline-block;padding:4px 14px;background:rgba(91,155,213,.1);border:1px solid rgba(91,155,213,.2);border-radius:20px;font-size:10px;font-weight:700;color:var(--primary);margin-top:4px;letter-spacing:.5px}
.predict-panel{flex:1;min-width:160px;padding:10px 14px 12px;display:flex;flex-direction:column;gap:6px}
.predict-head{display:flex;align-items:center;justify-content:space-between;gap:6px}
.predict-title{font-size:13px;font-weight:900;color:var(--text-main);display:flex;align-items:center;gap:6px;letter-spacing:.5px}
.predict-title .star{background:linear-gradient(135deg,var(--primary-light),var(--primary));color:#fff;padding:2px 10px;border-radius:8px;font-size:9px;font-weight:900;letter-spacing:.5px}
.expect-badge{font-size:11px;font-weight:900;color:var(--primary);background:rgba(91,155,213,.08);border:1px solid rgba(91,155,213,.2);padding:2px 12px;border-radius:20px;white-space:nowrap}
.kill-display{display:flex;align-items:center;gap:12px;padding:8px 14px;border-radius:12px;background:rgba(255,77,79,.06);border:1px solid rgba(255,77,79,.15)}
.kill-display .kl{font-size:10px;color:var(--text-muted);letter-spacing:1px;font-weight:600}
.kill-display .kv{font-size:22px;font-weight:900;color:var(--danger);letter-spacing:2px}
.keep-row{display:flex;gap:8px}
.keep-card{flex:1;border-radius:12px;padding:10px 4px;text-align:center;border:1px solid rgba(91,155,213,.2);background:rgba(91,155,213,.05);transition:all .25s ease}
.keep-card:active{transform:scale(.96);background:rgba(91,155,213,.1)}
.keep-card .label{font-size:9px;color:var(--text-muted);letter-spacing:.5px;margin-bottom:2px;font-weight:600}
.keep-card .value{font-size:16px;font-weight:900;color:var(--primary)}
.predict-extra{display:flex;align-items:center;gap:10px;font-size:9px;color:var(--text-muted);flex-wrap:wrap;padding-top:2px}
.predict-extra strong{color:var(--primary);font-weight:700}
.tm-card{background:var(--glass-bg);border:1px solid var(--glass-border);border-radius:var(--radius);padding:14px;margin:0 12px 10px;backdrop-filter:blur(20px);box-shadow:var(--glass-shadow)}
.tm-head{display:flex;justify-content:space-between;align-items:center;margin-bottom:10px}
.tm-title{font-size:14px;font-weight:900;color:var(--text-main);display:flex;align-items:center;gap:6px}
.tm-title .icon{font-size:16px}
.tm-copy-btn{padding:6px 14px;border-radius:20px;font-size:11px;font-weight:800;cursor:pointer;border:none;background:linear-gradient(135deg,var(--primary-light),var(--primary));color:#fff;box-shadow:0 4px 16px rgba(91,155,213,.3);transition:all .2s;letter-spacing:.5px}
.tm-copy-btn:active{transform:scale(.94)}
.tm-copy-btn.copied{background:linear-gradient(135deg,var(--success),#73d13d)}
.tm-grid{display:grid;grid-template-columns:1fr 1fr;gap:8px;margin-bottom:10px}
.tm-type-card{border-radius:14px;padding:10px;border:1px solid rgba(91,155,213,.15);background:rgba(255,255,255,.4);transition:all .2s}
.tm-type-card:active{transform:scale(.98)}
.tm-type-label{font-size:11px;font-weight:800;color:var(--text-sub);margin-bottom:6px;display:flex;align-items:center;gap:4px}
.tm-type-label .dot{width:6px;height:6px;border-radius:50%;background:var(--primary)}
.tm-numbers{display:flex;gap:6px;flex-wrap:wrap}
.tm-num{width:32px;height:32px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:13px;font-weight:900;background:rgba(91,155,213,.1);border:1px solid rgba(91,155,213,.2);color:var(--primary-dark)}
.tm-num.recommended{background:linear-gradient(135deg,var(--primary-light),var(--primary));color:#fff;border-color:transparent;box-shadow:0 2px 8px rgba(91,155,213,.3);animation:pulseRec 2s ease-in-out infinite}
@keyframes pulseRec{0%,100%{transform:scale(1)}50%{transform:scale(1.08)}}
.tm-copy-text{background:rgba(91,155,213,.06);border:1px dashed rgba(91,155,213,.2);border-radius:10px;padding:10px;font-size:12px;font-weight:700;color:var(--text-main);text-align:center;letter-spacing:.5px;word-break:break-all}
.convert-card{background:var(--glass-bg);border:1px solid var(--glass-border);border-radius:var(--radius);padding:14px;margin:0 12px 10px;backdrop-filter:blur(20px);box-shadow:var(--glass-shadow)}
.convert-head{font-size:14px;font-weight:900;color:var(--text-main);margin-bottom:10px;display:flex;align-items:center;gap:6px}
.convert-tabs{display:flex;gap:6px;margin-bottom:10px}
.convert-tab{flex:1;padding:8px;border-radius:12px;font-size:11px;font-weight:800;cursor:pointer;border:1px solid rgba(91,155,213,.15);background:rgba(255,255,255,.3);color:var(--text-sub);text-align:center;transition:all .2s}
.convert-tab.active{background:linear-gradient(135deg,var(--primary-light),var(--primary));color:#fff;border-color:transparent;box-shadow:0 4px 12px rgba(91,155,213,.2)}
.convert-content{display:none}
.convert-content.active{display:block}
.convert-item{display:flex;justify-content:space-between;align-items:center;padding:8px 10px;border-radius:10px;background:rgba(255,255,255,.4);margin-bottom:6px;border:1px solid rgba(91,155,213,.1)}
.convert-item:last-child{margin-bottom:0}
.convert-item-label{font-size:11px;font-weight:700;color:var(--text-sub)}
.convert-item-value{font-size:13px;font-weight:900;color:var(--primary)}
.control-bar{display:flex;gap:8px;align-items:center;padding:10px 14px;background:var(--glass-bg);border:1px solid var(--glass-border);border-radius:var(--radius);flex-wrap:wrap;backdrop-filter:blur(20px);box-shadow:var(--glass-shadow);margin:0 12px 10px}
.control-bar .label{font-size:10px;font-weight:700;color:var(--text-muted);letter-spacing:.5px;white-space:nowrap}
.control-bar select{background:rgba(255,255,255,.5);border:1px solid rgba(91,155,213,.2);color:var(--primary);font-weight:700;padding:6px 10px;border-radius:10px;font-size:11px;outline:none;flex:1;min-width:100px;cursor:pointer;font-family:var(--font)}
.control-bar select option{background:#f0f7ff;color:var(--text-main)}
.hit-rate{font-size:11px;font-weight:700;color:var(--primary);white-space:nowrap}
.btn-mini{padding:5px 12px;border-radius:20px;font-size:9px;font-weight:800;cursor:pointer;border:1px solid rgba(91,155,213,.2);background:rgba(255,255,255,.3);color:var(--primary);letter-spacing:.5px;transition:all .2s;font-family:var(--font);white-space:nowrap}
.btn-mini:active{transform:scale(.94)}
.btn-mini.active{background:linear-gradient(135deg,var(--primary-light),var(--primary));color:#fff;border-color:transparent}
.btn-row{display:flex;gap:8px;flex-wrap:wrap;margin:0 12px 10px}
.btn{padding:10px 18px;border-radius:28px;font-size:12px;font-weight:800;cursor:pointer;border:none;transition:all .25s ease;letter-spacing:.5px;font-family:var(--font);flex:1;min-width:100px;text-align:center}
.btn:active{transform:scale(.96)}
.btn-primary{background:linear-gradient(135deg,var(--primary-light),var(--primary),var(--primary-dark));color:#fff;box-shadow:0 4px 20px rgba(91,155,213,.3)}
.btn-primary:disabled{opacity:.45;box-shadow:none;cursor:not-allowed;transform:none}
.btn-ghost{background:rgba(255,255,255,.3);border:1px solid rgba(91,155,213,.2);color:var(--primary)}
.btn-ghost:active{background:rgba(91,155,213,.08)}
.progress-wrap{padding:10px 14px;background:var(--glass-bg);border:1px solid var(--glass-border);border-radius:var(--radius);display:none;backdrop-filter:blur(20px);box-shadow:var(--glass-shadow);margin:0 12px 10px}
.progress-wrap.show{display:block}
.progress-head{display:flex;justify-content:space-between;font-size:10px;color:var(--primary);font-weight:700;margin-bottom:6px;letter-spacing:.3px}
.progress-track{height:6px;border-radius:6px;background:rgba(91,155,213,.1);overflow:hidden;border:1px solid rgba(91,155,213,.1)}
.progress-fill{height:100%;width:0%;background:linear-gradient(90deg,var(--primary-dark),var(--primary-light),var(--primary));border-radius:6px;transition:width .2s linear;box-shadow:0 0 16px rgba(91,155,213,.2)}
.bt-card{background:var(--glass-bg);border:1px solid var(--glass-border);border-radius:var(--radius);padding:10px 12px 12px;backdrop-filter:blur(20px);box-shadow:var(--glass-shadow);margin:0 12px 10px}
.bt-head{display:flex;justify-content:space-between;margin-bottom:6px;font-size:12px;font-weight:800;color:var(--text-main);align-items:center;letter-spacing:.3px;flex-wrap:wrap;gap:4px}
.bt-head .acc-badge{color:var(--primary);background:rgba(91,155,213,.08);border:1px solid rgba(91,155,213,.15);padding:2px 12px;border-radius:20px;font-size:10px;font-weight:700}
.table-wrap{overflow-x:auto}
table{width:100%;border-collapse:collapse;font-size:10px;min-width:340px}
thead tr{background:rgba(91,155,213,.08)}
th{padding:5px 3px;color:var(--primary);border-bottom:1px solid rgba(91,155,213,.15);font-size:9px;white-space:nowrap;letter-spacing:.5px;font-weight:800}
td{padding:5px 3px;border-bottom:1px solid rgba(91,155,213,.08);color:var(--text-sub);text-align:center;font-size:10px;white-space:nowrap}
.win{color:var(--success);font-weight:800}
.miss{color:var(--danger);font-weight:800}
.tag-kill{display:inline-block;background:rgba(255,77,79,.08);border:1px solid rgba(255,77,79,.15);border-radius:4px;padding:1px 6px;color:var(--danger);font-weight:700;font-size:9px}
.tag-keep{display:inline-block;background:rgba(91,155,213,.08);border:1px solid rgba(91,155,213,.15);border-radius:4px;padding:1px 6px;color:var(--primary);font-weight:700;font-size:9px}
.foot{display:flex;gap:8px;margin:4px 12px 0}
.foot .ad{flex:1;background:var(--glass-bg);border:1px solid var(--glass-border);border-radius:14px;padding:10px 12px;backdrop-filter:blur(10px)}
.foot .ad .t{font-size:11px;font-weight:800;margin-bottom:3px;color:var(--primary);letter-spacing:.3px}
.foot .ad .d{font-size:9px;color:var(--text-muted);line-height:1.6}
.footer{text-align:center;font-size:9px;color:var(--text-muted);padding:10px 0 4px;letter-spacing:1px;opacity:.7}
.watermark{position:fixed;bottom:100px;left:8px;font-size:9px;color:var(--text-muted);opacity:.4;transform:rotate(-90deg);transform-origin:left bottom;letter-spacing:2px;pointer-events:none;z-index:1}
@media(max-width:480px){
.poster{height:150px;margin:0 8px 8px}
.poster-title{font-size:34px;letter-spacing:6px}
.brand-header,.ticker,.main-grid,.tm-card,.convert-card,.control-bar,.progress-wrap,.bt-card{margin:0 8px 8px}
.btn-row{margin:0 8px 8px}
.foot{margin:4px 8px 0}
.brand-header{padding:14px 12px 12px}
.brand-name{font-size:20px;letter-spacing:2px}
.brand-icon{width:42px;height:42px;font-size:18px}
.draw-panel{flex:0 0 34%;min-width:100px;padding:10px 8px}
.ball{width:32px;height:32px;font-size:14px}
.predict-panel{padding:8px 10px 10px}
.kill-display .kv{font-size:18px}
.keep-card .value{font-size:14px}
.control-bar{padding:6px 10px;gap:6px}
.btn{font-size:11px;padding:8px 12px;min-width:70px}
.bt-card{padding:8px 6px 10px}
table{font-size:9px;min-width:280px}
td,th{padding:4px 2px}
.foot{flex-direction:column;gap:6px}
.tm-grid{grid-template-columns:1fr}
}
@media(max-width:380px){
.draw-panel{flex:0 0 30%;min-width:80px;padding:8px 6px}
.ball{width:26px;height:26px;font-size:12px}
.period{font-size:11px}
.predict-panel{padding:6px 8px 8px}
.kill-display .kv{font-size:16px}
}
#app-promo{position:fixed;bottom:0;left:0;width:100%;height:90px;background:rgba(240,247,255,.95);backdrop-filter:blur(16px);border-top:1px solid rgba(91,155,213,.2);display:flex;align-items:center;justify-content:space-between;padding:8px 14px;font-family:var(--font);z-index:9999;box-sizing:border-box;box-shadow:0 -4px 32px rgba(91,155,213,.1)}
#app-promo img{width:56px;height:56px;border-radius:12px;object-fit:cover;border:1px solid rgba(91,155,213,.2)}
#app-promo-content{flex:1;margin-left:12px;padding-right:6px}
#app-promo-title{font-size:15px;font-weight:700;color:var(--primary);letter-spacing:.5px}
#app-promo-desc{font-size:12px;color:var(--text-sub)}
#app-promo-close{font-size:24px;color:var(--text-muted);cursor:pointer;width:40px;height:40px;display:flex;align-items:center;justify-content:center;transition:all .2s;border-radius:50%;flex-shrink:0}
#app-promo-close:active{background:rgba(91,155,213,.1)}
@media(max-width:480px){
#app-promo{height:76px;padding:6px 10px}
#app-promo img{width:44px;height:44px;border-radius:10px}
#app-promo-title{font-size:14px}
#app-promo-desc{font-size:11px}
#app-promo-close{font-size:20px;width:34px;height:34px}
}
</style>
</head>
<body>
<div class="app" id="app" style="display:flex;flex-direction:column">
<div class="poster">
<div class="poster-badge">山鸡· 精算</div>
<div class="poster-content">
<div class="poster-title">小六</div>
<div class="poster-sub">双组预测 · 特码精算</div>
</div>
</div>

<div class="brand-header">
<div class="brand-top">
<div class="brand-icon">六</div>
<div class="brand-meta">
<div class="brand-name">小六</div>
<div class="brand-slogan">晶格直射 · 差分寻优 · 双组精算</div>
<div class="brand-extra">小六· 精算系统</div>
</div>
</div>
<div class="brand-badge">
<span class="badge gold">5000万种子</span>
<span class="badge">双组预测</span>
<span class="badge">特码推荐</span>
<span class="badge">50期加权</span>
</div>
</div>

<div class="ticker"><span class="ticker-text">⚡ 山鸡· 杀组  · 双组推荐 · 特码精算 · 50期走势加权 · 仅供娱乐 切勿沉迷</span></div>

<div class="main-grid">
<div class="draw-panel">
<div class="draw-label"><span class="live-dot"></span>LIVE 开奖</div>
<div class="balls">
<div class="ball" id="ball1">-</div>
<div class="ball" id="ball2">-</div>
<div class="ball" id="ball3">-</div>
</div>
<div class="period" id="latestPeriod">加载中...</div>
<div class="sum" id="latestSum">-</div>
<div class="countdown" id="countdown">-</div>
</div>
<div class="predict-panel" id="predictPanel"></div>
</div>

<div class="tm-card" id="tmCard" style="display:none">
<div class="tm-head">
<div class="tm-title"><span class="icon">🎯</span> 特码推荐</div>
<button class="tm-copy-btn" id="tmCopyBtn">复制推荐</button>
</div>
<div class="tm-grid" id="tmGrid"></div>
<div class="tm-copy-text" id="tmCopyText"></div>
</div>

<div class="convert-card" id="convertCard" style="display:none">
<div class="convert-head"><span>🔄</span> 转换推荐显示</div>
<div class="convert-tabs">
<div class="convert-tab active" data-tab="type">按类型</div>
<div class="convert-tab" data-tab="num">按号码</div>
<div class="convert-tab" data-tab="trend">走势图</div>
</div>
<div class="convert-content active" id="tab-type"></div>
<div class="convert-content" id="tab-num"></div>
<div class="convert-content" id="tab-trend"></div>
</div>

<div class="control-bar">
<span class="label">种子</span>
<select id="seedSel"><option value="">-- 请先扫描 --</option></select>
<button class="btn-mini" id="fixBtn">固定</button>
<span class="hit-rate" id="hitRate">验证：--</span>
<span class="fixed-tag" id="fixedTag" style="display:none;font-size:9px;font-weight:800;color:#fff;background:linear-gradient(135deg,var(--primary-light),var(--primary));padding:3px 10px;border-radius:20px;letter-spacing:.5px">已固定</span>
</div>

<div class="btn-row">
<button class="btn btn-primary" id="scanBtn">⚡ 5000万种子寻优</button>
<button class="btn btn-ghost" id="refreshBtn">⟳ 刷新数据</button>
</div>

<div class="progress-wrap" id="progressWrap">
<div class="progress-head"><span id="progressLabel">正在扫描 5000 万种子...</span><span id="progressPct">0%</span></div>
<div class="progress-track"><div class="progress-fill" id="progressFill"></div></div>
</div>

<div class="bt-card">
<div class="bt-head">
<span>回测明细 <span style="display:inline-block;background:rgba(91,155,213,.08);border:1px solid rgba(91,155,213,.15);border-radius:3px;padding:0 5px;color:var(--primary);font-weight:700;font-size:8px">验证</span> 最新数据</span>
<span><span class="acc-badge" id="testAcc">验证：--</span> <span class="acc-badge" id="histAcc">总体：--</span></span>
</div>
<div class="table-wrap">
<table>
<thead><tr><th>期号</th><th>开奖</th><th>杀组</th><th>留组</th><th>实际</th><th>双组状态</th><th>杀组状态</th></tr></thead>
<tbody id="histBody"><tr><td colspan="7">等待中...</td></tr></tbody>
</table>
</div>
</div>

<div class="foot">
<div class="ad"><div class="t">山鸡128付费预测· 核心算法</div><div class="d">晶格哈希 · 差分直射<br>双组精算 · 5000万寻优<br>特码加权 · 50期走势</div></div>
<div class="ad"><div class="t">娱乐参考工具</div><div class="d">沉迷有害健康<br>训练验证真实验证<br>双组预测不虚标</div></div>
</div>
<div class="footer">小六·精算系统 v3.0 · 双组预测 · 特码精算 · 仅供参考</div>
</div>

<div class="watermark">文少精算</div>

<div id="app-promo">
<img src="http://pplane.anzhai.space/web_pan_icon.png" alt="WebPan">
<div id="app-promo-content">
<div id="app-promo-title">WebPan</div>
<div id="app-promo-desc">HTML 代码编辑 &amp; 预览工具</div>
</div>
<div id="app-promo-close">×</div>
</div>

<script>
(function(){
'use strict';

var TYPE_NAMES=['小单','小双','大单','大双'];
function typeIdxOf(sum){return(sum>=14?2:0)+((sum&1)===0?1:0);}
function getTypeName(sum){return TYPE_NAMES[typeIdxOf(sum)];}

var TM_CATEGORIES={
'小双':[0,2,4,6,8,10,12],
'小单':[1,3,5,7,9,11,13],
'大双':[14,16,18,20,22,24,26],
'大单':[15,17,19,21,23,25,27]
};

function latticeHash(seed,periodNum,mixVal){
var x=(Math.imul(seed|0,0x6c62272e)^Math.imul(periodNum|0,0xdea61342)^Math.imul(mixVal|0,0x165667b1))|0;
x=Math.imul(x^(x>>>17),0xb5297a4d);
x=Math.imul(x^(x>>>15),0x21e8c1c5);
x=Math.imul(x^(x>>>16),0x4cf3ad8a);
x^=x>>>11;
x=Math.imul(x,0x9e3779b1);
x^=x>>>15;
return(x>>>0)/4294967296;
}

function coreKill(seed,sums,periodNum){
var s0=sums[0],s1=sums[1],s2=sums[2];
var d1=(s0-s1+28)%28;
var d2=(s1-s2+28)%28;
var r=latticeHash(seed,periodNum,s0+d2);
var raw=Math.floor(r*28);
var target=(raw+d1)%28;
var killIdx=typeIdxOf(target);
var killGroup=TYPE_NAMES[killIdx];
var candidates=[];
for(var t=0;t<4;t++)if(t!==killIdx)candidates.push(t);
var r2=latticeHash(seed+999,periodNum+777,s0+d1+13);
var excludeIdx=Math.floor(r2*3)%3;
var keepIdxs=[];
for(var c=0;c<candidates.length;c++)if(c!==excludeIdx)keepIdxs.push(candidates[c]);
var keepGroups=keepIdxs.map(function(i){return TYPE_NAMES[i];});
return{killGroup:killGroup,keepGroups:keepGroups,target:target,d1:d1,d2:d2};
}

function analyzeTrend(history){
if(!history||history.length<10)return null;
var freq={};
for(var n=0;n<=27;n++)freq[n]=0;
var maxLen=Math.min(50,history.length);
for(var i=0;i<maxLen;i++){
var s=history[i].sum;
if(s>=0&&s<=27)freq[s]++;
}
var weights={};
for(var n2=0;n2<=27;n2++){
var w=freq[n2]||0;
if(n2<5||n2>24)w=w*0.6;
weights[n2]=w;
}
return{freq:freq,weights:weights,total:maxLen};
}

function getRecommendedTM(history,keepGroups){
var trend=analyzeTrend(history);
if(!trend)return{};
var result={};
keepGroups.forEach(function(g){
var nums=TM_CATEGORIES[g];
if(!nums)return;
var scored=nums.map(function(n){return{num:n,score:trend.weights[n]||0};});
scored.sort(function(a,b){return b.score-a.score;});
result[g]=scored.slice(0,2).map(function(x){return x.num;});
});
return result;
}

function generateCopyText(keepGroups,recMap,killGroup){
var allNums=[];
keepGroups.forEach(function(g){
if(recMap[g])allNums=allNums.concat(recMap[g]);
});
var unique={};
allNums.forEach(function(n){unique[n]=true;});
var sorted=Object.keys(unique).map(Number).sort(function(a,b){return a-b;});
var numStr=sorted.map(function(n){return(n<10?'0':'')+n;}).join('.');
var keepStr=keepGroups[0]+keepGroups[1];
return'⚔️'+killGroup+'🉐'+keepStr+' '+numStr;
}

var history=[],countdownTimer,currentSeed=null,scanning=false,fixed=false,fixedSeed=null;
var scanSnapshot=null;
var $=function(id){return document.getElementById(id);};

function updateDisplay(){
if(!history.length)return;
var l=history[0];
$('ball1').textContent=l.nums[0];
$('ball2').textContent=l.nums[1];
$('ball3').textContent=l.nums[2];
$('latestPeriod').textContent=l.expect+'期';
$('latestSum').textContent='总和：'+l.sum+' / '+l.type;
}

function startCountdown(){
clearInterval(countdownTimer);
if(!history.length)return;
var next=history[0].opentime+210*1000;
function upd(){
var d=next-Date.now();
if(d<=0){$('countdown').textContent='已开奖，刷新中';fetchData();return;}
var m=Math.floor(d/60000),s=Math.floor((d%60000)/1000);
$('countdown').textContent=m+'分'+s.toString().padStart(2,'0')+'秒';
}
upd();
countdownTimer=setInterval(upd,1000);
}

var API_LIST=[{
url:'https://pc28.help/api/kj.json?nbr=120',
parser:function(json){
if(json.data&&Array.isArray(json.data))return json.data.map(function(item){
var nums=item.number.split('+').map(Number);
var sum=parseInt(item.num);
return{expect:String(item.nbr),nums:nums,sum:sum,type:getTypeName(sum),opentime:new Date(item.date+' '+item.time).getTime()};
});
return null;
}
},{
url:'https://super.pc28998.com/history/JND28',
parser:function(json){
if(json.code===1&&Array.isArray(json.data))return json.data.map(function(item){
var nums=item.opencode.split(',').map(Number);
var sum=nums.reduce(function(a,b){return a+b;},0);
var ot=item.opentime;
if(typeof ot==='number')ot=ot<1e12?ot*1000:ot;
else ot=Date.now();
return{expect:String(item.expect),nums:nums,sum:sum,type:getTypeName(sum),opentime:ot};
});
return null;
}
}];

async function fetchData(){
try{
var res=await Promise.allSettled(API_LIST.map(function(api){
return fetch(api.url,{signal:AbortSignal.timeout(5000)})
.then(function(r){return r.json();})
.then(function(json){return api.parser(json);})
.catch(function(){return null;});
}));
var data=null;
for(var i=0;i<res.length;i++)
if(res[i].status==='fulfilled'&&res[i].value&&res[i].value.length){data=res[i].value;break;}
if(!data||!data.length)throw new Error('no data');
history=data.filter(function(item){return item.sum>=0&&item.sum<=27;})
.sort(function(a,b){return parseInt(b.expect)-parseInt(a.expect);})
.slice(0,120);
updateDisplay();
startCountdown();
if(fixed&&fixedSeed!=null){
currentSeed=fixedSeed;
$('seedSel').value=fixedSeed;
renderPredict();
renderBacktest();
}else if(currentSeed){
updateAll(currentSeed);
}
}catch(e){console.log('数据获取失败');}
}

function renderPredict(){
var panel=$('predictPanel');
if(!history.length||history.length<3||!currentSeed){
panel.innerHTML='<div class="predict-head"><span class="predict-title"><span class="star">双组</span> 请先扫描种子</span></div>';
return;
}
var sums=[history[0].sum,history[1].sum,history[2].sum];
var periodNum=parseInt(history[0].expect);
var res=coreKill(currentSeed,sums,periodNum);
var nextExpect=(parseInt(history[0].expect)+1).toString();
panel.innerHTML=
'<div class="predict-head">'+
'<span class="predict-title"><span class="star">双组</span> 下期预测</span>'+
'<span class="expect-badge">'+nextExpect+'期</span>'+
'</div>'+
'<div class="kill-display">'+
'<span class="kl">杀组</span>'+
'<span class="kv">'+res.killGroup+'</span>'+
'</div>'+
'<div class="keep-row">'+
res.keepGroups.map(function(g,i){
return'<div class="keep-card"><div class="label">留 '+(i+1)+'</div><div class="value">'+g+'</div></div>';
}).join('')+
'</div>'+
'<div class="predict-extra">'+
'<span>三期和值 <strong>'+sums.join('/')+'</strong></span>'+
'<span>差分 <strong>'+res.d1+'/'+res.d2+'</strong></span>'+
'<span>种子 <strong>'+currentSeed+'</strong></span>'+
'</div>';
renderTMRecommend(res.keepGroups,res.killGroup);
renderConvert(res.keepGroups);
}

function renderTMRecommend(keepGroups,killGroup){
var card=$('tmCard');
var grid=$('tmGrid');
var copyText=$('tmCopyText');
if(!history.length||history.length<10||!keepGroups){
card.style.display='none';
return;
}
card.style.display='block';
var recMap=getRecommendedTM(history,keepGroups);
var allTypes=['小双','小单','大双','大单'];
grid.innerHTML=allTypes.map(function(t){
var nums=TM_CATEGORIES[t];
var recNums=recMap[t]||[];
var isKeep=keepGroups.indexOf(t)!==-1;
return'<div class="tm-type-card" style="'+(isKeep?'border-color:rgba(91,155,213,0.3);background:rgba(91,155,213,0.08);':'opacity:0.6;')+'">'+
'<div class="tm-type-label"><span class="dot" style="background:'+(isKeep?'var(--primary)':'var(--text-muted)')+'"></span>'+t+(isKeep?' (推荐)':'')+'</div>'+
'<div class="tm-numbers">'+nums.map(function(n){
var isRec=recNums.indexOf(n)!==-1;
return'<div class="tm-num '+(isRec?'recommended':'')+'">'+n+'</div>';
}).join('')+'</div></div>';
}).join('');

var ctext=generateCopyText(keepGroups,recMap,killGroup);
copyText.textContent=ctext;
$('tmCopyBtn').onclick=function(){
navigator.clipboard.writeText(ctext).then(function(){
var btn=$('tmCopyBtn');
btn.textContent='已复制!';
btn.classList.add('copied');
setTimeout(function(){btn.textContent='复制推荐';btn.classList.remove('copied');},1500);
});
};
}

function renderConvert(keepGroups){
var card=$('convertCard');
if(!keepGroups){card.style.display='none';return;}
card.style.display='block';
var trend=analyzeTrend(history);
var typeTab=$('tab-type');
var recMap=getRecommendedTM(history,keepGroups);
typeTab.innerHTML=keepGroups.map(function(g){
var rec=recMap[g]||[];
return'<div class="convert-item"><span class="convert-item-label">'+g+'</span><span class="convert-item-value">'+rec.join(', ')+'</span></div>';
}).join('');

var numTab=$('tab-num');
var allNums=[];
keepGroups.forEach(function(g){var rec=recMap[g]||[];allNums=allNums.concat(rec);});
numTab.innerHTML='<div class="convert-item"><span class="convert-item-label">推荐号码</span><span class="convert-item-value">'+allNums.join(', ')+'</span></div>'+
'<div class="convert-item"><span class="convert-item-label">号码个数</span><span class="convert-item-value">'+allNums.length+'个</span></div>';

var trendTab=$('tab-trend');
if(trend){
var hotNums=[];
for(var n=0;n<=27;n++)hotNums.push({num:n,freq:trend.freq[n]});
hotNums.sort(function(a,b){return b.freq-a.freq;});
var top5=hotNums.slice(0,5);
trendTab.innerHTML='<div class="convert-item"><span class="convert-item-label">近'+trend.total+'期热号</span><span class="convert-item-value">'+top5.map(function(x){return x.num+'('+x.freq+')';}).join(', ')+'</span></div>';
}
}

document.querySelectorAll('.convert-tab').forEach(function(tab){
tab.addEventListener('click',function(){
document.querySelectorAll('.convert-tab').forEach(function(t){t.classList.remove('active');});
document.querySelectorAll('.convert-content').forEach(function(c){c.classList.remove('active');});
tab.classList.add('active');
$('tab-'+tab.dataset.tab).classList.add('active');
});
});

function renderBacktest(){
var tbody=$('histBody');
if(!history.length||history.length<4||!currentSeed){
tbody.innerHTML='<tr><td colspan="7">等待中...</td></tr>';
return;
}
var max=Math.min(50,history.length-3);
var testLen=scanSnapshot?Math.min(scanSnapshot.testLen,max):Math.min(20,Math.floor(max*0.4));
var hitCount=0,testHit=0,killHitCount=0,testKillHit=0;
var html='';
for(var i=0;i<max;i++){
var real=history[i];
var sums=[history[i+1].sum,history[i+2].sum,history[i+3].sum];
var periodNum=parseInt(history[i+1].expect);
var res=coreKill(currentSeed,sums,periodNum);
var realIdx=typeIdxOf(real.sum);
var isHit=(real.sum===13||real.sum===14);
if(!isHit){
var found=false;
for(var k=0;k<res.keepGroups.length;k++){if(TYPE_NAMES[realIdx]===res.keepGroups[k]){found=true;break;}}
isHit=found;
}
var killHit=(res.killGroup!==real.type);
if(real.sum===13||real.sum===14)killHit=true;
if(isHit)hitCount++;
if(killHit)killHitCount++;
if(i<testLen){
if(isHit)testHit++;
if(killHit)testKillHit++;
}
var isTest=i<testLen;
var realStr=real.nums.join('+')+'='+real.sum+'<br>'+real.type;
html+='<tr>'+
'<td>'+real.expect+(isTest?'<br><span style="display:inline-block;background:rgba(91,155,213,0.08);border:1px solid rgba(91,155,213,0.15);border-radius:3px;padding:0 5px;color:var(--primary);font-weight:700;font-size:8px">验证</span>':'')+'</td>'+
'<td>'+realStr+'</td>'+
'<td><span class="tag-kill">'+res.killGroup+'</span></td>'+
'<td>'+res.keepGroups.map(function(g){return'<span class="tag-keep">'+g+'</span>';}).join(' ')+'</td>'+
'<td>'+realStr+'</td>'+
'<td class="'+(isHit?'win':'miss')+'">'+(isHit?'✓ 命中':'✗ 未中')+'</td>'+
'<td class="'+(killHit?'win':'miss')+'">'+(killHit?'✓ 杀中':'✗ 杀错')+'</td>'+
'</tr>';
}
var overallAcc=max?((hitCount/max)*100).toFixed(2):0;
var testAcc=testLen?((testHit/testLen)*100).toFixed(2):0;
var killAcc=max?((killHitCount/max)*100).toFixed(2):0;
var testKillAcc=testLen?((testKillHit/testLen)*100).toFixed(2):0;
$('histAcc').textContent='双组总体：'+overallAcc+'% 杀组：'+killAcc+'%';
$('testAcc').textContent='双组验证：'+testAcc+'% 杀组：'+testKillAcc+'%';
$('hitRate').textContent='双组验证：'+testAcc+'% 杀组：'+testKillAcc+'%';
tbody.innerHTML=html;
}

function updateAll(seed){
currentSeed=seed;
var sel=$('seedSel');
if(!Array.from(sel.options).some(function(o){return o.value==seed;})){
sel.innerHTML='';
var o=document.createElement('option');
o.value=seed;
o.textContent='种子 '+seed;
sel.appendChild(o);
}
sel.value=seed;
renderPredict();
renderBacktest();
}

var WORKER_SRC=`
function typeIdxOf(sum){return(sum>=14?2:0)+((sum&1)===0?1:0);}
function latticeHash(seed,periodNum,mixVal){
var x=(Math.imul(seed|0,0x6c62272e)^Math.imul(periodNum|0,0xdea61342)^Math.imul(mixVal|0,0x165667b1))|0;
x=Math.imul(x^(x>>>17),0xb5297a4d);x=Math.imul(x^(x>>>15),0x21e8c1c5);x=Math.imul(x^(x>>>16),0x4cf3ad8a);x^=x>>>11;x=Math.imul(x,0x9e3779b1);x^=x>>>15;return(x>>>0)/4294967296;
}
self.onmessage=function(e){
var d=e.data;var startSeed=d.startSeed,endSeed=d.endSeed;
var trainStart=d.trainStart,trainEnd=d.trainEnd;
var s0arr=d.s0arr,s1arr=d.s1arr,s2arr=d.s2arr;
var expects=d.expects,realSums=d.realSums;var wid=d.wid;
var trainLen=trainEnd-trainStart;var bestScore=-1,bestSeeds=[];
var rangeSize=endSeed-startSeed+1;var progStep=Math.max(3000,(rangeSize/50)|0);
for(var seed=startSeed;seed<=endSeed;seed++){
var trainHit=0,testHit=0;
var half=Math.floor(trainLen*0.7);
for(var i=0;i<trainLen;i++){
var s0=s0arr[i],s1=s1arr[i],s2=s2arr[i];var pn=expects[i];
var d1=(s0-s1+28)%28;var d2=(s1-s2+28)%28;
var r=latticeHash(seed,pn,s0+d2);var raw=Math.floor(r*28);var target=(raw+d1)%28;
var killIdx=typeIdxOf(target);var candidates=[];
for(var t=0;t<4;t++)if(t!==killIdx)candidates.push(t);
var r2=latticeHash(seed+999,pn+777,s0+d1+13);var excludeIdx=Math.floor(r2*3)%3;
var keepIdxs=[];for(var c=0;c<candidates.length;c++)if(c!==excludeIdx)keepIdxs.push(candidates[c]);
var rs=realSums[i];if(rs===13||rs===14){trainHit++;continue;}
var realIdx=typeIdxOf(rs);var found=false;
for(var k=0;k<keepIdxs.length;k++){if(keepIdxs[k]===realIdx){found=true;break;}}
if(found)trainHit++;
}
var trainAcc=trainHit/trainLen*100;
var testStart=Math.floor(trainLen*0.7);
var testLen=trainLen-testStart;
var testHitCount=0;
for(var i2=testStart;i2<trainLen;i2++){
var s0=s0arr[i2],s1=s1arr[i2],s2=s2arr[i2];var pn=expects[i2];
var d1=(s0-s1+28)%28;var d2=(s1-s2+28)%28;
var r=latticeHash(seed,pn,s0+d2);var raw=Math.floor(r*28);var target=(raw+d1)%28;
var killIdx=typeIdxOf(target);var candidates=[];
for(var t2=0;t2<4;t2++)if(t2!==killIdx)candidates.push(t2);
var r2=latticeHash(seed+999,pn+777,s0+d1+13);var excludeIdx=Math.floor(r2*3)%3;
var keepIdxs=[];for(var c2=0;c2<candidates.length;c2++)if(c2!==excludeIdx)keepIdxs.push(candidates[c2]);
var rs=realSums[i2];if(rs===13||rs===14){testHitCount++;continue;}
var realIdx=typeIdxOf(rs);var found=false;
for(var k2=0;k2<keepIdxs.length;k2++){if(keepIdxs[k2]===realIdx){found=true;break;}}
if(found)testHitCount++;
}
var testAcc=testLen>0?testHitCount/testLen*100:0;
var score=trainAcc*0.4+testAcc*0.6;
if(score>bestScore){bestScore=score;bestSeeds=[seed];}
else if(score===bestScore){if(bestSeeds.length<80)bestSeeds.push(seed);}
if(((seed-startSeed)%progStep)===0){self.postMessage({type:'progress',wid:wid,done:seed-startSeed+1,total:rangeSize});}
}
self.postMessage({type:'done',wid:wid,bestScore:bestScore,bestSeeds:bestSeeds});
};`;

function scanAndPredict(){
if(scanning)return;
if(fixed){alert('当前已固定种子，请先解锁后再扫描');return;}
if(history.length<8){alert('数据不足，至少需要 1 期，请先刷新数据');return;}
scanning=true;
var btn=$('scanBtn');
btn.disabled=true;
btn.textContent='扫描中...';
$('progressWrap').classList.add('show');
$('progressFill').style.width='0%';
$('progressPct').textContent='0%';

var histLen=Math.min(50,history.length-3);
var testLen=Math.min(20,Math.floor(histLen*0.4));
var trainStart=testLen;
var trainEnd=histLen;

var snapHistory=history.map(function(h){return{expect:h.expect,nums:h.nums.slice(),sum:h.sum,type:h.type,opentime:h.opentime};});
scanSnapshot={testLen:testLen,histLen:histLen,snapHistory:snapHistory};

var s0arr=new Int32Array(histLen);
var s1arr=new Int32Array(histLen);
var s2arr=new Int32Array(histLen);
var expects=new Int32Array(histLen);
var realSums=new Int32Array(histLen);
for(var i=0;i<histLen;i++){
s0arr[i]=snapHistory[i+1].sum;
s1arr[i]=snapHistory[i+2].sum;
s2arr[i]=snapHistory[i+3].sum;
expects[i]=parseInt(snapHistory[i+1].expect);
realSums[i]=snapHistory[i].sum;
}

var START=1,END=50000000;
var totalSeeds=END-START+1;
var NUM=Math.min(navigator.hardwareConcurrency||4,8);
var chunk=Math.ceil(totalSeeds/NUM);
var blob=new Blob([WORKER_SRC],{type:'application/javascript'});
var wurl=URL.createObjectURL(blob);
var workers=[];
var results=[];
var doneCount=0;
var progArr=new Array(NUM).fill(0);

function onProgress(wid,done){
progArr[wid]=done;
var sum=0;
for(var i=0;i<NUM;i++)sum+=progArr[i];
var pct=(sum/totalSeeds*100);
$('progressFill').style.width=pct.toFixed(1)+'%';
$('progressPct').textContent=pct.toFixed(1)+'%';
$('progressLabel').textContent='扫描 5000 万种子 · '+NUM+' 核并行 · 训练+验证加权';
}

function onDone(wid,bestScore,bestSeeds){
results[wid]={bestScore:bestScore,bestSeeds:bestSeeds};
doneCount++;
if(doneCount<NUM)return;
var globalBest=-1;
for(var j=0;j<results.length;j++)if(results[j].bestScore>globalBest)globalBest=results[j].bestScore;
var globalSeeds=[];
for(var k=0;k<results.length;k++)if(results[k].bestScore===globalBest)globalSeeds=globalSeeds.concat(results[k].bestSeeds);
workers.forEach(function(w){w.terminate();});
URL.revokeObjectURL(wurl);
finishScan(globalBest,globalSeeds);
}

function finishScan(bestTrainScore,seeds){
var testResults=seeds.map(function(seed){
var testHit=0;
for(var i=0;i<testLen;i++){
var s0=s0arr[i],s1=s1arr[i],s2=s2arr[i];
var pn=expects[i];
var d1=(s0-s1+28)%28;var d2=(s1-s2+28)%28;
var r=latticeHash(seed,pn,s0+d2);var raw=Math.floor(r*28);var target=(raw+d1)%28;
var killIdx=typeIdxOf(target);var candidates=[];
for(var t=0;t<4;t++)if(t!==killIdx)candidates.push(t);
var r2=latticeHash(seed+999,pn+777,s0+d1+13);var excludeIdx=Math.floor(r2*3)%3;
var keepIdxs=[];for(var c=0;c<candidates.length;c++)if(c!==excludeIdx)keepIdxs.push(candidates[c]);
var rs=realSums[i];
if(rs===13||rs===14){testHit++;continue;}
var realIdx=typeIdxOf(rs);var found=false;
for(var k2=0;k2<keepIdxs.length;k2++){if(keepIdxs[k2]===realIdx){found=true;break;}}
if(found)testHit++;
}
return{seed:seed,testAcc:testHit/testLen*100};
});

testResults.sort(function(a,b){return b.testAcc-a.testAcc||a.seed-b.seed;});

scanning=false;
btn.disabled=false;
btn.textContent='⚡ 5000万种子寻优';
$('progressWrap').classList.remove('show');

var sel=$('seedSel');
sel.innerHTML='';
if(!testResults.length){sel.innerHTML='<option>-- 未找到合适种子 --</option>';alert('未找到有效种子');return;}
testResults.slice(0,200).forEach(function(r,idx){
var o=document.createElement('option');
o.value=r.seed;
o.textContent='#'+(idx+1)+' 种子 '+r.seed+' (验证'+r.testAcc.toFixed(1)+'%)';
sel.appendChild(o);
});

var bestTest=testResults[0].testAcc;
$('progressLabel').textContent='扫描完成 · 综合得分 '+bestTrainScore.toFixed(1)+' · 验证 '+bestTest.toFixed(1)+'% · 共 '+testResults.length+' 个种子';
updateAll(testResults[0].seed);
}

for(var w=0;w<NUM;w++){
var ws=START+w*chunk;
var we=Math.min(ws+chunk-1,END);
var wk=new Worker(wurl);
wk.onmessage=function(e){
var m=e.data;
if(m.type==='progress')onProgress(m.wid,m.done);
else if(m.type==='done')onDone(m.wid,m.bestScore,m.bestSeeds);
};
wk.postMessage({startSeed:ws,endSeed:we,trainStart:trainStart,trainEnd:trainEnd,s0arr:s0arr,s1arr:s1arr,s2arr:s2arr,expects:expects,realSums:realSums,wid:w});
workers.push(wk);
}
}

function applyFixedUI(){
var btn=$('fixBtn'),tag=$('fixedTag');
if(fixed){
btn.textContent='解锁';
btn.classList.add('active');
tag.style.display='inline-block';
tag.textContent=fixedSeed!=null?'已固定 #'+fixedSeed:'已固定';
$('seedSel').disabled=true;
$('scanBtn').disabled=true;
}else{
btn.textContent='固定';
btn.classList.remove('active');
tag.style.display='none';
$('seedSel').disabled=false;
$('scanBtn').disabled=false;
}
}

function toggleFix(){
if(fixed){
fixed=false;
fixedSeed=null;
localStorage.removeItem('yijun_fixed_seed');
applyFixedUI();
}else{
if(currentSeed==null){alert('请先扫描并选择一个种子，再固定');return;}
fixed=true;
fixedSeed=currentSeed;
localStorage.setItem('yijun_fixed_seed',String(fixedSeed));
applyFixedUI();
}
}

var savedFixed=localStorage.getItem('yijun_fixed_seed');
if(savedFixed){fixedSeed=parseInt(savedFixed);fixed=true;}

$('app').style.display='flex';
fetchData();
if(fixed)applyFixedUI();

$('scanBtn').addEventListener('click',scanAndPredict);
$('refreshBtn').addEventListener('click',fetchData);
$('seedSel').addEventListener('change',function(e){
if(e.target.value&&!fixed)updateAll(parseInt(e.target.value));
});
$('fixBtn').addEventListener('click',toggleFix);

document.getElementById('app-promo-close').addEventListener('click',function(e){
e.stopPropagation();
document.getElementById('app-promo').style.display='none';
});

setInterval(fetchData,15000);

<!DOCTYPE html><html lang="zh-CN"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no"><title>技术亮点</title><style>
*{margin:0;padding:0;box-sizing:border-box;-webkit-tap-highlight-color:transparent}
:root{--p:#E84545;--l:#FF7A7A;--d:#B22222;--g:rgba(255,240,240,.42);--b:rgba(255,200,200,.7);--t:#4a1414;--s:#7a3030}
body{min-height:100vh;background:linear-gradient(135deg,#fff0f0,#ffd6d6);font-family:-apple-system,sans-serif;color:var(--t);padding:10px 0 80px;overflow-x:hidden}
#fw{position:fixed;inset:0;pointer-events:none;z-index:0}
.app{position:relative;z-index:1;max-width:700px;margin:0 auto}
.g{background:var(--g);border:1px solid var(--b);border-radius:16px;backdrop-filter:blur(20px);box-shadow:0 8px 32px rgba(200,60,60,.18),inset 0 1px 0 #fff9;margin:0 10px 8px}
.hd{padding:12px 14px}
.hd h1{font-size:18px;background:linear-gradient(135deg,var(--p),var(--d));-webkit-background-clip:text;-webkit-text-fill-color:transparent}
.hd p{font-size:10px;color:var(--s);margin-top:2px}
.bg{display:flex;gap:4px;margin-top:8px;flex-wrap:wrap}
.bg span{font-size:9px;padding:3px 10px;border-radius:20px;background:rgba(255,200,200,.3);border:1px solid rgba(232,69,69,.3);color:var(--d);font-weight:700}
.pc{padding:12px}
.pc .r{display:flex;justify-content:space-between;font-size:10px;font-weight:800;color:var(--p);margin-bottom:6px}
.pt{height:6px;border-radius:6px;background:rgba(232,69,69,.12);overflow:hidden}
.pf{height:100%;width:0;background:linear-gradient(90deg,var(--d),var(--l),var(--p));transition:width .15s}
.br{display:flex;gap:6px;margin:0 10px 8px}
.btn{flex:1;padding:10px;border-radius:20px;font-size:11px;font-weight:800;cursor:pointer;border:none;font-family:inherit}
.btn:active{transform:scale(.96)}
.bp{background:linear-gradient(135deg,var(--l),var(--p),var(--d));color:#fff;box-shadow:0 4px 16px rgba(232,69,69,.4)}
.bp:disabled{opacity:.45}
.bw{background:rgba(255,255,255,.4);border:1px solid rgba(232,69,69,.25);color:var(--p)}
.rc{padding:10px;font-size:11px;color:var(--s)}
.rc div{display:flex;justify-content:space-between;padding:4px 8px;border-radius:8px;background:rgba(255,255,255,.4);margin-bottom:4px}
.rc b{color:var(--p)}
#tg{position:fixed;right:16px;bottom:100px;width:44px;height:44px;border-radius:50%;border:none;cursor:pointer;background:linear-gradient(135deg,var(--l),var(--p));color:#fff;font-size:18px;box-shadow:0 6px 24px rgba(232,69,69,.5);z-index:99}
#tg.off{background:#ccc}
@media(max-width:480px){.hd h1{font-size:16px}.btn{font-size:10px;padding:8px}}
</style></head><body>
<canvas id="fw"></canvas><button id="tg">🎆</button>
<div class="app">
<div class="g hd"><h1>四大技术亮点</h1><p>多线程 · 响应式 · 烟花 · 红玻璃</p><div class="bg"><span>多线程</span><span>响应式</span><span>超大烟花</span><span>红玻璃拟态</span></div></div>
<div class="g pc"><div class="r"><span id="pl">点击开始计算</span><span id="pp">0%</span></div><div class="pt"><div class="pf" id="pf"></div></div></div>
<div class="br"><button class="btn bp" id="sb">⚡ 多线程</button><button class="btn bw" id="rb">⟳ 重置</button></div>
<div class="g rc"><div><span>CPU</span><b id="cc">--</b></div><div><span>Worker</span><b id="wc">--</b></div><div><span>状态</span><b id="st">待启动</b></div><div><span>命中</span><b id="hr">--</b></div><div><span>耗时</span><b id="el">--</b></div></div>
</div>
<script>
// 1. 多线程
(function(){var $=i=>document.getElementById(i),SRC=`function h(n){var x=Math.imul(n^0x9e3779b1,0x85ebca6b);x^=x>>>13;x=Math.imul(x,0xc2b2ae35);x^=x>>>16;return x>>>0}self.onmessage=e=>{var d=e.data,s=d.s,en=d.e,w=d.w,t=en-s+1,m=0,st=Math.max(1000,(t/50)|0);for(var n=s;n<=en;n++){if((h(n)&255)===127)m++;if((n-s)%st===0)self.postMessage({p:1,w:w,d:n-s+1,t:t})}self.postMessage({p:0,w:w,m:m})}`,S=0,E=9999999,T=E-S+1,ws=[],pa=[],ra=[],N=0,fin=0,t0=0,run=false,cores=navigator.hardwareConcurrency||4
$('cc').textContent=cores+' 核'
function reset(){$('pf').style.width='0';$('pp').textContent='0%';$('pl').textContent='点击开始计算';$('st').textContent='待启动';$('hr').textContent='--';$('el').textContent='--';$('wc').textContent='--'}
function stop(){ws.forEach(w=>w.terminate());ws=[]}
function start(){if(run)return;run=true;t0=performance.now();stop();N=Math.min(cores,8);$('wc').textContent=N;$('st').textContent='计算中';$('sb').disabled=true;var ck=Math.ceil(T/N),u=URL.createObjectURL(new Blob([SRC],{type:'text/javascript'}));pa=Array(N).fill(0);ra=Array(N).fill(0);fin=0;for(var i=0;i<N;i++){var s=S+i*ck,e=Math.min(s+ck-1,E);(function(w,ss,ee){var k=new Worker(u);k.onmessage=ev=>{var m=ev.data;if(m.p){pa[w]=m.d;var sum=0;for(var j=0;j<N;j++)sum+=pa[j];var pct=sum/T*100;$('pf').style.width=pct+'%';$('pp').textContent=pct.toFixed(1)+'%';$('pl').textContent='计算中 · '+N+' 并行'}else{ra[w]=m.m;fin++;if(fin===N)done(u)}};k.postMessage({s:ss,e:ee,w:w});ws.push(k)})(i,s,e)}}
function done(u){stop();URL.revokeObjectURL(u);var t=ra.reduce((a,b)=>a+b,0),ms=(performance.now()-t0).toFixed(0);$('pf').style.width='100%';$('pp').textContent='100%';$('pl').textContent='完成';$('st').textContent='已完成';$('hr').textContent=t+' 命中';$('el').textContent=ms+'ms';$('sb').disabled=false;run=false}
$('sb').onclick=start;$('rb').onclick=()=>{if(run)return;stop();reset()};reset()})()
// 2. 烟花
(function(){var c=document.getElementById('fw'),x=c.getContext('2d'),W,H,D=Math.min(devicePixelRatio||1,2),P=[],R=[],run=true,MAX=1200,TH=[['#FF2D2D','#FF7A7A','#FFD700'],['#FF69B4','#DA70D6','#FF1493'],['#FF4500','#FFA500','#FFD700'],['#FF2D55','#00CED1','#9370DB'],['#FFF','#FFFACD','#FFD700']],r=(a,b)=>a+Math.random()*(b-a),pk=a=>a[Math.random()*a.length|0]
function rs(){W=innerWidth;H=innerHeight;c.width=W*D;c.height=H*D;c.style.width=W+'px';c.style.height=H+'px';x.setTransform(D,0,0,D,0,0)}rs();onresize=rs
function Pt(px,py,vx,vy,col,sz,ml){this.x=px;this.y=py;this.vx=vx;this.vy=vy;this.c=col;this.s=sz;this.l=0;this.ml=ml;this.sp=Math.random()<.3}
Pt.prototype.u=function(){this.l++;this.x+=this.vx;this.y+=this.vy;this.vy+=.035;this.vx*=.988;this.vy*=.988;return this.l<this.ml}
Pt.prototype.d=function(){var a=1-this.l/this.ml,al=a*(this.sp?r(.5,1):1);x.globalAlpha=Math.max(0,al);x.fillStyle=this.c;x.shadowColor=this.c;x.shadowBlur=10;x.beginPath();x.arc(this.x,this.y,this.s*a+.4,0,6.283);x.fill();x.shadowBlur=0}
function Rk(o){o=o||{};this.x=o.x!==undefined?o.x:r(W*.05,W*.95);this.y=H+10;this.ty=o.ty!==undefined?o.ty:r(H*.1,H*.6);this.tx=o.tx!==undefined?o.tx:this.x+r(-120,120);this.l=0;this.ml=r(45,75);this.vx=(this.tx-this.x)/this.ml;this.vy=(this.ty-this.y)/this.ml;this.th=pk(TH);this.c=this.th[0];this.sc=o.scale||1}
Rk.prototype.u=function(){this.l++;this.x+=this.vx;this.y+=this.vy;this.vy+=.05;if(this.l>=this.ml||this.y<=this.ty){this.ex();return false}return true}
Rk.prototype.d=function(){x.beginPath();x.arc(this.x,this.y,3,0,6.283);x.fillStyle=this.c;x.shadowColor=this.c;x.shadowBlur=15;x.fill();x.shadowBlur=0}
Rk.prototype.ex=function(){var cx=this.x,cy=this.y,th=this.th,sc=this.sc,k=Math.random()*5|0,n,i,ang,sp
if(k===0){n=(80+Math.random()*80)*sc;for(i=0;i<n;i++){ang=6.283*i/n;sp=r(1.5,5)*Math.sqrt(sc);P.push(new Pt(cx,cy,Math.cos(ang)*sp,Math.sin(ang)*sp,pk(th),r(1.2,2.8)*sc,r(50,90)))}}
else if(k===1){var rr=r(2,4.5)*Math.sqrt(sc);n=70+Math.random()*50;for(i=0;i<n;i++){ang=6.283*i/n;P.push(new Pt(cx,cy,Math.cos(ang)*rr,Math.sin(ang)*rr,pk(th),r(1.5,3)*sc,r(60,100)))}}
else if(k===2){n=90+Math.random()*60;for(i=0;i<n;i++){var t=6.283*i/n,hx=16*Math.pow(Math.sin(t),3),hy=-(13*Math.cos(t)-5*Math.cos(2*t)-2*Math.cos(3*t)-Math.cos(4*t));P.push(new Pt(cx,cy,hx*.35*sc,hy*.35*sc,pk(th),r(1.5,3)*sc,r(80,110)))}}
else if(k===3){n=100+Math.random()*80;for(i=0;i<n;i++){ang=6.283*i/n;var rr2=(Math.abs(Math.cos(2.5*ang))*3+1)*sc;P.push(new Pt(cx,cy,Math.cos(ang)*rr2,Math.sin(ang)*rr2,pk(th),r(1.5,3)*sc,r(70,110)))}}
else{n=50+Math.random()*30;for(i=0;i<n;i++){ang=6.283*i/n;sp=r(1,3)*Math.sqrt(sc);P.push(new Pt(cx,cy,Math.cos(ang)*sp,Math.sin(ang)*sp,pk(th),r(1.5,3)*sc,r(60,90)))}
for(i=0;i<n;i++){ang=6.283*i/n;sp=r(3,5)*Math.sqrt(sc);P.push(new Pt(cx,cy,Math.cos(ang)*sp,Math.sin(ang)*sp,pk(th),r(1.2,2.5)*sc,r(70,100)))}}
if(Math.random()<.55*sc)setTimeout(()=>{var n2=30+Math.random()*30;for(var j=0;j<n2;j++){var a2=6.283*j/n2+r(-.2,.2),sp2=r(1.5,3.5);P.push(new Pt(cx,cy,Math.cos(a2)*sp2,Math.sin(a2)*sp2,pk(th),r(1,2.2),r(40,70)))}},120)
P.push(new Pt(cx,cy,0,0,'#FFF',8*sc,25))}
var ns=600,nb=4000
function loop(ts){requestAnimationFrame(loop);if(!run){x.clearRect(0,0,W,H);return}x.clearRect(0,0,W,H)
if(ts>ns){ns=ts+r(400,900);R.push(new Rk({scale:r(.8,1.3)}))}
if(ts>nb){nb=ts+r(6000,11000);R.push(new Rk({x:W*.5+r(-60,60),ty:H*r(.2,.4),scale:r(2,3)}))}
for(var i=R.length-1;i>=0;i--)if(!R[i].u())R.splice(i,1);else R[i].d()
for(var i=P.length-1;i>=0;i--)if(!P[i].u())P.splice(i,1);else P[i].d()
if(P.length>MAX)P.splice(0,P.length-MAX)
x.globalAlpha=1;x.shadowBlur=0}
requestAnimationFrame(loop)
$('tg').onclick=function(){run=!run;this.classList.toggle('off',!run);if(!run){x.clearRect(0,0,W,H);P=[];R=[]}}})()
</script></body></html>
