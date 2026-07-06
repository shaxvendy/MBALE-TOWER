<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SHAX | Digital Studio</title>

<style>

/* RESET */
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial;
scroll-behavior:smooth;
}

body{
background:#0b0f14;
color:white;
overflow-x:hidden;
position:relative;
}

/* ================= BETTER PROFESSIONAL BACKGROUND ================= */

/* gradient base */
body::before{
content:"";
position:fixed;
inset:0;
background:
radial-gradient(circle at 20% 20%, rgba(0,255,255,0.08), transparent 40%),
radial-gradient(circle at 80% 30%, rgba(255,0,255,0.06), transparent 40%),
radial-gradient(circle at 50% 80%, rgba(0,150,255,0.05), transparent 40%);
z-index:-2;
}

/* grid overlay */
body::after{
content:"";
position:fixed;
inset:0;
background-image:
linear-gradient(rgba(255,255,255,0.03) 1px, transparent 1px),
linear-gradient(90deg, rgba(255,255,255,0.03) 1px, transparent 1px);
background-size:60px 60px;
z-index:-1;
opacity:0.4;
}

/* floating glow orbs */
.bg-shape{
position:fixed;
width:250px;
height:250px;
border-radius:50%;
filter:blur(120px);
opacity:0.08;
z-index:-1;
animation:float 10s infinite ease-in-out;
}

.bg1{
background:cyan;
top:20%;
left:10%;
}

.bg2{
background:magenta;
top:60%;
left:70%;
}

/* ================= LOADER ================= */
#loader{
position:fixed;
inset:0;
background:#07090c;
display:flex;
flex-direction:column;
justify-content:center;
align-items:center;
z-index:9999;
animation:loaderOut 1s ease forwards;
animation-delay:2.8s;
}

#loader h1{
font-size:70px;
letter-spacing:6px;
background:linear-gradient(90deg,cyan,white,cyan);
-webkit-background-clip:text;
-webkit-text-fill-color:transparent;
animation:glow 1.5s infinite;
}

.loader-line{
width:220px;
height:4px;
background:#222;
margin-top:20px;
overflow:hidden;
border-radius:10px;
position:relative;
}

.loader-line::after{
content:"";
position:absolute;
width:40%;
height:100%;
background:cyan;
animation:slideLoad 1.2s infinite;
}

/* ================= NAV ================= */
nav{
display:flex;
justify-content:space-between;
padding:15px 30px;
background:rgba(0,0,0,0.6);
backdrop-filter:blur(12px);
position:sticky;
top:0;
z-index:1000;
animation:navDrop 1s ease;
border-bottom:1px solid rgba(255,255,255,0.05);
}

nav ul{
display:flex;
gap:20px;
list-style:none;
}

nav a{
color:white;
text-decoration:none;
transition:0.3s;
position:relative;
}

nav a:hover{
color:cyan;
transform:translateY(-2px);
}

/* ================= PAGES ================= */
.page{
min-height:100vh;
padding:90px 10%;
display:none;
opacity:0;
transform:translateY(30px);
transition:0.8s ease;
}

.page.active{
display:block;
animation:pageIn 0.8s ease forwards;
}

/* ================= HERO ================= */
.hero{
text-align:center;
margin-top:70px;
}

.hero h1{
font-size:65px;
background:linear-gradient(90deg,cyan,white);
-webkit-background-clip:text;
-webkit-text-fill-color:transparent;
animation:textPop 1.2s ease;
}

.hero p{
opacity:0.8;
margin-top:15px;
animation:fadeUp 1.4s ease;
}

/* ================= BUTTON ================= */
button{
padding:12px 25px;
margin-top:20px;
border:none;
background:linear-gradient(90deg,cyan,blue);
color:white;
cursor:pointer;
font-weight:bold;
border-radius:10px;
transition:0.3s;
position:relative;
overflow:hidden;
}

button:hover{
transform:scale(1.08);
box-shadow:0 0 25px cyan;
}

/* shine effect */
button::after{
content:"";
position:absolute;
top:0;
left:-100%;
width:100%;
height:100%;
background:rgba(255,255,255,0.2);
transition:0.5s;
}

button:hover::after{
left:100%;
}

/* ================= GRID ================= */
.grid{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
gap:20px;
margin-top:30px;
}

/* ================= CARDS ================= */
.card,.box{
background:rgba(255,255,255,0.05);
padding:25px;
border-radius:15px;
backdrop-filter:blur(10px);
border:1px solid rgba(255,255,255,0.1);
transition:0.5s;
opacity:0;
transform:translateY(60px) scale(0.95);
}

/* scroll reveal */
.show{
opacity:1 !important;
transform:translateY(0) scale(1) !important;
}

/* hover depth */
.card:hover,.box:hover{
transform:translateY(-12px) scale(1.05);
box-shadow:0 15px 30px rgba(0,255,255,0.15);
}

/* ================= INPUT ================= */
input,textarea{
width:60%;
padding:12px;
margin-top:10px;
border:none;
border-radius:8px;
background:#1a1a1a;
color:white;
transition:0.3s;
}

input:focus,textarea:focus{
outline:none;
box-shadow:0 0 12px cyan;
}

/* ================= ANIMATIONS ================= */
@keyframes glow{
0%{opacity:0.6}
50%{opacity:1}
100%{opacity:0.6}
}

@keyframes slideLoad{
0%{left:-40%}
100%{left:100%}
}

@keyframes loaderOut{
to{opacity:0;visibility:hidden;}
}

@keyframes pageIn{
from{opacity:0;transform:translateY(25px);}
to{opacity:1;transform:translateY(0);}
}

@keyframes textPop{
from{opacity:0;transform:translateY(-25px);}
to{opacity:1;transform:translateY(0);}
}

@keyframes fadeUp{
from{opacity:0;transform:translateY(20px);}
to{opacity:1;transform:translateY(0);}
}

@keyframes navDrop{
from{transform:translateY(-50px);opacity:0;}
to{transform:translateY(0);opacity:1;}
}

@keyframes float{
0%{transform:translateY(0)}
50%{transform:translateY(-30px)}
100%{transform:translateY(0)}
}

/* ================= MOBILE ================= */
@media(max-width:768px){
.hero h1{font-size:38px;}
input,textarea{width:90%;}
}

</style>
</head>

<body>

<!-- BACKGROUND GLOWS -->
<div class="bg-shape bg1"></div>
<div class="bg-shape bg2"></div>

<!-- LOADER -->
<div id="loader">
<h1>SHAX</h1>
<div class="loader-line"></div>
</div>

<!-- NAV -->
<nav>
<h2>SHAX</h2>
<ul>
<li><a onclick="showPage('home')">Home</a></li>
<li><a onclick="showPage('about')">About</a></li>
<li><a onclick="showPage('services')">Services</a></li>
<li><a onclick="showPage('portfolio')">Portfolio</a></li>
<li><a onclick="showPage('contact')">Contact</a></li>
</ul>
</nav>

<!-- HOME -->
<section id="home" class="page active">
<div class="hero">
<h1>SHAX DIGITAL STUDIO</h1>
<p>We design modern digital experiences with premium UI, motion, and performance.</p>
<button onclick="showPage('services')">Explore</button>
</div>
</section>

<!-- ABOUT -->
<section id="about" class="page">
<h1>About SHAX</h1>
<p class="reveal">We are a creative digital studio focused on innovation, design, and modern web experiences.</p>
</section>

<!-- SERVICES -->
<section id="services" class="page">
<h1>Services</h1>

<div class="grid">
<div class="card reveal">Web Design</div>
<div class="card reveal">Web Development</div>
<div class="card reveal">UI/UX Design</div>
<div class="card reveal">SEO Optimization</div>
</div>
</section>

<!-- PORTFOLIO -->
<section id="portfolio" class="page">
<h1>Portfolio</h1>

<div class="grid">
<div class="box reveal">E-Commerce Platform</div>
<div class="box reveal">School System</div>
<div class="box reveal">Business Website</div>
<div class="box reveal">Portfolio Design</div>
</div>
</section>

<!-- CONTACT -->
<section id="contact" class="page">
<h1>Contact SHAX</h1>

<input type="text" placeholder="Name"><br>
<input type="email" placeholder="Email"><br>
<textarea placeholder="Message"></textarea><br>

<button>Send Message</button>
</section>

<script>

function showPage(id){

document.querySelectorAll('.page').forEach(p=>{
p.classList.remove('active');
});

setTimeout(()=>{
document.getElementById(id).classList.add('active');
runScrollAnimations();
},150);

window.scrollTo({top:0,behavior:"smooth"});
}

/* SCROLL ANIMATION (UNCHANGED BUT ENHANCED VISUAL EFFECT) */
function runScrollAnimations(){
let elements=document.querySelectorAll(".reveal, .card, .box");

let observer=new IntersectionObserver(entries=>{
entries.forEach(entry=>{
if(entry.isIntersecting){
entry.target.classList.add("show");
}
});
},{threshold:0.12});

elements.forEach(el=>{
observer.observe(el);
});
}

runScrollAnimations();

</script>

</body>
</html>

