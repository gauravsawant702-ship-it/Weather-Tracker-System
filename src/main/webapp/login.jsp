<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.lang.*" %>
<%
String errorMsg = (String) request.getAttribute("loginError");
if (errorMsg != null) {
    errorMsg = errorMsg.replace("&", "&amp;").replace("<", "&lt;")
                       .replace(">", "&gt;").replace("\"", "&quot;")
                       .replace("'", "&#39;");
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="theme-color" content="#081426">
<title>Weather Tracker | Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
:root {
    --ink: #f4f8ff;
    --muted: rgba(226,237,255,.72);
    --glass: rgba(12, 25, 48, .48);
    --glass-border: rgba(255,255,255,.17);
    --accent: #8be9ff;
    --accent-2: #8d9bff;
}
* { box-sizing: border-box; }
html, body { min-height:100%; margin:0; }
body {
    min-height:100vh;
    overflow:hidden;
    display:grid;
    place-items:center;
    padding:24px;
    color:var(--ink);
    font-family:Inter,"Segoe UI",Tahoma,sans-serif;
    background:linear-gradient(135deg,#071426 0%,#102a49 48%,#172a54 100%);
    isolation:isolate;
    transition:background 1.4s ease;
}
body::before, body::after {
    content:"";
    position:fixed;
    inset:-20%;
    pointer-events:none;
    z-index:-5;
}
body::before {
    background:
      radial-gradient(ellipse at 15% 25%,rgba(28,211,204,.30),transparent 35%),
      radial-gradient(ellipse at 85% 18%,rgba(105,119,255,.32),transparent 34%),
      radial-gradient(ellipse at 60% 90%,rgba(31,139,220,.24),transparent 38%);
    filter:blur(18px);
    animation:ambientDrift 18s ease-in-out infinite alternate;
}
body::after {
    background:linear-gradient(120deg,rgba(255,255,255,.025),transparent 45%,rgba(255,255,255,.04));
}
@keyframes ambientDrift { from{transform:translate3d(-2%,0,0) scale(1)} to{transform:translate3d(2%,-2%,0) scale(1.08)} }

/* Weather theme color moods */
body.snowy { background:linear-gradient(135deg,#07172c,#173e62 55%,#263f72); }
body.rainy { background:linear-gradient(135deg,#050d1c,#122b49 55%,#263a5b); }
body.sunny { background:linear-gradient(135deg,#201a38,#3b315d 48%,#174b65); }

/* Soft animated atmospheric glow */
.glow-orb {
    position:fixed; width:clamp(220px,35vw,520px); aspect-ratio:1;
    border-radius:50%; filter:blur(75px); opacity:.38;
    pointer-events:none; z-index:-3;
    animation:orbFloat 14s ease-in-out infinite alternate;
}
.orb-one { left:-12%; top:-18%; background:#20d8cf; }
.orb-two { right:-15%; bottom:-22%; background:#687bff; animation-delay:-6s; }
@keyframes orbFloat { from{transform:translate(0,0) scale(.9)} to{transform:translate(10vw,7vh) scale(1.15)} }

/* Fine star-like particles in the background */
.sky-particle {
    position:fixed; width:3px; height:3px; border-radius:50%;
    background:rgba(225,247,255,.8); box-shadow:0 0 10px rgba(185,235,255,.7);
    pointer-events:none; z-index:-2; animation:twinkle 4s ease-in-out infinite;
}
@keyframes twinkle { 0%,100%{opacity:.15;transform:scale(.7)} 50%{opacity:.85;transform:scale(1.35)} }

/* Main login glass */
.login-shell { width:min(100%,430px); position:relative; z-index:10; animation:cardEnter .85s cubic-bezier(.2,.8,.2,1) both; }
@keyframes cardEnter { from{opacity:0;transform:translateY(28px) scale(.97)} to{opacity:1;transform:translateY(0) scale(1)} }
.glass-card {
    position:relative; overflow:hidden;
    padding:clamp(28px,5vw,44px);
    border:1px solid var(--glass-border);
    border-radius:28px;
    background:linear-gradient(145deg,rgba(255,255,255,.12),rgba(255,255,255,.035)),var(--glass);
    backdrop-filter:blur(24px) saturate(145%);
    -webkit-backdrop-filter:blur(24px) saturate(145%);
    box-shadow:0 28px 90px rgba(0,0,0,.38),inset 0 1px 0 rgba(255,255,255,.13);
    transition:transform .35s ease,border-color .35s ease,box-shadow .35s ease;
}
.glass-card::before {
    content:""; position:absolute; inset:0 0 auto; height:1px;
    background:linear-gradient(90deg,transparent,rgba(255,255,255,.7),transparent);
}
.glass-card::after {
    content:""; position:absolute; width:190px; height:190px; right:-95px; top:-105px;
    border-radius:50%; background:rgba(90,218,255,.14); filter:blur(3px); pointer-events:none;
}
.glass-card:hover {
    transform:translateY(-4px);
    border-color:rgba(179,235,255,.34);
    box-shadow:0 34px 100px rgba(0,0,0,.42),0 0 35px rgba(69,195,255,.08);
}
.brand-mark {
    width:64px;height:64px;margin:0 auto 18px;border-radius:22px;
    display:grid;place-items:center;font-size:29px;
    background:linear-gradient(135deg,rgba(108,235,238,.25),rgba(126,142,255,.2));
    border:1px solid rgba(255,255,255,.22);
    box-shadow:0 10px 30px rgba(34,199,220,.15),inset 0 1px 0 rgba(255,255,255,.2);
    animation:markFloat 4s ease-in-out infinite;
}
@keyframes markFloat { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-5px)} }
.eyebrow { font-size:.72rem; letter-spacing:.22em; text-transform:uppercase; color:#9cecff; font-weight:700; }
.glass-card h1 { margin:8px 0 8px; font-size:clamp(1.7rem,5vw,2.15rem); font-weight:750; letter-spacing:-.04em; }
.subtitle { color:var(--muted); font-size:.94rem; margin-bottom:28px; }
.form-label { display:block; text-align:left; color:rgba(239,246,255,.82); font-size:.82rem; font-weight:600; margin:0 0 8px 3px; }
.form-control {
    min-height:52px; border-radius:15px; padding:13px 16px;
    color:#f7fbff; background:rgba(3,13,28,.34);
    border:1px solid rgba(255,255,255,.14);
    box-shadow:inset 0 1px 2px rgba(0,0,0,.12);
    transition:border-color .25s,background .25s,box-shadow .25s;
}
.form-control::placeholder { color:rgba(223,235,255,.48); }
.form-control:focus {
    color:#fff; background:rgba(3,13,28,.52);
    border-color:rgba(119,224,255,.7);
    box-shadow:0 0 0 4px rgba(70,196,255,.12),0 0 22px rgba(70,196,255,.08);
}
.btn-login {
    min-height:52px; width:100%; border:0; border-radius:15px;
    color:#061629; font-weight:750; letter-spacing:.02em;
    background:linear-gradient(105deg,#8af0e4,#9edcff 55%,#aeb8ff);
    box-shadow:0 10px 28px rgba(72,197,229,.22);
    transition:transform .25s,filter .25s,box-shadow .25s;
}
.btn-login:hover { color:#061629; filter:brightness(1.08); transform:translateY(-2px); box-shadow:0 15px 35px rgba(72,197,229,.32); }
.btn-login:active { transform:translateY(0) scale(.99); }
.links { margin-top:22px; display:grid; gap:11px; }
.links a { color:#d5f5ff; text-decoration:none; font-size:.9rem; transition:color .2s; }
.links a:hover { color:#fff; text-decoration:underline; text-underline-offset:4px; }
.links .secondary { color:rgba(223,235,255,.7); font-size:.84rem; }
.links .secondary:hover { color:#fff; }
.alert-custom {
    position:fixed; top:20px; left:50%; transform:translateX(-50%);
    z-index:30; width:min(92vw,420px); border-radius:14px;
    box-shadow:0 15px 40px rgba(0,0,0,.25);
}

/* Snow: small, soft flakes with varied drift */
#snow-container,.rain { position:fixed; inset:0; overflow:hidden; pointer-events:none; z-index:2; }
.snowflake {
    position:absolute; top:-8vh; color:rgba(239,250,255,.88);
    text-shadow:0 0 12px rgba(200,238,255,.75); user-select:none;
    animation:snowFall linear infinite; will-change:transform;
}
@keyframes snowFall {
    0%{transform:translate3d(0,-8vh,0) rotate(0);opacity:0}
    12%{opacity:.9}
    85%{opacity:.75}
    100%{transform:translate3d(var(--drift),110vh,0) rotate(360deg);opacity:0}
}

/* Rain: thin streaks and a subtle lower haze */
.rain .drop {
    position:absolute; top:-15vh; width:1.5px;
    background:linear-gradient(transparent,rgba(195,232,255,.72));
    border-radius:2px; animation:rainFall linear infinite; will-change:transform;
}
@keyframes rainFall { from{transform:translate3d(0,-10vh,0)} to{transform:translate3d(-7vw,115vh,0)} }
.rain::after {
    content:""; position:absolute; left:0; right:0; bottom:0; height:18%;
    background:linear-gradient(transparent,rgba(100,167,220,.12));
}

/* Sunny scene: warm halo, rotating rays and floating motes */
.sunny-elements { position:fixed; inset:0; pointer-events:none; z-index:1; overflow:hidden; }
.sun {
    position:absolute; width:clamp(90px,13vw,150px); aspect-ratio:1;
    top:8%; right:12%; border-radius:50%;
    background:radial-gradient(circle at 35% 30%,#fff8d5 0%,#ffe38a 30%,#ffb85c 68%,rgba(255,167,75,.3) 100%);
    box-shadow:0 0 35px 10px rgba(255,194,112,.22),0 0 100px 35px rgba(255,168,93,.12);
    animation:sunPulse 5s ease-in-out infinite;
}
.sun-rays {
    position:absolute; inset:-40%; width:180%; height:180%;
    background:repeating-conic-gradient(from 0deg at 82% 18%,rgba(255,211,143,.055) 0deg 7deg,transparent 7deg 22deg);
    animation:rayRotate 90s linear infinite; transform-origin:82% 18%;
}
@keyframes rayRotate { to{transform:rotate(360deg)} }
@keyframes sunPulse { 0%,100%{transform:scale(.97);filter:brightness(.98)} 50%{transform:scale(1.04);filter:brightness(1.08)} }
.particle {
    position:absolute; bottom:-10px; width:4px; height:4px; border-radius:50%;
    background:rgba(255,239,200,.75); box-shadow:0 0 12px rgba(255,214,153,.6);
    animation:particleFloat ease-in-out infinite;
}
@keyframes particleFloat { 0%{transform:translate(0,0) scale(.6);opacity:0} 15%{opacity:.8} 100%{transform:translate(var(--x),-110vh) scale(1.4);opacity:0} }

.theme-label {
    position:fixed; bottom:18px; left:50%; transform:translateX(-50%);
    z-index:8; color:rgba(220,239,255,.5); font-size:.72rem; letter-spacing:.12em;
    text-transform:uppercase; display:flex; align-items:center; gap:8px;
}
.theme-dot { width:6px;height:6px;border-radius:50%;background:#8be9ff;box-shadow:0 0 10px #8be9ff; }
@media(max-width:480px) {
    body { padding:16px; overflow:auto; }
    .login-shell { margin:24px 0 44px; }
    .glass-card { border-radius:23px; }
    .sun { top:5%; right:3%; opacity:.7; }
}
@media(prefers-reduced-motion:reduce) {
    *,*::before,*::after { animation-duration:.01ms!important; animation-iteration-count:1!important; transition-duration:.01ms!important; }
}
</style>
</head>
<body>
<div class="glow-orb orb-one"></div>
<div class="glow-orb orb-two"></div>

<% if (errorMsg != null) { %>
<div class="alert alert-danger alert-custom" role="alert"><%= errorMsg %></div>
<% } %>

<div class="login-shell">
    <main class="glass-card">
        <div class="brand-mark" aria-hidden="true">🌦️</div>
        <div class="eyebrow">Weather Tracker</div>
        <h1>Welcome back</h1>
        <p class="subtitle">Sign in to explore weather around the world.</p>

        <form action="LoginServlet" method="post">
            <div class="mb-3">
                <label class="form-label" for="email">Email address</label>
                <input id="email" type="email" name="email" class="form-control"
                       placeholder="you@example.com" autocomplete="username" required>
            </div>
            <div class="mb-4">
                <label class="form-label" for="password">Password</label>
                <input id="password" type="password" name="password" class="form-control"
                       placeholder="Enter your password" autocomplete="current-password" required>
            </div>
            <button type="submit" class="btn btn-login">Sign in <span aria-hidden="true">→</span></button>
        </form>

        <div class="links">
            <a href="register.jsp">New here? Create an account</a>
            <a class="secondary" href="admin-login.jsp">Administrator login</a>
        </div>
    </main>
</div>

<div id="snow-container"></div>
<div class="rain" id="rain"></div>
<div class="sunny-elements" id="sunnyElements" aria-hidden="true">
    <div class="sun-rays"></div>
    <div class="sun"></div>
</div>
<div class="theme-label"><span class="theme-dot"></span><span id="themeText">Atmosphere: Snowfall</span></div>

<script>
(() => {
    const body = document.body;
    const snowContainer = document.getElementById("snow-container");
    const rainContainer = document.getElementById("rain");
    const sunnyElements = document.getElementById("sunnyElements");
    const themeText = document.getElementById("themeText");
    const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

    // Small ambient particles remain subtle behind the login card.
    for (let i = 0; i < 32; i++) {
        const particle = document.createElement("span");
        particle.className = "sky-particle";
        particle.style.left = Math.random() * 100 + "vw";
        particle.style.top = Math.random() * 100 + "vh";
        particle.style.animationDelay = (Math.random() * 5) + "s";
        particle.style.animationDuration = (3 + Math.random() * 5) + "s";
        document.body.appendChild(particle);
    }

    function clearWeather() {
        snowContainer.replaceChildren();
        rainContainer.replaceChildren();
        sunnyElements.querySelectorAll(".particle").forEach(p => p.remove());
        body.classList.remove("snowy", "rainy", "sunny");
    }

    function setSnowy() {
        clearWeather();
        body.classList.add("snowy");
        themeText.textContent = "Atmosphere: Snowfall";
        if (reducedMotion) return;
        for (let i = 0; i < 65; i++) {
            const flake = document.createElement("span");
            flake.className = "snowflake";
            flake.textContent = Math.random() > .55 ? "❄" : "•";
            flake.style.left = Math.random() * 100 + "vw";
            flake.style.fontSize = (7 + Math.random() * 13) + "px";
            flake.style.animationDuration = (8 + Math.random() * 12) + "s";
            flake.style.animationDelay = (-Math.random() * 18) + "s";
            flake.style.setProperty("--drift", (Math.random() * 18 - 9) + "vw");
            snowContainer.appendChild(flake);
        }
    }

    function setRainy() {
        clearWeather();
        body.classList.add("rainy");
        themeText.textContent = "Atmosphere: Rainfall";
        if (reducedMotion) return;
        for (let i = 0; i < 85; i++) {
            const drop = document.createElement("span");
            drop.className = "drop";
            drop.style.left = Math.random() * 100 + "vw";
            drop.style.height = (12 + Math.random() * 20) + "px";
            drop.style.opacity = (.2 + Math.random() * .55).toFixed(2);
            drop.style.animationDuration = (.75 + Math.random() * 1.25) + "s";
            drop.style.animationDelay = (-Math.random() * 2) + "s";
            rainContainer.appendChild(drop);
        }
    }

    function setSunny() {
        clearWeather();
        body.classList.add("sunny");
        themeText.textContent = "Atmosphere: Golden Hour";
        if (reducedMotion) return;
        for (let i = 0; i < 28; i++) {
            const mote = document.createElement("span");
            mote.className = "particle";
            mote.style.left = Math.random() * 100 + "vw";
            mote.style.animationDuration = (8 + Math.random() * 10) + "s";
            mote.style.animationDelay = (-Math.random() * 12) + "s";
            mote.style.setProperty("--x", (Math.random() * 16 - 8) + "vw");
            sunnyElements.appendChild(mote);
        }
    }

    const themes = [setSnowy, setRainy, setSunny];
    let current = 0;
    themes[current]();
    if (!reducedMotion) {
        setInterval(() => {
            current = (current + 1) % themes.length;
            themes[current]();
        }, 9000);
    }

    // Dismiss login feedback automatically after a short interval.
    const alert = document.querySelector(".alert-custom");
    if (alert) setTimeout(() => {
        alert.style.transition = "opacity .5s, transform .5s";
        alert.style.opacity = "0";
        alert.style.transform = "translate(-50%,-10px)";
        setTimeout(() => alert.remove(), 550);
    }, 5500);
})();
</script>
</body>
</html>
