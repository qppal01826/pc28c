<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no, viewport-fit=cover">
    <title>山鸡·序列映射 | 区间结合双组版</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; -webkit-tap-highlight-color: transparent; }
        :root {
            --bg-primary: #F2F2F7;
            --bg-surface: #FFFFFF;
            --text-primary: #1F1F1F;
            --text-secondary: #666666;
            --text-tertiary: #999999;
            --accent: #007AFF;
            --accent-gradient: linear-gradient(135deg, #007AFF, #0A84FF);
            --success: #34C759;
            --error: #FF3B30;
            --purple: #BF5AF2;
            --radius-2xl: 24px;
            --radius-full: 999px;
            --shadow-md: 0 4px 12px rgba(0,0,0,0.06);
            --shadow-lg: 0 8px 24px rgba(0,0,0,0.08);
        }
        [data-theme="dark"] {
            --bg-primary: #000000;
            --bg-surface: #1C1C1E;
            --text-primary: #FFFFFF;
            --text-secondary: #98989D;
            --text-tertiary: #636666;
        }
        body {
            background: var(--bg-primary);
            font-family: -apple-system, 'SF Pro Display', 'SF Pro Rounded', sans-serif;
            min-height: 100vh;
            padding: 16px 14px 30px;
            color: var(--text-primary);
        }
        .main-container { max-width: 560px; margin: 0 auto; }
        .nav-bar {
            display: flex; align-items: center; justify-content: space-between;
            margin-bottom: 14px; padding: 12px 16px;
            background: var(--bg-surface); border-radius: var(--radius-2xl); box-shadow: var(--shadow-md);
        }
        .nav-logo { display: flex; align-items: center; gap: 10px; }
        .logo-icon {
            width: 40px; height: 40px; background: var(--accent-gradient); border-radius: 20px;
            display: flex; align-items: center; justify-content: center; font-size: 22px;
        }
        .logo-text h1 { font-size: 22px; font-weight: 800; }
        .logo-text p { font-size: 12px; color: var(--text-secondary); }
        .nav-btn {
            background: var(--bg-primary); border: 1px solid #E5E5EA; width: 40px; height: 40px;
            border-radius: 20px; font-size: 18px; cursor: pointer;
        }
        .status-card {
            background: var(--bg-surface); border-radius: var(--radius-2xl); padding: 14px 16px;
            margin-bottom: 14px; box-shadow: var(--shadow-md); display: flex; justify-content: flex-start; gap: 18px; flex-wrap: wrap;
        }
        .status-item { text-align: left; }
        .status-label { font-size: 11px; color: var(--text-secondary); margin-bottom: 4px; }
        .status-value { font-size: 14px; font-weight: 700; color: var(--accent); }
        .hero-card, .predict-card, .history-card, .rank-card {
            background: var(--bg-surface); border-radius: var(--radius-2xl); padding: 20px;
            margin-bottom: 16px; box-shadow: var(--shadow-lg);
        }
        .hero-header, .card-header {
            display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;
        }
        .hero-live {
            background: rgba(255,59,48,0.12); padding: 4px 10px; border-radius: 20px;
            font-size: 11px; font-weight: 600; color: var(--error);
        }
        .hero-balls { display: flex; justify-content: flex-start; gap: 12px; margin-bottom: 16px; }
        .ball {
            width: 60px; height: 60px; background: #F2F2F7; border-radius: 50%;
            display: flex; align-items: center; justify-content: center; font-size: 26px; font-weight: 800;
            color: #1c1c1e; box-shadow: 0 4px 10px rgba(0,0,0,0.08); border: 1px solid #E5E5EA;
        }
        [data-theme="dark"] .ball { background: #3a3a3c; color: white; }
        .period { font-size: 24px; font-weight: 800; color: var(--accent); margin-bottom: 6px; }
        .sum { font-size: 13px; color: var(--text-secondary); }
        .countdown {
            margin-top: 14px; padding: 8px 12px; background: rgba(0,122,255,0.08);
            border-radius: var(--radius-full); font-weight: 600; color: var(--accent); display: inline-block; font-size: 13px;
        }
        .kill-section {
            background: rgba(0,122,255,0.08); border-radius: 16px; padding: 16px;
            margin-bottom: 14px; border: 1px solid rgba(0,122,255,0.15);
        }
        .kill-value { font-size: 36px; font-weight: 800; color: var(--accent); }
        .rec-section { display: flex; gap: 12px; margin-bottom: 14px; }
        .rec-item {
            flex: 1; background: rgba(52,199,89,0.08); border-radius: 16px; padding: 14px;
            border: 1px solid rgba(52,199,89,0.15);
        }
        .rec-label { font-size: 11px; color: var(--text-tertiary); margin-bottom: 6px; }
        .rec-value { font-size: 24px; font-weight: 800; color: var(--success); }
        .table-wrapper { overflow-x: auto; }
        table { width: 100%; border-collapse: collapse; font-size: 12px; }
        th {
            background: var(--bg-primary); padding: 10px 6px; font-weight: 600; color: var(--text-secondary);
            border-bottom: 1px solid #E5E5EA; text-align: left; position: sticky; top: 0;
        }
        td { padding: 8px 6px; border-bottom: 1px solid #F2F2F7; text-align: left; }
        .correct { color: var(--purple); font-weight: 700; }
        .wrong { color: var(--error); font-weight: 600; }
        .btn-generate {
            background: var(--accent-gradient); border: none; padding: 10px 20px; border-radius: 30px;
            font-size: 15px; font-weight: 700; color: white; cursor: pointer; transition: 0.2s;
        }
        .btn-generate:disabled { opacity: 0.6; cursor: not-allowed; }
        .rank-badge {
            display: inline-block; width: 22px; height: 22px; line-height: 22px; text-align: center;
            border-radius: 50%; font-size: 11px; font-weight: 700; color: white; background: #E5E5EA;
        }
        .rank-badge.top1 { background: linear-gradient(135deg, #FFD700, #FFB800); }
        .rank-badge.top2 { background: linear-gradient(135deg, #E0E0E0, #BDBDBD); }
        .rank-badge.top3 { background: linear-gradient(135deg, #D4A574, #B87333); }
        .rank-stats { font-size: 11px; color: var(--text-tertiary); }
        .rank-tbl-wrap { max-height: 380px; overflow-y: auto; }
        .selected-row { background: rgba(0,122,255,0.06); }
        .selected-tag {
            display: inline-block; padding: 2px 8px; border-radius: 10px; background: var(--accent);
            color: white; font-size: 10px; font-weight: 600;
        }
        .rank-progress { height: 4px; background: #E5E5EA; border-radius: 2px; margin-bottom: 12px; overflow: hidden; }
        .rank-progress-bar { height: 100%; width: 0%; background: var(--accent-gradient); transition: width 0.2s; }
        .footer { text-align: left; padding: 14px; font-size: 11px; color: var(--text-tertiary); }
    </style>
</head>
<body>
<div class="main-container">
    <div class="nav-bar">
        <div class="nav-logo">
            <div class="logo-icon">雨</div>
            <div class="logo-text">
                <h1>山鸡·序列映射</h1>
                <p>9533333进群领取最新预测</p>
            </div>
        </div>
        <button class="nav-btn" id="themeBtn">🌓</button>
    </div>
    <div class="status-card">
        <div class="status-item"><div class="status-label">选用区间</div><div class="status-value" id="currentRange">--</div></div>
        <div class="status-item"><div class="status-label">选用种子</div><div class="status-value" id="currentSeed">--</div></div>
        <div class="status-item"><div class="status-label">27期命中率</div><div class="status-value" id="currentAccuracy">--</div></div>
        <div class="status-item"><div class="status-label">规则A/B</div><div class="status-value" id="ruleAB">--</div></div>
    </div>
    <div class="hero-card">
        <div class="hero-header"><span>🎲 最新开奖</span><span class="hero-live">● LIVE</span></div>
        <div class="hero-balls"><div class="ball"><span id="num1">--</span></div><div class="ball"><span id="num2">--</span></div><div class="ball"><span id="num3">--</span></div></div>
        <div class="period" id="latestPeriod">----期</div>
        <div class="sum" id="latestSum">和值：-- / --</div>
        <div class="countdown" id="countdown">加载中...</div>
    </div>
    <div class="rank-card">
        <div class="card-header">
            <span>🏆 命中率排行榜</span>
            <span class="rank-stats" id="rankStats">等待计算...</span>
        </div>
        <div class="rank-progress"><div class="rank-progress-bar" id="rankProgressBar"></div></div>
        <div class="rank-tbl-wrap">
            <table>
                <thead>
                    <tr><th>排名</th><th>区间范围</th><th>种子ID</th><th>本期双组</th><th>27期命中率</th><th>50期命中率</th><th>状态</th></tr>
                </thead>
                <tbody id="rankBody">
                    <tr><td colspan="7" style="text-align:center;">数据加载完成后自动计算</td></tr>
                </tbody>
            </table>
        </div>
    </div>
    <div class="predict-card">
        <div class="card-header"><h3>🔮 下期预测</h3><button class="btn-generate" id="generateBtn">✨ 生成分析</button></div>
        <div class="kill-section"><div class="kill-label">📌 杀组</div><div class="kill-value" id="killValue">--</div></div>
        <div class="rec-section">
            <div class="rec-item"><div class="rec-label">📌 双组推荐</div><div class="rec-value" id="rec1">--</div></div>
            <div class="rec-item"><div class="rec-label">📌 特码</div><div class="rec-value" id="rec2">--</div></div>
        </div>
    </div>
    <div class="history-card">
        <div class="card-header">
            <span class="history-title">📊 27期历史回测</span>
            <div class="history-accuracy" id="backtestAccuracy">回测命中率：<span>--</span></div>
        </div>
        <div class="table-wrapper">
            <table class="history-table">
                <thead><tr><th>期号</th><th>开奖结果</th><th>预测双组</th><th>命中状态</th></tr></thead>
                <tbody id="backtestBody"><tr><td colspan="4" style="text-align:center;">数据加载完成后自动回测</td></tr></tbody>
            </table>
        </div>
    </div>
    <div class="footer">下雨·序列映射 </div>
</div>
<script>
(function() {
    "use strict";
    const SEQUENCES = [ new Set([0,3,6,9,12,15,18,21,24,27]), new Set([1,4,7,10,13,16,19,22,25]), new Set([2,5,8,11,14,17,20,23,26]) ];
    const COMBINATION_RULES = {
        same: {'小双':['小双','大双','大单'],'小单':['小单','大单','大双'],'大双':['大双','小双','小单'],'大单':['大单','小单','小双']},
        diff: {'小双':['小双','小单','大单'],'小单':['小单','小双','大双'],'大双':['大双','大单','小单'],'大单':['大单','大双','小双']}
    };
    const MIN_HIT_RATE = 0.55;
    const TOTAL_COUNT = 100000;
    const RANGE_SPAN = 0.35;
    const TOP_KEEP = 20;
    const TEST_PERIODS_27 = 27;
    const TEST_PERIODS_50 = 50;
    const CHUNK_SIZE = 2000;
    const API_URL = 'https://super.pc28998.com/history/JND28';
    let lotteryHistory = [], latestData = null, lastCalcPeriod = '', isCalculating = false, topRankList = [], selectedConfig = null, countdownInterval = null;
    const $ = id => document.getElementById(id);
    const safeText = (id, t) => { const e = $(id); if (e) e.textContent = t; };
    function mulberry32(seed) {
        let v = seed | 0;
        return () => {
            v = (v + 0x6D2B79F5) | 0;
            let t = Math.imul(v ^ v >>> 15, v | 1);
            t ^= t + Math.imul(t ^ t >>> 7, t | 61);
            return ((t ^ t >>> 14) >>> 0) / 4294967296;
        };
    }
    function getType(sum) { const big = sum >= 14; const even = sum % 2 === 0; return (big ? '大' : '小') + (even ? '双' : '单'); }
    function isSameSeq(a, b) { for (let i = 0; i < 3; i++) { if (SEQUENCES[i].has(a) && SEQUENCES[i].has(b)) return true; } return false; }
    function digitSum(num) { let s = 0; const str = num.toString().replace('.', ''); for (let i = 0; i < str.length; i++) s += +str[i]; return s; }
    function getRangeByIndex(index) { const step = (1 - RANGE_SPAN) / (TOTAL_COUNT - 1); const min = Number((index * step).toFixed(5)); const max = Number(Math.min(min + RANGE_SPAN, 1).toFixed(5)); return { min, max }; }
    function predictFull(baseSum, basePeriod, baseNums, range, seedId) {
        const seed = basePeriod * 1000 + baseNums[0]*100 + baseNums[1]*10 + baseNums[2] + seedId;
        const rnd = mulberry32(seed);
        const rn = rnd() * (range.max - range.min) + range.min;
        const prod = (rn * baseSum).toFixed(3);
        const fs = digitSum(prod);
        const ft = getType(fs);
        const dec3 = Math.floor(rn * 1000);
        const rs = digitSum(dec3);
        const same = isSameSeq(rs, baseSum);
        const sortedGroups = same ? COMBINATION_RULES.same[ft] : COMBINATION_RULES.diff[ft];
        return { double: sortedGroups.slice(0, 2), kill: sortedGroups[3] };
    }
    function buildHistoryCache(history, maxPeriods) {
        const cache = []; const len = Math.min(maxPeriods + 1, history.length);
        for (let i = 0; i < len; i++) { const h = history[i]; cache.push({ sum: h.sum, type: h.type, period: parseInt(h.expect), nums: h.nums, expect: h.expect }); }
        return cache;
    }
    function calcHitRates(cache27, cache50, range, seedId) {
        let hit27 = 0, hit50 = 0, hit7 = 0;
        const max27 = Math.min(TEST_PERIODS_27, cache27.length - 1);
        const max50 = Math.min(TEST_PERIODS_50, cache50.length - 1);
        const max7 = Math.min(7, cache27.length - 1);
        for (let i = 0; i < max50; i++) {
            const target = cache50[i]; const base = cache50[i + 1];
            const pred = predictFull(base.sum, base.period, base.nums, range, seedId);
            const hit = pred.double.includes(target.type);
            if (i < max27 && hit) hit27++; if (hit) hit50++; if (i < max7 && hit) hit7++;
        }
        const rate27 = max27 ? hit27 / max27 : 0; const rate50 = max50 ? hit50 / max50 : 0; const rate7 = max7 ? hit7 / max7 : 0;
        const score = rate27 * 0.65 + rate50 * 0.35 + (rate7 > rate27 ? 0.03 : 0);
        return { rate27, rate50, rate7, score };
    }
    function buildBacktestDetail(cache, config) {
        const list = []; const max = Math.min(TEST_PERIODS_27, cache.length - 1);
        for (let i = 0; i < max; i++) {
            const target = cache[i]; const base = cache[i + 1];
            const pred = predictFull(base.sum, base.period, base.nums, config.range, config.seedId);
            const hit = pred.double.includes(target.type);
            list.push({ expect: target.expect, openResult: `${target.nums.join('+')}=${target.sum} ${target.type}`, predict: pred.double.join(' · '), hit: hit });
        }
        return list;
    }
    function renderBacktestTable(data) {
        const tbody = $('backtestBody'); const accEl = $('backtestAccuracy');
        if (!data || !data.length) { tbody.innerHTML = '<tr><td colspan="4" style="text-align:center;">暂无回测数据</td></tr>'; accEl.innerHTML = '回测命中率：<span>--</span>'; return; }
        let html = ''; let hitCount = 0;
        data.forEach(item => {
            if (item.hit) hitCount++;
            const cls = item.hit ? 'correct' : 'wrong';
            const text = item.hit ? '🈵🀄️' : '✗ 未中';
            html += `<tr><td>${item.expect}</td><td>${item.openResult}</td><td>${item.predict}</td><td class="${cls}">${text}</td></tr>`;
        });
        tbody.innerHTML = html;
        const rate = ((hitCount / data.length) * 100).toFixed(2);
        accEl.innerHTML = `回测命中率：<span>${rate}%</span> (${hitCount}/${data.length})`;
    }
    function insertTop(list, item) {
        if (item.rate27 < MIN_HIT_RATE) return;
        if (list.length < TOP_KEEP) { list.push(item); list.sort((a, b) => b.score - a.score); return; }
        if (item.score <= list[list.length-1].score) return;
        list.pop(); list.push(item); list.sort((a, b) => b.score - a.score);
    }
    async function calcRankAsync(history) {
        if (isCalculating) return;
        const cache27 = buildHistoryCache(history, TEST_PERIODS_27);
        const cache50 = buildHistoryCache(history, TEST_PERIODS_50);
        if (cache27.length < TEST_PERIODS_27 + 1) return;
        isCalculating = true; safeText('rankStats', '计算中 0%'); $('rankProgressBar').style.width = '0%'; topRankList = [];
        const basePeriod = cache27[0].period; const baseSum = cache27[0].sum; const baseNums = cache27[0].nums; let processed = 0;
        for (let offset = 0; offset < TOTAL_COUNT; offset += CHUNK_SIZE) {
            const end = Math.min(offset + CHUNK_SIZE, TOTAL_COUNT);
            for (let i = offset; i < end; i++) {
                const range = getRangeByIndex(i); const seedId = i;
                const rates = calcHitRates(cache27, cache50, range, seedId);
                const currentPred = predictFull(baseSum, basePeriod, baseNums, range, seedId);
                insertTop(topRankList, { index: i, range: range, seedId: seedId, rate27: rates.rate27, rate50: rates.rate50, score: rates.score, predict: currentPred.double, kill: currentPred.kill });
            }
            processed += (end - offset);
            const percent = Math.floor((processed / TOTAL_COUNT) * 100);
            safeText('rankStats', `计算中 ${percent}%`); $('rankProgressBar').style.width = percent + '%';
            await new Promise(resolve => setTimeout(resolve, 0));
        }
        if (topRankList.length > 0) {
            selectedConfig = topRankList[0]; updateSelectedDisplay(); generateDisplayOnly();
            const backtestData = buildBacktestDetail(cache27, selectedConfig); renderBacktestTable(backtestData);
        }
        renderRank(); safeText('rankStats', `共${TOTAL_COUNT}组 | Top${TOP_KEEP} | 综合排序`);
        $('rankProgressBar').style.width = '100%'; isCalculating = false; lastCalcPeriod = latestData.expect;
    }
    function renderRank() {
        const tbody = $('rankBody');
        if (!topRankList.length) { tbody.innerHTML = '<tr><td colspan="7" style="text-align:center;">暂无高命中参数</td></tr>'; return; }
        let html = '';
        topRankList.forEach((item, idx) => {
            const rank = idx + 1; let badgeClass = '';
            if (rank === 1) badgeClass = 'top1'; else if (rank === 2) badgeClass = 'top2'; else if (rank === 3) badgeClass = 'top3';
            const isSelected = selectedConfig && selectedConfig.index === item.index;
            const rowClass = isSelected ? 'selected-row' : ''; const statusText = isSelected ? '<span class="selected-tag">已选用</span>' : '';
            html += `<tr class="${rowClass}"><td><span class="rank-badge ${badgeClass}">${rank}</span></td><td>${item.range.min}~${item.range.max}</td><td>#${item.seedId}</td><td>${item.predict.join(' · ')}</td><td style="font-weight:700;color:var(--success);">${(item.rate27*100).toFixed(1)}%</td><td style="font-weight:600;color:var(--accent);">${(item.rate50*100).toFixed(1)}%</td><td>${statusText}</td></tr>`;
        });
        tbody.innerHTML = html;
    }
    function updateSelectedDisplay() { if (!selectedConfig) return; safeText('currentRange', `${selectedConfig.range.min}~${selectedConfig.range.max}`); safeText('currentSeed', `#${selectedConfig.seedId}`); safeText('currentAccuracy', `${(selectedConfig.rate27*100).toFixed(1)}%`); }
    function generateSpecials(doubleTypes, history) {
        const recent = history.slice(0,3); if (recent.length < 3) return [];
        const avg = recent.reduce((s,h)=>s+h.sum,0) / 3; const groupIdx = Math.floor(avg) % 3;
        const groups = [ [9,12,15,18], [7,10,16,19], [8,11,17,20] ];
        const candidates = [...groups[groupIdx], ...groups[(groupIdx+1)%3]];
        const filtered = candidates.filter(n => doubleTypes.includes(getType(n)));
        let res = [...new Set(filtered)].sort((a,b)=>a-b).slice(0,4);
        if (res.length < 4) {
            const all = [9,12,15,18,7,10,16,19,8,11,17,20];
            for (let n of all) { if (!res.includes(n) && doubleTypes.includes(getType(n))) { res.push(n); if (res.length >= 4) break; } }
        }
        return res.map(n => String(n).padStart(2,'0'));
    }
    function generateDisplayOnly() {
        if (!latestData || !selectedConfig) return;
        const doubleGroups = [...selectedConfig.predict]; const kill = selectedConfig.kill;
        const specials = generateSpecials(doubleGroups, lotteryHistory);
        safeText('killValue', kill); safeText('rec1', doubleGroups.join(' · ')); safeText('rec2', specials.join(' '));
    }
    async function fetchData() {
        try {
            const res = await fetch(API_URL);
            if (!res.ok) throw new Error('网络请求失败');
            const json = await res.json();
            if (json.code === 1 && json.data && json.data.length > 0) {
                lotteryHistory = json.data.slice(0, 60).map(item => { const nums = item.opencode.split(',').map(Number); const sum = nums.reduce((a,b)=>a+b, 0); return { ...item, nums, sum, type: getType(sum) }; });
                latestData = lotteryHistory[0];
                updateLatestDisplay(); startCountdown();
                if (latestData.expect !== lastCalcPeriod && !isCalculating) { calcRankAsync(lotteryHistory); } else if (selectedConfig) { generateDisplayOnly(); }
            } else { throw new Error('接口数据异常'); }
        } catch(e) {
            safeText('countdown', '❌ 数据加载失败'); safeText('rankStats', '接口请求失败');
        }
    }
    function updateLatestDisplay() {
        if (!latestData) return;
        safeText('num1', latestData.nums[0]); safeText('num2', latestData.nums[1]); safeText('num3', latestData.nums[2]);
        safeText('latestPeriod', latestData.expect + '期'); safeText('latestSum', `和值：${latestData.sum} / ${latestData.type}`);
    }
    function startCountdown() {
        if (!latestData || !latestData.opentime) return;
        clearInterval(countdownInterval);
        const next = (latestData.opentime + 210) * 1000;
        const update = () => {
            const diff = next - Date.now();
            if (diff <= 0) { safeText('countdown', '🔄 已开奖'); fetchData(); return; }
            const m = Math.floor(diff/60000); const s = Math.floor((diff%60000)/1000);
            safeText('countdown', `⏳ ${m.toString().padStart(2,'0')}:${s.toString().padStart(2,'0')}`);
        };
        update(); countdownInterval = setInterval(update, 1000);
    }
    function initTheme() {
        const dark = localStorage.getItem('heng_theme') === 'dark';
        document.body.dataset.theme = dark ? 'dark' : 'light';
        $('themeBtn').textContent = dark ? '☀️' : '🌓';
    }
    function toggleTheme() {
        const dark = document.body.dataset.theme === 'dark';
        document.body.dataset.theme = dark ? 'light' : 'dark';
        $('themeBtn').textContent = dark ? '🌓' : '☀️';
        localStorage.setItem('heng_theme', dark ? 'light' : 'dark');
    }
    function bindEvents() {
        $('generateBtn').onclick = () => {
            if (!latestData || !selectedConfig) { alert('请等待开奖数据加载完成'); return; }
            alert('下期预测已更新，下方为27期历史回测明细');
        };
        $('themeBtn').onclick = toggleTheme;
    }
    (async () => { initTheme(); bindEvents(); await fetchData(); setInterval(fetchData, 30000); })();
})();
</script>
</body>
</html>
