<!doctype html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Display Jadwal Sholat - Masjid Jami' Baitul Muttaqin</title>
<!-- Library HLS.js untuk Live Streaming -->
<script src="https://cdn.jsdelivr.net/npm/hls.js@latest"></script>
<style>
@keyframes warnaWarniGlow {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

.quote-box {
  position: relative;
  overflow: visible !important; 
  z-index: 1;
  width: 100%;
  max-width: 1280px;
  height: 100%;
  border-radius: 25px;
  box-shadow: 0 10px 30px rgba(0,0,0,0.3);
  background-color: #1a1a1e;
}

/* Border gambar utama: EMAS statis (bukan lagi animasi warna-warni),
   border lengkung (rounded) tetap dipertahankan seperti sebelumnya */
.quote-box::before {
  content: '';
  position: absolute;
  top: -8px;
  left: -8px;
  right: -8px;
  bottom: -8px;
  z-index: -1;
  border-radius: 33px;
  background: linear-gradient(135deg, #FFD700, #B8860B, #FFECB3, #FFD700);
  box-shadow: 0 0 25px rgba(255, 215, 0, 0.55);
}

body {
  margin: 0;
  padding: 0;
  height: 100vh;
  box-sizing: border-box;
  color: white;
  font-family: Arial, sans-serif;
  text-shadow: 1px 2px 4px rgba(0,0,0,.7);
  background-color: #00ff00; 
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  overflow: hidden;
}

.main-content {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 75px;      
  top: 150px;         
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 0 20px;
  box-sizing: border-box;
  z-index: 5;
}


.quote-box img {
  width: 100%;
  height: 100%;
  object-fit: fill;
  display: block;
  border-radius: 35px;
}

/* Video Live Streaming di dalam Quote Box */
#streamVideo {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: contain;
  background: #4caf50;
  border-radius: 35px;
  display: none;
  z-index: 2;
}

/* Teks Overlay pada Gambar */
.quote-overlay-text {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.6);
  display: none; /* Sembunyi awal */
  padding: 30px;
  box-sizing: border-box;
  font-size: 2.2rem;
  font-weight: bold;
  line-height: 1.5;
  border-radius: 35px;
  color: #00ff00;
  z-index: 3;
}

.quote-overlay-text.active {
  display: block !important;
  padding-top: 130px;
}

.quote-overlay-text marquee {
  width: 100%;
  display: block;
}

/* HEADER TOP: sekarang membawa border animasi warna-warni (dipindah dari gambar utama) */
#headerTop {
  position: relative;
  z-index: 1;
  display: table;          /* dasar: tabel, jalan di browser lama */
  table-layout: fixed;
  align-items: center;
  background: rgba(0,0,0,.45);
  padding: 10px 25px;
  border-radius: 18px;
  margin-bottom: 0px;
  box-sizing: border-box;
  width: 100%;
  overflow: visible; 
  flex-shrink: 0;
}

/* Border warna-warni animasi yang tadinya di gambar utama, sekarang di header */
#headerTop::before {
  content: '';
  position: absolute;
  top: -8px;
  left: -8px;
  right: -8px;
  bottom: -8px;
  z-index: -1;
  border-radius: 31px;
  background: linear-gradient(
    90deg, 
    #4285f4,
    #9b51e0,
    #e91e63,
    #00d2ff,
    #4285f4 
  );
  background-size: 300% 300%;
  animation: warnaWarniGlow 4s linear infinite;
  box-shadow: 0 0 25px rgba(155, 81, 224, 0.5);
}

/* Tiga kolom header (jam | nama masjid | tanggal) untuk layout tabel */
#headerTop > div { display: table-cell; vertical-align: middle; }
#headerTop > #jamDigital { width: 25%; }
#headerTop > .header-center { width: 50%; }
#headerTop > .header-right { width: 25%; }

/* Browser modern yang mendukung CSS grid: pakai grid seperti semula */
@supports (display: grid) {
  #headerTop { display: grid; grid-template-columns: 25% 50% 25%; }
  #headerTop > div { display: block; width: auto; }
}

#jamDigital {
  font-size: 3.5rem;
  font-weight: 900;
  color: white;
  text-shadow: 0 0 15px rgba(0,255,255,.9);
  line-height: 1;
}
.kedip { }

.header-center {
  text-align: center;
  min-width: 0; 
  overflow: hidden;
}
#masjidName { font-size:2.2rem; font-weight:900; line-height: 1.2; }

#alamatWrapper {
  margin-top: 6px;
  width: 100%;
}
#alamatMasjid {
  display: block;
  font-size: 1.3rem;
  color: #ffeeaa;
}

.header-right {
  text-align: right;
  min-width: 0; 
}
#tanggalDisplay { font-size:1.5rem;   line-height: 1.3; }
#hijriDisplay { font-size:1.1rem; color:#ffd966; line-height: 1.3; }

/* HARI BESAR */
#hariBesarBox {
  display: inline-block;
  max-width: 100%;
  box-sizing: border-box;
  margin-top: 4px;
  padding: 4px 10px;
  border-radius: 10px;
  background: rgba(0,0,0,.55);
  line-height: 1.2;
  font-size: 1rem;
  font-weight: 600;
  color: #ffd966;
}
.footer-text {
  background: rgba(0,0,0,.85);
  padding-top: 5px;
  z-index: 10;
  flex-shrink: 0;
}

/* ================= OVERLAY FULL SCREEN (IQOMAH / ADZAN) ================= */
.overlay {
  position: fixed; top: 0; left: 0; width: 100vw; height: 100vh;
  display: none; justify-content: center; align-items: center; z-index: 999999;
}
.overlay-bg { position: absolute; top:0; left:0; width:100%; height:100%; background: rgba(0,0,0,0.85); z-index: -1; }
.overlay img { position: absolute; width:100%; height:100%; object-fit:cover; filter: brightness(0.4); z-index: -1; }
.overlay-content { text-align: center; color: white; position: relative; z-index: 1000000; }
#universalOverlay .overlay-content { display:flex; flex-direction:column; align-items:center; }
#sholatOverlay .overlay-content { display:flex; flex-direction:column; align-items:center; gap:20px; }
#sholatOverlay .sholat-title { font-size: 6rem; font-weight: 900; letter-spacing: 8px; color:#00e676; text-shadow: 0 0 30px rgba(0,0,0,1); animation: kedipSholat 1s steps(1, end) infinite; }
@keyframes kedipSholat {
  0%   { opacity: 1; }
  50%  { opacity: 0; }
  100% { opacity: 1; }
}
#sholatOverlay .sholat-clock { font-size: 7rem; font-weight: 900; color:#ffd966; text-shadow: 0 0 30px rgba(0,0,0,1); }
.countdown-large { font-size: 8rem; font-weight: 900; color: #ffffff; text-shadow: 0 0 30px rgba(0,0,0,1); }
.overlay-text { font-size: 3rem; font-weight: bold; letter-spacing: 5px; color:#ffffff; }
.overlay-note { display:none; margin-top: 30px; max-width: 80vw; font-size: 2.2rem; font-weight: bold; line-height: 1.4; color:#ffd966; text-shadow: 0 0 20px rgba(0,0,0,1); }

/* ================= BOX TOMBOL REMOTE (untuk TV/remote tanpa tombol angka) =================
   Ditempatkan di sisi kiri layar, di bawah jam digital, tersusun vertikal.
   Bisa diklik pakai mouse eksternal sebagai pengganti tombol angka 1,3,5,6,7 di keyboard. */
#remoteButtons {
  position: fixed;
  left: 20px;
  top: 150px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  z-index: 100000;
  transition: opacity .5s ease;
  opacity: 1;
}

#remoteButtons.hiddenBtn {
  opacity: 0;
  pointer-events: none;
}

.remoteBtn {
  width: 54px;
  height: 54px;
  border-radius: 12px;
  background: rgba(0,0,0,.55);
  color: #00ffff;
  font-size: 1.6rem;
  font-weight: 900;
  font-family: Arial, sans-serif;
  border: 2px solid rgba(255,255,255,.35);
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  text-shadow: 0 0 10px rgba(0,255,255,.8);
  box-shadow: 0 4px 10px rgba(0,0,0,.4);
  -webkit-tap-highlight-color: transparent;
  user-select: none;
  transition: transform .1s ease, background .1s ease;
}
.remoteBtn:hover {
  background: rgba(0,0,0,.75);
}
.remoteBtn:active {
  transform: scale(0.92);
  background: rgba(255,255,255,.25);
}
</style>
<link id="theme-link" rel="stylesheet" href="styleX.css">
<style>
/* Header: teks diam (tidak berjalan), override apa pun dari styleX.css */
#headerTop, #headerTop * {
  -webkit-animation: none !important;
  animation: none !important;
  -webkit-transform: none !important;
  transform: none !important;
}
#headerTop::before { -webkit-animation: warnaWarniGlow 4s linear infinite !important; animation: warnaWarniGlow 4s linear infinite !important; }
#headerTop .header-center { overflow: hidden; }
#alamatWrapper, #alamatMasjid {
  position: static !important;
  display: block !important;
  width: 100% !important;
  margin-left: 0 !important;
  padding-left: 0 !important;
  text-indent: 0 !important;
  white-space: normal !important;
  overflow: visible !important;
  text-align: center !important;
}
#headerTop .header-right { overflow: visible !important; }
#tanggalDisplay { display: block !important; visibility: visible !important; }
</style>
</head>
<body>

<div id="headerTop">
  <div id="jamDigital">
    <span id="hDisplay">00</span><span class="kedip">:</span><span id="mDisplay">00</span>
  </div>

  <div class="header-center">
    <div id="masjidName">
      MASJID JAMI'<br>BAITUL MUTTAQIN
    </div>
    <div id="alamatWrapper">
      <div id="alamatMasjid">
        Kp. MASJID, Kel. JOMBANG, CIPUTAT, TANGSEL
      </div>
    </div>
  </div>

  <div class="header-right">
    <div id="tanggalDisplay"></div>
    <div id="hariBesarBox">
      <span id="hariBesarText">Memuat hari besar Islam...</span>
    </div>
  </div>
</div>

<!-- Box tombol remote (pengganti tombol angka keyboard: 1,3,5,6,7) -->
<div id="remoteButtons">
  <div class="remoteBtn" title="Fullscreen (1)" data-key="1">1</div>
  <div class="remoteBtn" title="Pengumuman 3" data-key="3">3</div>
  <div class="remoteBtn" title="Pengumuman 5" data-key="5">5</div>
  <div class="remoteBtn" title="Teks Berjalan" data-key="6">6</div>
  <div class="remoteBtn" title="Ganti Tema" data-key="7">7</div>
</div>

<!-- ================= BAGIAN TENGAH UTAMA (GAMBAR MASJID, STREAMING & PENGUMUMAN) ================= -->
<div class="main-content">
  <div class="quote-box">
    <img id="gambarTengah" src="nabawi1.jpg" alt="Gambar Utama">
    <video id="streamVideo" controls playsinline></video>
    <div class="quote-overlay-text" id="quoteOverlay">
      <marquee behavior="scroll" direction="left" scrollamount="8">
        BAGI JAMAAH KP.MASJID RW.03 YG MAU SEDEKAH UNTUK ACARA PENGAJIAN
         TIAP AHAD PAGI, BAIK BERUPA UANG ATAU MAKANAN BISA MENGHUBUNGI PENGURUS/PANITIA MASJID
      </marquee>
    </div>
  </div>
</div>

<div class="footer-text">
  <div class="jadwal" id="jadwalTable">
    <div class="box imsak">
      <span>IMSAK</span>
      <strong id="imsak">--:--</strong>
    </div>
    <div class="box subuh">
      <span>SUBUH</span>
      <strong id="subuh">--:--</strong>
    </div>
    <div class="box dzuhur">
      <span>DZUHUR</span>
      <strong id="dzuhur">--:--</strong>
    </div>
    <div class="box ashar">
      <span>ASHAR</span>
      <strong id="ashar">--:--</strong>
    </div>
    <div class="box maghrib">
      <span>MAGHRIB</span>
      <strong id="maghrib">--:--</strong>
    </div>
    <div class="box isya">
      <span>ISYA</span>
      <strong id="isya">--:--</strong>
    </div>
  </div>

  <div class="countdown" id="countdown">
    Memuat...
  </div>
</div> 

<audio id="adzanAudio" src="beep.mp3"></audio>
<audio id="beepAudio" src="beep.mp3"></audio>

<div id="universalOverlay" class="overlay">
  <div class="overlay-bg"></div>
  <img src="iqomah.jpg" alt="Iqomah Background" style="display:none;" id="imgIqomahBg">
  <div class="overlay-content">
    <div id="overlayCountdown" class="countdown-large">00:00</div>
    <div id="overlayStatus" class="overlay-text">MENUJU ADZAN</div>
    <div id="overlayNote" class="overlay-note">Para jamaah mohon untuk bersiap, dan alat komunikasi mohon dalam mode senyap. terima kasih</div>
  </div>
</div>

<!-- Overlay WAKTU SHOLAT: tampil 5 menit setelah hitung mundur iqomah selesai -->
<div id="sholatOverlay" class="overlay">
  <div class="overlay-bg"></div>
  <img src="iqomahA.jpg" alt="Waktu Sholat" style="display:block;">
  <div class="overlay-content">
    <div id="sholatTitle" class="sholat-title">WAKTU SHOLAT</div>
    <div id="sholatClock" class="sholat-clock">00:00:00</div>
  </div>
</div>

<div id="jumatOverlay" class="overlay">
  <div class="overlay-bg"></div>
  <img src="iqomah.jpg" alt="">
  <div class="overlay-content">
    <div id="jumatCountdown" class="countdown-large">00:00</div>
    <div class="overlay-text">KHUTBAH AKAN DIMULAI</div>
  </div>
</div>

<!-- ================= SCRIPT LOGIKA (ES5: aman untuk browser lama) ================= -->
<!-- Fungsi bantu dipakai bersama oleh blok-blok script di bawah -->
<script type="text/javascript">
function dua(n) { return (n < 10 ? "0" : "") + n; }

function setText(el, t) {
  if (!el) return;
  if (typeof el.textContent !== "undefined") { el.textContent = t; } else { el.innerText = t; }
}

function safePlay(media) {
  try {
    var p = media.play();
    if (p && typeof p["catch"] === "function") { p["catch"](function () {}); }
  } catch (e) {}
}

function hasClass(el, c) { return (" " + el.className + " ").indexOf(" " + c + " ") !== -1; }
function addClass(el, c) { if (!hasClass(el, c)) { el.className = (el.className ? el.className + " " : "") + c; } }
function removeClass(el, c) {
  el.className = (" " + el.className + " ").replace(" " + c + " ", " ").replace(/^\s+|\s+$/g, "");
}

// Cari apakah elemen berada di dalam elemen ber-id tertentu (pengganti .closest)
function insideId(el, id) {
  while (el) {
    if (el.id === id) return true;
    el = el.parentNode;
  }
  return false;
}
</script>

<script type="text/javascript">
var hlsInstance = null;
var isNearAdzan = false;
// true selama live streaming tampil (otomatis 1 menit sebelum "menuju adzan" atau manual tombol 4).
// Dipakai slideshow supaya tidak mengganti gambar / mematikan streaming saat flag ini true.
var streamingModeActive = false;
var streamUrl = 'https://cdn-globecast.akamaized.net/live/eds/saudi_quran/hls_roku/index.m3u8';

function stopStreaming() {
  var video = document.getElementById('streamVideo');
  video.style.display = 'none';
  try { video.pause(); } catch (e) {}
  if (hlsInstance) {
    try { hlsInstance.destroy(); } catch (e2) {}
    hlsInstance = null;
  }
  streamingModeActive = false;
}

// Menyalakan streaming (dipakai toggle manual dan auto-trigger)
function startStreaming() {
  var video = document.getElementById('streamVideo');
  var imgTengah = document.getElementById('gambarTengah');
  video.style.display = 'block';
  imgTengah.style.display = 'block';
  streamingModeActive = true;
  if (typeof Hls !== 'undefined' && Hls.isSupported()) {
    hlsInstance = new Hls();
    hlsInstance.loadSource(streamUrl);
    hlsInstance.attachMedia(video);
    hlsInstance.on(Hls.Events.MANIFEST_PARSED, function () { safePlay(video); });
  } else if (video.canPlayType && video.canPlayType('application/vnd.apple.mpegurl')) {
    video.src = streamUrl;
    video.addEventListener('loadedmetadata', function () { safePlay(video); }, false);
  } else {
    // Browser tidak mendukung streaming -> tetap tampilkan gambar
    video.style.display = 'none';
    streamingModeActive = false;
  }
}

function toggleStreaming() {
  if (isNearAdzan) return;
  var video = document.getElementById('streamVideo');
  var imgTengah = document.getElementById('gambarTengah');
  if (video.style.display === 'block') {
    stopStreaming();
    imgTengah.style.display = 'block';
  } else {
    startStreaming();
  }
}

// ===== Fungsi aksi (dipakai bareng oleh keyboard & tombol box) =====
function toggleFullscreen() {
  var d = document, el = d.documentElement;
  var fsEl = d.fullscreenElement || d.webkitFullscreenElement || d.mozFullScreenElement || d.msFullscreenElement;
  try {
    if (!fsEl) {
      var req = el.requestFullscreen || el.webkitRequestFullscreen || el.mozRequestFullScreen || el.msRequestFullscreen;
      if (req) {
        var r = req.call(el);
        if (r && typeof r["catch"] === "function") { r["catch"](function () {}); }
      }
    } else {
      var ex = d.exitFullscreen || d.webkitExitFullscreen || d.mozCancelFullScreen || d.msExitFullscreen;
      if (ex) { ex.call(d); }
    }
  } catch (e) {}
}

function doPengumuman3() {
  if (isNearAdzan) return;
  stopStreaming();
  var imgTengah = document.getElementById('gambarTengah');
  if (imgTengah) {
    imgTengah.style.display = 'block';
    imgTengah.setAttribute('src', 'pengumuman3.jpg');
  }
}

function doPengumuman5() {
  if (isNearAdzan) return;
  stopStreaming();
  var imgTengah = document.getElementById('gambarTengah');
  if (imgTengah) {
    imgTengah.style.display = 'block';
    imgTengah.setAttribute('src', 'pengumuman5.jpg');
  }
}

function doToggleQuoteOverlay() {
  var quoteOverlay = document.getElementById('quoteOverlay');
  if (quoteOverlay) {
    if (hasClass(quoteOverlay, 'active')) {
      removeClass(quoteOverlay, 'active');
    } else {
      addClass(quoteOverlay, 'active');
      var marqueeEl = quoteOverlay.getElementsByTagName('marquee')[0];
      if (marqueeEl && typeof marqueeEl.start === 'function') { marqueeEl.start(); }
    }
  }
}

function doToggleTheme() {
  var theme = document.getElementById("theme-link");
  if (theme) {
    if (theme.getAttribute("href") === "styleX.css") {
      theme.setAttribute("href", "style-S.css");
    } else {
      theme.setAttribute("href", "styleX.css");
    }
  }
}

// Ambil karakter angka dari event (e.key tidak ada di browser lama -> pakai keyCode)
function getKeyChar(e) {
  if (e.key && e.key.length === 1) return e.key;
  var c = e.keyCode || e.which;
  if (c >= 48 && c <= 57) return String(c - 48);
  if (c >= 96 && c <= 105) return String(c - 96);
  return '';
}

document.addEventListener('keydown', function (e) {
  e = e || window.event;
  var k = getKeyChar(e);

  if (k === '1') { toggleFullscreen(); }

  if (isNearAdzan && (k === '3' || k === '4' || k === '5')) {
    return;
  }

  if (k === '3') doPengumuman3();
  if (k === '4') toggleStreaming();
  if (k === '5') doPengumuman5();
  if (k === '6') doToggleQuoteOverlay();
  if (k === '7') doToggleTheme();

  if (e.key === 'Enter' || e.keyCode === 13) { toggleFullscreen(); }
}, false);

// ===== Klik pada box tombol remote (1,3,5,6,7) =====
function pasangTombol(btn) {
  btn.addEventListener('click', function (e) {
    if (e.stopPropagation) { e.stopPropagation(); } // jangan memicu fullscreen dari klik layar global
    var key = btn.getAttribute('data-key');
    if (key === '1') toggleFullscreen();
    if (key === '3') doPengumuman3();
    if (key === '5') doPengumuman5();
    if (key === '6') doToggleQuoteOverlay();
    if (key === '7') doToggleTheme();
  }, false);
}
var tombolList = document.querySelectorAll('.remoteBtn');
var ti;
for (ti = 0; ti < tombolList.length; ti++) { pasangTombol(tombolList[ti]); }

document.addEventListener('click', function (e) {
  var t = e.target || e.srcElement;
  if (t.tagName !== 'VIDEO' && !insideId(t, 'remoteButtons')) {
    toggleFullscreen();
  }
}, false);

// ===== Auto-hide box tombol remote setelah beberapa detik tidak disentuh =====
var remoteButtonsBox = document.getElementById('remoteButtons');
var AUTO_HIDE_DELAY = 5000; // ms
var remoteHideTimer = null;

function showRemoteButtons() {
  if (!remoteButtonsBox) return;
  removeClass(remoteButtonsBox, 'hiddenBtn');
  clearTimeout(remoteHideTimer);
  remoteHideTimer = setTimeout(function () {
    addClass(remoteButtonsBox, 'hiddenBtn');
  }, AUTO_HIDE_DELAY);
}

var evtList = ['mousemove', 'touchstart', 'click', 'keydown'];
var ei;
for (ei = 0; ei < evtList.length; ei++) {
  document.addEventListener(evtList[ei], showRemoteButtons, false);
}
showRemoteButtons();
</script>

<!-- ================= JAM DIGITAL: ambil dari jam komputer (ES5, mengisi #hDisplay dan #mDisplay) ================= -->
<script type="text/javascript">
function dua(n) { return (n < 10 ? "0" : "") + n; }

function isiTeks(id, teks) {
  var el = document.getElementById(id);
  if (!el) return;
  if (typeof el.textContent !== "undefined") { el.textContent = teks; } else { el.innerText = teks; }
}

function updateJam() {
  var n = new Date();   // waktu langsung dari jam sistem komputer
  isiTeks("hDisplay", dua(n.getHours()));
  isiTeks("mDisplay", dua(n.getMinutes()));

  // titik dua berkedip tiap detik lewat JavaScript (tanpa animasi CSS)
  var kedip = document.querySelector("#jamDigital .kedip");
  if (kedip) { kedip.style.visibility = (n.getSeconds() % 2 === 0) ? "visible" : "hidden"; }
}
updateJam();
setInterval(updateJam, 1000);
</script>

<!-- ================= TANGGAL MASEHI & HIJRIAH (blok terpisah agar tidak mengganggu jam) ================= -->
<script type="text/javascript">
function updateTanggal() {
  var n = new Date();

  var hari = ["Minggu","Senin","Selasa","Rabu","Kamis","Jumat","Sabtu"];
  var bulan = ["Januari","Februari","Maret","April","Mei","Juni","Juli","Agustus","September","Oktober","November","Desember"];

  var tanggalDisplay = document.getElementById("tanggalDisplay");
  if (tanggalDisplay) {
    tanggalDisplay.innerHTML = hari[n.getDay()] + ", " + n.getDate() + " " + bulan[n.getMonth()] + " " + n.getFullYear();
  }

  // Hijriah: coba Intl dulu; jika tidak didukung / gagal, pakai hitungan manual (tabular)
  var hijriMonths = ["Muharram","Safar","Rabiul Awal","Rabiul Akhir","Jumadil Awal","Jumadil Akhir","Rajab","Sya'ban","Ramadhan","Syawal","Dzulqaidah","Dzulhijjah"];
  var hd = 0, hm = 0, hy = 0;
  var koreksiHijri = 1;  // +1 hari (ubah ke 0 jika sudah pas, -1 untuk mundur)
var nH = new Date(n.getTime() + koreksiHijri * 86400000);
  try {
    var fmt = new Intl.DateTimeFormat('id-ID-u-ca-islamic-umalqura', { day:'numeric', month:'numeric', year:'numeric' });
    if (fmt.formatToParts) {
      var parts = fmt.formatToParts(nH), k;
      for (k = 0; k < parts.length; k++) {
        if (parts[k].type === 'day') hd = parseInt(parts[k].value, 10);
        if (parts[k].type === 'month') hm = parseInt(parts[k].value, 10);
        if (parts[k].type === 'year') hy = parseInt(parts[k].value, 10);
      }
    }
  } catch (e) { hd = 0; }

  if (!(hd >= 1 && hd <= 30 && hm >= 1 && hm <= 12 && hy > 1000)) {
    var h = masehiKeHijriah(nH);
    hd = h.d; hm = h.m; hy = h.y;
  }

  // Hijriah ditulis di dalam #tanggalDisplay (elemen yang sudah terbukti tampil), baris kedua
  var teksHijri = hd + " " + hijriMonths[hm - 1] + " " + hy + " H";
  var el = document.getElementById("tanggalDisplay");
  if (el) {
    el.innerHTML = hari[n.getDay()] + ", " + n.getDate() + " " + bulan[n.getMonth()] + " " + n.getFullYear() +
      '<br><span style="display:inline-block;font-size:1.1rem;color:#ffd966;visibility:visible;opacity:1;white-space:nowrap;">' + teksHijri + '</span>';
  }
}

// Hitungan Hijriah tabular (tanpa Intl) - cadangan untuk browser lama / TV box
function masehiKeHijriah(date) {
  var y = date.getFullYear(), m = date.getMonth() + 1, d = date.getDate();
  var a = Math.floor((14 - m) / 12);
  var yy = y + 4800 - a;
  var mm = m + 12 * a - 3;
  var jd = d + Math.floor((153 * mm + 2) / 5) + 365 * yy + Math.floor(yy / 4) - Math.floor(yy / 100) + Math.floor(yy / 400) - 32045;
  var l = jd - 1948440 + 10632;
  var nn = Math.floor((l - 1) / 10631);
  l = l - 10631 * nn + 354;
  var j = Math.floor((10985 - l) / 5316) * Math.floor((50 * l) / 17719) + Math.floor(l / 5670) * Math.floor((43 * l) / 15238);
  l = l - Math.floor((30 - j) / 15) * Math.floor((17719 * j) / 50) - Math.floor(j / 16) * Math.floor((15238 * j) / 43) + 29;
  var hm = Math.floor((24 * l) / 709);
  var hd = l - Math.floor((709 * hm) / 24);
  var hy = 30 * nn + j - 30;
  return { d: hd, m: hm, y: hy };
}
updateTanggal();
setInterval(updateTanggal, 1000);
</script>


<!-- ================= DATA JADWAL SHOLAT (sudi_2027.js) ================= -->
<script type="text/javascript" src="sudi_2027.js"></script>
<script type="text/javascript">
function trimStr(s) { return s.replace(/^\s+|\s+$/g, ""); }

function parseCSV(text) {
  var raw = text.split(/\r?\n/);
  var lines = [], i, k, c;
  for (i = 0; i < raw.length; i++) {
    if (trimStr(raw[i]) !== "") { lines.push(raw[i]); }
  }
  lines.shift(); // buang baris header

  var out = [];
  for (i = 0; i < lines.length; i++) {
    var line = lines[i], cells = [], cur = "", q = false;
    for (k = 0; k < line.length; k++) {
      c = line.charAt(k);
      if (c === '"') { q = !q; continue; }
      if (c === ',' && !q) { cells.push(cur); cur = ""; continue; }
      cur += c;
    }
    cells.push(cur);
    for (k = 0; k < cells.length; k++) { cells[k] = trimStr(cells[k]); }
    out.push(cells);
  }
  return out;
}

function pesanData(teks) {
  setText(document.getElementById("countdown"), teks);
}

if (typeof rawData !== 'undefined') {
  var rows = parseCSV(rawData);
  var now0 = new Date();
  var todayStr = dua(now0.getDate()) + "/" + dua(now0.getMonth() + 1) + "/" + now0.getFullYear();
  var todayRow = null, ri;
  for (ri = 0; ri < rows.length; ri++) {
    if (rows[ri][0] && rows[ri][0].indexOf(todayStr) !== -1) { todayRow = rows[ri]; break; }
  }

  if (todayRow) {
    setText(document.getElementById("imsak"),    todayRow[1]);
    setText(document.getElementById("subuh"),    todayRow[2]);
    setText(document.getElementById("dzuhur"),   todayRow[3]);
    setText(document.getElementById("ashar"),    todayRow[4]);
    setText(document.getElementById("maghrib"),  todayRow[5]);
    setText(document.getElementById("isya"),     todayRow[6]);

    window.jadwal = {
      subuh:   todayRow[2],
      dzuhur:  todayRow[3],
      ashar:   todayRow[4],
      maghrib: todayRow[5],
      isya:    todayRow[6]
    };
  } else {
    pesanData("JADWAL HARI INI (" + todayStr + ") TIDAK DITEMUKAN DI sudi_2027.js");
  }
} else {
  pesanData("DATA JADWAL (sudi_2027.js) TIDAK TERMUAT");
}
</script>

<!-- ================= HITUNG MUNDUR, ADZAN, IQOMAH, WAKTU SHOLAT ================= -->
<script type="text/javascript">
var modeIqomahActive = false;
var sholatActive = false;      // fase WAKTU SHOLAT (setelah iqomah selesai / khutbah Jumat)
var sholatEnd = 0;
var sholatJudul = "WAKTU SHOLAT"; // Jumat Dzuhur diganti "WAKTU KHUTBAH JUMAT"
var DURASI_SHOLAT = 5 * 60 * 1000; // 5 menit
var DURASI_KHUTBAH = 20 * 60 * 1000; // 10 menit, khusus WAKTU KHUTBAH JUMAT
var IQOMAH_DETIK = {
  Subuh:   720,   // 12 menit
  Dzuhur:  360,   // 6 menit
  Ashar:   480,   // 8 menit
  Maghrib: 360,   // 6 menit
  Isya:    420    // 7 menit
};
var IQOMAH_DEFAULT_DETIK = 480;
var iqomahSudahMulai = {};   // penanda adzan/iqomah yang sudah dijalankan hari ini

function updateCountdown() {
  if (!window.jadwal) return;
  var jadwal = window.jadwal;

  var now = new Date();
  var today = new Date();
  var hariIni = now.getDay();

  var list = [
    { n: "Subuh",   t: jadwal.subuh },
    { n: "Dzuhur",  t: jadwal.dzuhur },
    { n: "Ashar",   t: jadwal.ashar },
    { n: "Maghrib", t: jadwal.maghrib },
    { n: "Isya",    t: jadwal.isya }
  ];

  var next = null, i, parts, d;
  for (i = 0; i < list.length; i++) {
    parts = list[i].t.split(":");
    d = new Date(today.getFullYear(), today.getMonth(), today.getDate(), parseInt(parts[0], 10), parseInt(parts[1], 10), 0);
    if (d > now && !next) {
      next = { n: list[i].n, t: list[i].t, d: d };
    }
  }

  if (!next) {
    var ps = jadwal.subuh.split(":");
    var besokSubuh = new Date(today.getFullYear(), today.getMonth(), today.getDate() + 1, parseInt(ps[0], 10), parseInt(ps[1], 10), 0);
    next = { n: "Subuh", d: besokSubuh };
  }

  var diff = next.d - now;
  var totalDetik = Math.floor(diff / 1000);
  var h = dua(Math.floor(diff / 3600000));
  var m = dua(Math.floor((diff % 3600000) / 60000));
  var s = dua(Math.floor((diff % 60000) / 1000));

  var countdownElement = document.getElementById("countdown");
  if (countdownElement) setText(countdownElement, next.n.toUpperCase() + " : " + h + ":" + m + ":" + s);

  var overlay = document.getElementById("universalOverlay");
  var overlayCD = document.getElementById("overlayCountdown");
  var overlayStatus = document.getElementById("overlayStatus");
  var imgIqomahBg = document.getElementById("imgIqomahBg");
  var overlayNote = document.getElementById("overlayNote");
  var jumatOverlay = document.getElementById("jumatOverlay");
  var jumatCD = document.getElementById("jumatCountdown");
  var beep = document.getElementById("beepAudio");

  // ============ FASE WAKTU SHOLAT (5 menit setelah iqomah selesai) ============
  var sholatOverlay = document.getElementById("sholatOverlay");
  var sholatClock = document.getElementById("sholatClock");
  if (sholatActive) {
    isNearAdzan = true;
    stopStreaming();
    if (Date.now() < sholatEnd) {
      overlay.style.display = "none";
      jumatOverlay.style.display = "none";
      sholatOverlay.style.display = "flex";
      var t = new Date();
      setText(document.getElementById("sholatTitle"), sholatJudul);
      setText(sholatClock, dua(t.getHours()) + ":" + dua(t.getMinutes()) + ":" + dua(t.getSeconds()));
    } else {
      // selesai -> kembali ke tampilan normal
      sholatOverlay.style.display = "none";
      sholatActive = false;
      isNearAdzan = false;
    }
    return;
  }

  // ============ STREAMING OTOMATIS 1 MENIT SEBELUM "MENUJU ADZAN" MUNCUL ============
  // "Menuju Adzan" tampil saat totalDetik <= 300. Streaming dinyalakan pada
  // totalDetik 301 s.d. 360, berlaku untuk kelima waktu sholat.
  if (!isNearAdzan && !modeIqomahActive && !sholatActive && totalDetik > 300 && totalDetik <= 360) {
    var videoEl = document.getElementById('streamVideo');
    if (videoEl && videoEl.style.display !== 'block') {
      startStreaming();
    }
  }

  // ============ DETEKSI MASUK WAKTU ADZAN -> MULAI IQOMAH SESUAI IQOMAH_DETIK ============
  // (waktu sholat yang barusan lewat tidak lagi menjadi "next", jadi dicek terpisah di sini)
  if (!modeIqomahActive && !sholatActive) {
    for (i = 0; i < list.length; i++) {
      parts = list[i].t.split(":");
      var adzanAt = new Date(today.getFullYear(), today.getMonth(), today.getDate(), parseInt(parts[0], 10), parseInt(parts[1], 10), 0);
      var lewat = now - adzanAt;                       // ms sejak adzan
      var durIqomah = (IQOMAH_DETIK[list[i].n] || IQOMAH_DEFAULT_DETIK) * 1000;
      var kunci = adzanAt.toDateString() + "-" + list[i].n;
      var jumatDzuhur = (hariIni === 5 && list[i].n === "Dzuhur");

      if (jumatDzuhur) {
        // Jumat Dzuhur: tidak ada iqomah -> langsung WAKTU KHUTBAH JUMAT
        if (lewat >= 0 && lewat < 10000 && !iqomahSudahMulai[kunci]) {
          iqomahSudahMulai[kunci] = true;
          isNearAdzan = true;
          stopStreaming();
          if (beep) safePlay(beep);
          jumatOverlay.style.display = "none";
          overlay.style.display = "none";
          sholatJudul = "WAKTU KHUTBAH JUMAT";
          sholatActive = true;
          sholatEnd = Date.now() + DURASI_KHUTBAH;
          return;
        }
      } else if (lewat >= 0 && lewat < durIqomah) {
        // Iqomah dihitung dari waktu adzan, durasi sesuai IQOMAH_DETIK[nama sholat]
        if (!iqomahSudahMulai[kunci] && lewat < 10000 && beep) safePlay(beep);
        iqomahSudahMulai[kunci] = true;
        modeIqomahActive = true;
        window.iqomahEnd = adzanAt.getTime() + durIqomah;
        window.iqomahNama = list[i].n;
        break;
      }
    }
  }

  // MODE IQOMAH sedang berjalan
  if (modeIqomahActive) {
    isNearAdzan = true;
    stopStreaming();
    var sisa = window.iqomahEnd - new Date().getTime();
    if (sisa > 0) {
      overlay.style.display = "flex";
      jumatOverlay.style.display = "none";
      if (imgIqomahBg) imgIqomahBg.style.display = "block";
      setText(overlayStatus, "MENJELANG IQOMAH");
      overlayStatus.style.order = "-1";
      overlayStatus.style.marginBottom = "10px";
      if (overlayNote) overlayNote.style.display = "block";
      overlayStatus.style.color = "#ffffff";
      overlayStatus.style.fontSize = "3rem";

      var im = dua(Math.floor(sisa / 60000));
      var is = dua(Math.floor((sisa % 60000) / 1000));
      setText(overlayCD, im + ":" + is);
    } else {
      overlay.style.display = "none";
      if (overlayNote) overlayNote.style.display = "none";
      modeIqomahActive = false;
      // Iqomah selesai -> tampilkan WAKTU SHOLAT
      sholatJudul = "WAKTU SHOLAT";
      sholatActive = true;
      sholatEnd = Date.now() + DURASI_SHOLAT;
      isNearAdzan = true;
    }
    return;
  }

  // 5 MENIT SEBELUM ADZAN (1 s.d. 300 detik)
  if (totalDetik <= 300 && totalDetik > 0) {
    isNearAdzan = true;
    stopStreaming();

    if (hariIni === 5 && next.n === "Dzuhur") {
      jumatOverlay.style.display = "flex";
      overlay.style.display = "none";
      setText(jumatCD, m + ":" + s);
    } else {
      overlay.style.display = "flex";
      jumatOverlay.style.display = "none";
      if (imgIqomahBg) imgIqomahBg.style.display = "block";
      setText(overlayStatus, "MENUJU ADZAN");
      overlayStatus.style.order = "0";
      overlayStatus.style.color = "#ffffff";
      overlayStatus.style.marginBottom = "0";
      if (overlayNote) overlayNote.style.display = "none";
      setText(overlayCD, m + ":" + s);
      overlayCD.style.color = "#ffffff";
    }
  }
  else {
    // KONDISI NORMAL
    overlay.style.display = "none";
    jumatOverlay.style.display = "none";
    isNearAdzan = false;
  }
}
setInterval(updateCountdown, 1000);
</script>

<!-- ================= HARI BESAR ISLAM ================= -->
<script type="text/javascript">
var hariBesar = [
  
  {n:"Awal Ramadhan",        m:2,  d:8},
  {n:"Nuzulul Qur'an",       m:2,  d:24},
  {n:"Idul Fitri",           m:3,  d:11},
  {n:"Idul Adha",            m:5,  d:17},
  {n:"Tahun Baru Islam",     m:6,  d:6},
  {n:"Maulid Nabi (ﷺ)",      m:8,  d:15},
  {n:"Isra Mi'raj Nabi (ﷺ)", m:1,  d:5},
];
function updateHariBesar() {
  var now = new Date();
  var dekat = null, sel = 9999, i, h, t, s;
  for (i = 0; i < hariBesar.length; i++) {
    h = hariBesar[i];
    t = new Date(now.getFullYear(), h.m - 1, h.d);
    if (t < now) t.setFullYear(t.getFullYear() + 1);
    s = Math.ceil((t - now) / 86400000);
    if (s < sel) { sel = s; dekat = h; }
  }
  var hbText = document.getElementById("hariBesarText");
  if (hbText && dekat) setText(hbText, dekat.n + " — " + sel + " hari lagi");
}
updateHariBesar();
</script>

<!-- ================= SLIDESHOW GAMBAR ================= -->
<script type="text/javascript">
// Slideshow berhenti selama live streaming aktif dan saat menjelang adzan/iqomah (isNearAdzan).
var bg = ["pengumuman1.jpg","pengumuman2.jpg","pengumuman3.jpg","pengumuman5.jpg","pengumuman6.jpg","pengumuman7.jpg","imam.jpg"];
var slideIdx = 0;

setInterval(function () {
  if (typeof isNearAdzan !== 'undefined' && isNearAdzan) return;
  if (typeof streamingModeActive !== 'undefined' && streamingModeActive) return;

  var imgTengah = document.getElementById('gambarTengah');
  if (imgTengah) {
    imgTengah.style.display = 'block';
    imgTengah.setAttribute('src', bg[slideIdx]);
  }
  slideIdx = (slideIdx + 1) % bg.length;
}, 15000);
</script>

<!-- ================= SUARA ADZAN OTOMATIS ================= -->
<script type="text/javascript">
var statusAdzan = {};
var namaSholat = ["subuh","dzuhur","ashar","maghrib","isya"];

setInterval(function () {
  if (!window.jadwal) return;
  var now = new Date();
  var jamSekarang = dua(now.getHours()) + ":" + dua(now.getMinutes());
  var i, w;
  for (i = 0; i < namaSholat.length; i++) {
    w = namaSholat[i];
    if (window.jadwal[w] === jamSekarang && !statusAdzan[w]) {
      statusAdzan[w] = true;
      var audio = document.getElementById("adzanAudio");
      if (audio) safePlay(audio);
    }
  }
}, 1000);

setInterval(function () {
  var n = new Date();
  if (n.getHours() === 0 && n.getMinutes() === 0) statusAdzan = {};
}, 60000);
</script>

</body>
</html>
