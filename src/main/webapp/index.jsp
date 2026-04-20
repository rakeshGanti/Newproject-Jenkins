<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <title>NexusShop — Premium Collection</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700;900&family=DM+Sans:wght@300;400;500;600&family=Space+Mono:wght@400;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">
  <style>
    :root {
      --bg: #080c10;
      --surface: #0f1318;
      --card: #131820;
      --border: rgba(255,255,255,0.06);
      --gold: #c9a84c;
      --gold2: #f0d080;
      --accent: #e8c46a;
      --text: #f0ece4;
      --muted: #7a8090;
      --red: #e05555;
      --green: #4caf7d;
      --radius: 16px;
      --container: 1280px;
    }

    *{box-sizing:border-box;margin:0;padding:0}
    html{scroll-behavior:smooth}
    body{
      font-family:'DM Sans',system-ui,sans-serif;
      background:var(--bg);
      color:var(--text);
      min-height:100vh;
      overflow-x:hidden;
      -webkit-font-smoothing:antialiased;
    }
    a{color:inherit;text-decoration:none}
    img{display:block}

    /* ───── NOISE OVERLAY ───── */
    body::before{
      content:'';
      position:fixed;inset:0;
      background-image:url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='0.03'/%3E%3C/svg%3E");
      pointer-events:none;z-index:999;opacity:.4;
    }

    .container{width:100%;max-width:var(--container);margin:0 auto;padding:0 28px}

    /* ───── HEADER ───── */
    header{
      position:sticky;top:0;z-index:100;
      background:rgba(8,12,16,0.85);
      backdrop-filter:blur(20px);
      border-bottom:1px solid var(--border);
    }
    .header-inner{
      display:flex;align-items:center;justify-content:space-between;
      padding:18px 0;gap:20px;
    }
    .brand{
      font-family:'Playfair Display',serif;
      font-weight:900;font-size:22px;
      letter-spacing:-0.01em;
    }
    .brand span{color:var(--gold)}

    nav ul{display:flex;gap:4px;list-style:none}
    nav ul li a{
      padding:8px 14px;border-radius:8px;
      font-size:14px;font-weight:500;color:var(--muted);
      transition:all .2s;
    }
    nav ul li a:hover{color:var(--text);background:rgba(255,255,255,0.05)}

    .search-bar{
      display:flex;align-items:center;gap:10px;
      background:var(--surface);
      border:1px solid var(--border);
      border-radius:999px;
      padding:9px 16px;
      min-width:260px;transition:border-color .2s;
    }
    .search-bar:focus-within{border-color:var(--gold)}
    .search-bar input{
      background:transparent;border:none;outline:none;
      color:var(--text);font-size:14px;font-family:inherit;width:100%;
    }
    .search-bar input::placeholder{color:var(--muted)}
    .search-bar button{background:none;border:none;color:var(--muted);cursor:pointer;font-size:14px}

    .header-actions{display:flex;align-items:center;gap:8px}
    .icon-btn{
      background:rgba(255,255,255,0.05);
      border:1px solid var(--border);
      border-radius:10px;
      width:40px;height:40px;
      display:inline-flex;align-items:center;justify-content:center;
      cursor:pointer;color:var(--muted);font-size:15px;
      transition:all .2s;
    }
    .icon-btn:hover{color:var(--text);border-color:rgba(255,255,255,0.15);background:rgba(255,255,255,0.08)}
    .cart-btn{
      display:inline-flex;align-items:center;gap:10px;
      background:var(--gold);color:#080c10;
      padding:10px 18px;border-radius:10px;font-weight:600;font-size:14px;
      cursor:pointer;transition:all .2s;border:none;
    }
    .cart-btn:hover{background:var(--gold2);transform:translateY(-1px)}
    .cart-badge{
      background:#080c10;color:var(--gold);
      font-size:11px;font-weight:700;
      width:20px;height:20px;border-radius:50%;
      display:inline-flex;align-items:center;justify-content:center;
    }
    .mobile-toggle{display:none;background:none;border:none;color:var(--text);font-size:20px;cursor:pointer}

    /* ───── HERO ───── */
    .hero{
      position:relative;overflow:hidden;
      min-height:88vh;
      display:flex;align-items:center;
    }
    .hero-bg{
      position:absolute;inset:0;
      background:
        radial-gradient(ellipse 80% 60% at 70% 50%, rgba(201,168,76,0.12) 0%, transparent 65%),
        radial-gradient(ellipse 50% 80% at 20% 80%, rgba(201,168,76,0.06) 0%, transparent 60%),
        url('https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=1600&q=80') center/cover no-repeat;
    }
    .hero-bg::after{
      content:'';position:absolute;inset:0;
      background:linear-gradient(105deg, rgba(8,12,16,0.97) 45%, rgba(8,12,16,0.5) 100%);
    }
    .hero-content{position:relative;z-index:2;max-width:640px}
    .hero-tag{
      display:inline-flex;align-items:center;gap:8px;
      background:rgba(201,168,76,0.12);
      border:1px solid rgba(201,168,76,0.3);
      color:var(--gold);
      padding:6px 14px;border-radius:999px;
      font-size:12px;font-weight:600;letter-spacing:.08em;
      text-transform:uppercase;margin-bottom:24px;
      animation:fadeUp .6s ease both;
    }
    .hero h1{
      font-family:'Playfair Display',serif;
      font-size:clamp(40px,6vw,72px);
      font-weight:900;line-height:1.08;
      letter-spacing:-0.03em;
      margin-bottom:20px;
      animation:fadeUp .6s .1s ease both;
    }
    .hero h1 em{
      font-style:italic;color:var(--gold);
    }
    .hero p{
      font-size:17px;line-height:1.7;color:var(--muted);
      max-width:480px;margin-bottom:36px;
      animation:fadeUp .6s .2s ease both;
    }
    .hero-btns{
      display:flex;gap:12px;flex-wrap:wrap;
      animation:fadeUp .6s .3s ease both;
    }
    .btn-gold{
      display:inline-flex;align-items:center;gap:10px;
      background:var(--gold);color:#080c10;
      padding:14px 28px;border-radius:12px;
      font-weight:700;font-size:15px;cursor:pointer;border:none;
      transition:all .25s;
    }
    .btn-gold:hover{background:var(--gold2);transform:translateY(-2px);box-shadow:0 20px 40px rgba(201,168,76,0.25)}
    .btn-outline{
      display:inline-flex;align-items:center;gap:10px;
      background:transparent;
      border:1px solid rgba(255,255,255,0.15);
      color:var(--text);
      padding:14px 28px;border-radius:12px;
      font-weight:600;font-size:15px;cursor:pointer;
      transition:all .25s;
    }
    .btn-outline:hover{border-color:rgba(255,255,255,0.3);background:rgba(255,255,255,0.05)}

    .hero-stats{
      position:relative;z-index:2;
      display:flex;gap:32px;margin-top:56px;
      animation:fadeUp .6s .4s ease both;
    }
    .stat-item{text-align:left}
    .stat-num{
      font-family:'Playfair Display',serif;
      font-size:32px;font-weight:700;color:var(--gold);
    }
    .stat-label{font-size:13px;color:var(--muted);margin-top:2px}

    /* ───── SECTION TITLES ───── */
    .section{padding:80px 0}
    .sec-label{
      display:inline-block;
      font-family:'Space Mono',monospace;
      font-size:11px;letter-spacing:.12em;text-transform:uppercase;
      color:var(--gold);margin-bottom:12px;
    }
    .sec-title{
      font-family:'Playfair Display',serif;
      font-size:clamp(28px,4vw,42px);
      font-weight:700;line-height:1.15;
      margin-bottom:8px;
    }
    .sec-sub{color:var(--muted);font-size:15px;line-height:1.6}

    /* ───── CATEGORIES ───── */
    .categories-grid{
      display:grid;
      grid-template-columns:repeat(6,1fr);
      gap:14px;margin-top:40px;
    }
    .cat-card{
      background:var(--card);
      border:1px solid var(--border);
      border-radius:var(--radius);
      padding:24px 16px;text-align:center;
      cursor:pointer;
      transition:all .25s;
      position:relative;overflow:hidden;
    }
    .cat-card::before{
      content:'';position:absolute;inset:0;
      background:linear-gradient(135deg,rgba(201,168,76,0.08),transparent);
      opacity:0;transition:opacity .25s;
    }
    .cat-card:hover::before{opacity:1}
    .cat-card:hover{border-color:rgba(201,168,76,0.4);transform:translateY(-4px);box-shadow:0 20px 40px rgba(0,0,0,0.4)}
    .cat-icon{
      width:52px;height:52px;border-radius:14px;
      background:rgba(201,168,76,0.1);
      border:1px solid rgba(201,168,76,0.2);
      display:flex;align-items:center;justify-content:center;
      margin:0 auto 12px;font-size:20px;color:var(--gold);
    }
    .cat-card h4{font-size:14px;font-weight:600;color:var(--text)}
    .cat-card p{font-size:12px;color:var(--muted);margin-top:4px}

    /* ───── PRODUCTS ───── */
    .products-header{
      display:flex;align-items:flex-end;justify-content:space-between;
      margin-bottom:36px;gap:20px;
    }
    .filter-pills{display:flex;gap:8px;flex-wrap:wrap}
    .pill{
      padding:8px 16px;border-radius:999px;
      font-size:13px;font-weight:500;cursor:pointer;
      border:1px solid var(--border);background:transparent;color:var(--muted);
      transition:all .2s;
    }
    .pill.active,.pill:hover{
      background:var(--gold);color:#080c10;border-color:var(--gold);font-weight:600;
    }
    .products-grid{
      display:grid;
      grid-template-columns:repeat(4,1fr);
      gap:20px;
    }
    .product{
      background:var(--card);
      border:1px solid var(--border);
      border-radius:var(--radius);
      overflow:hidden;
      display:flex;flex-direction:column;
      transition:all .3s;
      position:relative;
    }
    .product:hover{border-color:rgba(201,168,76,0.3);transform:translateY(-6px);box-shadow:0 32px 64px rgba(0,0,0,0.5)}
    .product-img{
      position:relative;overflow:hidden;height:220px;
    }
    .product-img img{
      width:100%;height:100%;object-fit:cover;
      transition:transform .5s ease;
    }
    .product:hover .product-img img{transform:scale(1.07)}
    .product-badge{
      position:absolute;top:12px;left:12px;
      padding:5px 10px;border-radius:8px;
      font-size:11px;font-weight:700;letter-spacing:.04em;
    }
    .badge-new{background:var(--green);color:#fff}
    .badge-sale{background:var(--red);color:#fff}
    .product-wish{
      position:absolute;top:12px;right:12px;
      width:36px;height:36px;border-radius:10px;
      background:rgba(8,12,16,0.7);backdrop-filter:blur(8px);
      border:1px solid rgba(255,255,255,0.1);
      display:flex;align-items:center;justify-content:center;
      cursor:pointer;color:var(--muted);font-size:14px;
      transition:all .2s;opacity:0;
    }
    .product:hover .product-wish{opacity:1}
    .product-wish:hover{color:#e05555;border-color:#e05555}
    .product-body{padding:16px;flex:1;display:flex;flex-direction:column;gap:8px}
    .product-cat{
      font-size:11px;font-weight:600;color:var(--gold);
      letter-spacing:.07em;text-transform:uppercase;
    }
    .product h5{font-size:15px;font-weight:600;line-height:1.3}
    .stars{color:#c9a84c;font-size:12px;letter-spacing:1px}
    .reviews-count{color:var(--muted);font-size:12px;margin-left:4px}
    .price-row{display:flex;align-items:baseline;gap:8px;margin-top:auto}
    .price{
      font-family:'Playfair Display',serif;
      font-size:20px;font-weight:700;color:var(--text);
    }
    .old-price{font-size:13px;color:var(--muted);text-decoration:line-through}
    .product-footer{padding:12px 16px 16px;display:flex;gap:10px}
    .add-btn{
      flex:1;background:rgba(201,168,76,0.12);
      border:1px solid rgba(201,168,76,0.3);
      color:var(--gold);padding:11px;border-radius:10px;
      cursor:pointer;font-weight:600;font-size:14px;
      font-family:inherit;transition:all .2s;
    }
    .add-btn:hover{background:var(--gold);color:#080c10;border-color:var(--gold)}

    /* ───── DEALS BANNER ───── */
    .deal-section{
      background:linear-gradient(135deg, #0f1318 0%, #131820 100%);
      border:1px solid var(--border);
      border-radius:24px;overflow:hidden;
      display:grid;grid-template-columns:1fr 1fr;
      position:relative;
    }
    .deal-section::before{
      content:'';position:absolute;
      top:-100px;right:200px;
      width:500px;height:500px;
      background:radial-gradient(circle,rgba(201,168,76,0.1) 0%,transparent 60%);
      pointer-events:none;
    }
    .deal-img{
      position:relative;overflow:hidden;min-height:400px;
    }
    .deal-img img{width:100%;height:100%;object-fit:cover}
    .deal-img::after{
      content:'';position:absolute;
      right:0;top:0;bottom:0;width:80px;
      background:linear-gradient(to right,transparent,#0f1318);
    }
    .deal-content{padding:56px 48px;display:flex;flex-direction:column;justify-content:center;position:relative;z-index:1}
    .deal-tag{
      display:inline-flex;align-items:center;gap:6px;
      background:rgba(224,85,85,0.15);border:1px solid rgba(224,85,85,0.3);
      color:#e05555;padding:6px 14px;border-radius:999px;
      font-size:12px;font-weight:700;letter-spacing:.07em;text-transform:uppercase;
      width:fit-content;margin-bottom:20px;
    }
    .deal-content h2{
      font-family:'Playfair Display',serif;
      font-size:38px;font-weight:900;line-height:1.1;margin-bottom:12px;
    }
    .deal-content p{color:var(--muted);font-size:15px;line-height:1.6;margin-bottom:28px}
    .timer{display:flex;gap:12px;margin-bottom:28px}
    .time-box{
      background:rgba(255,255,255,0.04);
      border:1px solid var(--border);
      border-radius:12px;padding:14px 18px;text-align:center;min-width:70px;
    }
    .time-val{
      font-family:'Space Mono',monospace;
      font-size:26px;font-weight:700;color:var(--gold);line-height:1;
    }
    .time-lbl{font-size:11px;color:var(--muted);margin-top:4px;letter-spacing:.05em}
    .deal-price{display:flex;align-items:center;gap:14px;margin-bottom:24px}
    .deal-price .price{font-size:36px}
    .discount-badge{
      background:var(--red);color:white;
      padding:6px 12px;border-radius:8px;font-size:14px;font-weight:700;
    }

    /* ───── FEATURED STRIP ───── */
    .features-strip{
      display:grid;grid-template-columns:repeat(4,1fr);
      gap:1px;background:var(--border);
      border:1px solid var(--border);border-radius:16px;overflow:hidden;
    }
    .feature-item{
      background:var(--card);padding:28px 24px;
      display:flex;align-items:center;gap:16px;
    }
    .feature-icon{
      width:44px;height:44px;border-radius:12px;
      background:rgba(201,168,76,0.1);
      display:flex;align-items:center;justify-content:center;
      color:var(--gold);font-size:18px;flex-shrink:0;
    }
    .feature-title{font-size:14px;font-weight:600}
    .feature-sub{font-size:12px;color:var(--muted);margin-top:2px}

    /* ───── TESTIMONIALS ───── */
    .testimonials-grid{
      display:grid;grid-template-columns:repeat(3,1fr);
      gap:18px;margin-top:40px;
    }
    .testimonial{
      background:var(--card);border:1px solid var(--border);
      border-radius:var(--radius);padding:28px;
      transition:border-color .25s;
    }
    .testimonial:hover{border-color:rgba(201,168,76,0.25)}
    .test-quote{
      font-size:32px;line-height:1;color:var(--gold);
      font-family:'Playfair Display',serif;margin-bottom:12px;
    }
    .test-text{font-size:14px;line-height:1.7;color:var(--muted);margin-bottom:20px}
    .test-author{display:flex;align-items:center;gap:12px}
    .test-avatar{
      width:44px;height:44px;border-radius:50%;
      object-fit:cover;border:2px solid rgba(201,168,76,0.3);
    }
    .test-name{font-weight:600;font-size:14px}
    .test-role{font-size:12px;color:var(--muted)}
    .test-stars{color:var(--gold);font-size:12px;margin-bottom:4px}

    /* ───── NEWSLETTER ───── */
    .newsletter{
      background:linear-gradient(135deg, #131820, #1a1f28);
      border:1px solid var(--border);border-radius:24px;
      padding:64px;text-align:center;position:relative;overflow:hidden;
    }
    .newsletter::before{
      content:'';position:absolute;
      top:-120px;left:50%;transform:translateX(-50%);
      width:600px;height:400px;
      background:radial-gradient(ellipse,rgba(201,168,76,0.1) 0%,transparent 60%);
      pointer-events:none;
    }
    .newsletter h2{
      font-family:'Playfair Display',serif;
      font-size:36px;font-weight:700;margin-bottom:12px;
      position:relative;
    }
    .newsletter p{color:var(--muted);margin-bottom:32px;font-size:15px;position:relative}
    .newsletter-form{
      display:flex;gap:12px;justify-content:center;flex-wrap:wrap;
      position:relative;
    }
    .newsletter-form input{
      background:rgba(255,255,255,0.05);
      border:1px solid var(--border);border-radius:12px;
      color:var(--text);font-family:inherit;font-size:14px;
      padding:14px 20px;width:320px;max-width:100%;outline:none;
      transition:border-color .2s;
    }
    .newsletter-form input:focus{border-color:var(--gold)}
    .newsletter-form input::placeholder{color:var(--muted)}
    #newsletterMsg{margin-top:16px;font-size:14px;display:none}

    /* ───── FOOTER ───── */
    footer{
      padding:56px 0 32px;
      border-top:1px solid var(--border);
    }
    .footer-grid{
      display:grid;grid-template-columns:1.5fr 1fr 1fr 1fr;
      gap:48px;margin-bottom:48px;
    }
    .footer-brand{
      font-family:'Playfair Display',serif;
      font-size:22px;font-weight:900;margin-bottom:12px;
    }
    .footer-brand span{color:var(--gold)}
    .footer-desc{font-size:14px;color:var(--muted);line-height:1.7;margin-bottom:20px}
    .social-links{display:flex;gap:8px}
    .social-btn{
      width:38px;height:38px;border-radius:10px;
      background:rgba(255,255,255,0.05);
      border:1px solid var(--border);
      display:flex;align-items:center;justify-content:center;
      color:var(--muted);font-size:14px;
      transition:all .2s;
    }
    .social-btn:hover{color:var(--gold);border-color:rgba(201,168,76,0.4);background:rgba(201,168,76,0.08)}
    .footer-col-title{font-size:13px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:var(--text);margin-bottom:18px}
    .footer-links{display:flex;flex-direction:column;gap:10px}
    .footer-links a{font-size:14px;color:var(--muted);transition:color .2s}
    .footer-links a:hover{color:var(--gold)}
    .footer-bottom{
      border-top:1px solid var(--border);padding-top:24px;
      display:flex;justify-content:space-between;align-items:center;
      font-size:13px;color:var(--muted);flex-wrap:wrap;gap:12px;
    }

    /* ───── MOBILE MENU ───── */
    #mobileMenu{
      display:none;
      background:var(--surface);
      border-top:1px solid var(--border);
    }
    #mobileMenu nav ul{flex-direction:column;padding:16px 0;gap:4px}
    #mobileMenu nav ul li a{padding:10px 16px;display:block;border-radius:8px;color:var(--text)}

    /* ───── ANIMATIONS ───── */
    @keyframes fadeUp{
      from{opacity:0;transform:translateY(24px)}
      to{opacity:1;transform:translateY(0)}
    }
    @keyframes shimmer{
      0%{background-position:-200% center}
      100%{background-position:200% center}
    }

    /* ───── RESPONSIVE ───── */
    @media(max-width:1200px){
      .categories-grid{grid-template-columns:repeat(3,1fr)}
      .products-grid{grid-template-columns:repeat(3,1fr)}
      .footer-grid{grid-template-columns:1fr 1fr;gap:32px}
    }
    @media(max-width:900px){
      nav{display:none}
      .search-bar{min-width:180px}
      .mobile-toggle{display:block}
      .products-grid{grid-template-columns:repeat(2,1fr)}
      .categories-grid{grid-template-columns:repeat(2,1fr)}
      .deal-section{grid-template-columns:1fr}
      .deal-img{min-height:260px}
      .testimonials-grid{grid-template-columns:1fr}
      .features-strip{grid-template-columns:repeat(2,1fr)}
    }
    @media(max-width:600px){
      .hero h1{font-size:36px}
      .products-grid{grid-template-columns:1fr}
      .categories-grid{grid-template-columns:repeat(2,1fr)}
      .newsletter{padding:36px 24px}
      .footer-grid{grid-template-columns:1fr}
      .hero-stats{flex-wrap:wrap;gap:20px}
      .features-strip{grid-template-columns:1fr}
    }
  </style>
</head>
<body>

<!-- HEADER -->
<header>
  <div class="container header-inner">
    <div style="display:flex;align-items:center;gap:16px">
      <button class="mobile-toggle" id="mobileToggle"><i class="fas fa-bars"></i></button>
      <a class="brand" href="#">Nexus<span>Shop</span></a>
    </div>
    <nav>
      <ul>
        <li><a href="#">Home</a></li>
        <li><a href="#">Categories</a></li>
        <li><a href="#">Trending</a></li>
        <li><a href="#deals">Deals</a></li>
        <li><a href="#">About</a></li>
      </ul>
    </nav>
    <div style="display:flex;align-items:center;gap:10px">
      <div class="search-bar">
        <i class="fas fa-search" style="color:var(--muted);font-size:13px"></i>
        <input type="search" id="searchInput" placeholder="Search products…">
        <button onclick="filterProducts(document.getElementById('searchInput').value)"></button>
      </div>
      <div class="header-actions">
        <button class="icon-btn" title="Account"><i class="far fa-user"></i></button>
        <button class="icon-btn" title="Wishlist"><i class="far fa-heart"></i></button>
        <button class="cart-btn" id="cartBtn">
          <i class="fas fa-shopping-bag"></i>
          Cart
          <span class="cart-badge" id="cartCount">0</span>
        </button>
      </div>
    </div>
  </div>
  <div id="mobileMenu">
    <div class="container">
      <nav><ul>
        <li><a href="#">Home</a></li>
        <li><a href="#">Categories</a></li>
        <li><a href="#">Trending</a></li>
        <li><a href="#deals">Deals</a></li>
        <li><a href="#">About</a></li>
      </ul></nav>
    </div>
  </div>
</header>

<main>

<!-- HERO -->
<section class="hero">
  <div class="hero-bg"></div>
  <div class="container">
    <div class="hero-content">
      <div class="hero-tag"><i class="fas fa-star"></i> Summer 2025 Collection</div>
      <h1>Discover <em>Premium</em><br>Products Crafted<br>for You</h1>
      <p>Explore exclusive collections in fashion, technology and lifestyle — with fast delivery and unbeatable deals just for you.</p>
      <div class="hero-btns">
        <button class="btn-gold" id="shopNow">Shop Now <i class="fas fa-arrow-right"></i></button>
        <button class="btn-outline" id="exploreDeals">View Deals <i class="fas fa-fire"></i></button>
      </div>
      <div class="hero-stats">
        <div class="stat-item">
          <div class="stat-num">50K+</div>
          <div class="stat-label">Happy Customers</div>
        </div>
        <div class="stat-item">
          <div class="stat-num">8K+</div>
          <div class="stat-label">Products</div>
        </div>
        <div class="stat-item">
          <div class="stat-num">4.9★</div>
          <div class="stat-label">Average Rating</div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- FEATURES STRIP -->
<div class="container" style="padding-top:48px;padding-bottom:0">
  <div class="features-strip">
    <div class="feature-item">
      <div class="feature-icon"><i class="fas fa-shipping-fast"></i></div>
      <div><div class="feature-title">Free Delivery</div><div class="feature-sub">On orders over $50</div></div>
    </div>
    <div class="feature-item">
      <div class="feature-icon"><i class="fas fa-undo-alt"></i></div>
      <div><div class="feature-title">Easy Returns</div><div class="feature-sub">30-day return policy</div></div>
    </div>
    <div class="feature-item">
      <div class="feature-icon"><i class="fas fa-lock"></i></div>
      <div><div class="feature-title">Secure Payment</div><div class="feature-sub">100% protected</div></div>
    </div>
    <div class="feature-item">
      <div class="feature-icon"><i class="fas fa-headset"></i></div>
      <div><div class="feature-title">24/7 Support</div><div class="feature-sub">Always here to help</div></div>
    </div>
  </div>
</div>

<!-- CATEGORIES -->
<section class="section container">
  <div>
    <div class="sec-label">Browse</div>
    <h2 class="sec-title">Shop by Category</h2>
    <p class="sec-sub">Find exactly what you're looking for across our curated collections.</p>
  </div>
  <div class="categories-grid" id="categoriesGrid"></div>
</section>

<!-- PRODUCTS -->
<section class="section container">
  <div class="products-header">
    <div>
      <div class="sec-label">Trending</div>
      <h2 class="sec-title">Popular Picks</h2>
    </div>
    <div class="filter-pills">
      <button class="pill active" onclick="filterAll(this)">All</button>
      <button class="pill" onclick="filterCat(this,'phones')">Phones</button>
      <button class="pill" onclick="filterCat(this,'laptops')">Laptops</button>
      <button class="pill" onclick="filterCat(this,'gadgets')">Gadgets</button>
      <button class="pill" onclick="filterCat(this,'accessories')">Accessories</button>
    </div>
  </div>
  <div class="products-grid" id="productsGrid"></div>
</section>

<!-- DEALS -->
<section id="deals" class="section container">
  <div class="sec-label" style="margin-bottom:24px">Flash Sale</div>
  <div class="deal-section">
    <div class="deal-img">
      <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80" alt="MacBook Deal">
    </div>
    <div class="deal-content">
      <div class="deal-tag"><i class="fas fa-bolt"></i> Limited Time Offer</div>
      <h2>MacBook Air M2<br>— At Its Best Price</h2>
      <p>Thin, light, and blazing fast. M2 chip with 18-hour battery life — now at an exclusive flash sale price.</p>
      <div class="timer">
        <div class="time-box"><div class="time-val" id="dealDays">01</div><div class="time-lbl">Days</div></div>
        <div class="time-box"><div class="time-val" id="dealHours">00</div><div class="time-lbl">Hours</div></div>
        <div class="time-box"><div class="time-val" id="dealMinutes">00</div><div class="time-lbl">Mins</div></div>
        <div class="time-box"><div class="time-val" id="dealSeconds">00</div><div class="time-lbl">Secs</div></div>
      </div>
      <div class="deal-price">
        <div class="price">$999 <span class="old-price" style="font-size:16px">$1,199</span></div>
        <div class="discount-badge">-17% OFF</div>
      </div>
      <p style="font-size:14px;color:var(--muted);margin-bottom:20px">⚡ Only <strong style="color:var(--text)">12</strong> items left at this price!</p>
      <button class="btn-gold" id="buyDeal">Add to Cart <i class="fas fa-shopping-bag"></i></button>
    </div>
  </div>
</section>

<!-- TESTIMONIALS -->
<section class="section container">
  <div style="text-align:center">
    <div class="sec-label">Reviews</div>
    <h2 class="sec-title">What Customers Say</h2>
    <p class="sec-sub">Trusted by thousands of happy shoppers worldwide.</p>
  </div>
  <div class="testimonials-grid">
    <div class="testimonial">
      <div class="test-quote">"</div>
      <div class="test-stars">★★★★★</div>
      <p class="test-text">Fast shipping and exceptional customer service. The product quality far exceeded my expectations. Will definitely shop here again!</p>
      <div class="test-author">
        <img class="test-avatar" src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80" alt="Ava">
        <div><div class="test-name">Ava Martin</div><div class="test-role">Verified Buyer</div></div>
      </div>
    </div>
    <div class="testimonial">
      <div class="test-quote">"</div>
      <div class="test-stars">★★★★★</div>
      <p class="test-text">Great selection, smooth checkout, and the packaging was really premium. Got exactly what I ordered. Highly recommend NexusShop!</p>
      <div class="test-author">
        <img class="test-avatar" src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=80&q=80" alt="Michael">
        <div><div class="test-name">Michael Lee</div><div class="test-role">Frequent Buyer</div></div>
      </div>
    </div>
    <div class="testimonial">
      <div class="test-quote">"</div>
      <div class="test-stars">★★★★☆</div>
      <p class="test-text">Amazing deals and very responsive support team. The app makes browsing and purchasing super easy. Love this store!</p>
      <div class="test-author">
        <img class="test-avatar" src="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=80&q=80" alt="Sara">
        <div><div class="test-name">Sara Johnson</div><div class="test-role">Premium Member</div></div>
      </div>
    </div>
  </div>
</section>

<!-- NEWSLETTER -->
<section class="section container">
  <div class="newsletter">
    <div class="sec-label">Newsletter</div>
    <h2>Stay Ahead of the Curve</h2>
    <p>Subscribe to receive exclusive deals, early access drops and style inspiration.</p>
    <form class="newsletter-form" id="newsletterForm" onsubmit="return false">
      <input type="email" id="newsletterEmail" placeholder="Enter your email address" required>
      <button class="btn-gold" id="subscribeBtn">Subscribe <i class="fas fa-arrow-right"></i></button>
    </form>
    <div id="newsletterMsg"></div>
  </div>
</section>

</main>

<!-- FOOTER -->
<footer>
  <div class="container">
    <div class="footer-grid">
      <div>
        <div class="footer-brand">Nexus<span>Shop</span></div>
        <p class="footer-desc">A modern premium e-commerce experience built with passion for design and quality products curated just for you.</p>
        <div class="social-links">
          <a class="social-btn" href="#"><i class="fab fa-facebook-f"></i></a>
          <a class="social-btn" href="#"><i class="fab fa-twitter"></i></a>
          <a class="social-btn" href="#"><i class="fab fa-instagram"></i></a>
          <a class="social-btn" href="#"><i class="fab fa-youtube"></i></a>
        </div>
      </div>
      <div>
        <div class="footer-col-title">Company</div>
        <div class="footer-links">
          <a href="#">About Us</a>
          <a href="#">Careers</a>
          <a href="#">Press</a>
          <a href="#">Blog</a>
        </div>
      </div>
      <div>
        <div class="footer-col-title">Support</div>
        <div class="footer-links">
          <a href="#">Help Center</a>
          <a href="#">Shipping Info</a>
          <a href="#">Returns</a>
          <a href="#">Contact Us</a>
        </div>
      </div>
      <div>
        <div class="footer-col-title">Legal</div>
        <div class="footer-links">
          <a href="#">Privacy Policy</a>
          <a href="#">Terms of Service</a>
          <a href="#">Cookie Policy</a>
          <a href="#">Sitemap</a>
        </div>
      </div>
    </div>
    <div class="footer-bottom">
      <div>© <span id="year"></span> NexusShop. All rights reserved.</div>
      <div style="display:flex;gap:8px;align-items:center;color:var(--muted)">
        <i class="fab fa-cc-visa" style="font-size:20px"></i>
        <i class="fab fa-cc-mastercard" style="font-size:20px"></i>
        <i class="fab fa-cc-paypal" style="font-size:20px"></i>
        <i class="fab fa-cc-apple-pay" style="font-size:20px"></i>
      </div>
    </div>
  </div>
</footer>

<script>
const CATEGORIES = [
  {id:'phones',name:'Smartphones',icon:'fa-mobile-alt',count:'120+ items'},
  {id:'laptops',name:'Laptops',icon:'fa-laptop',count:'85+ items'},
  {id:'clothing',name:'Clothing',icon:'fa-tshirt',count:'200+ items'},
  {id:'gadgets',name:'Gadgets',icon:'fa-headphones',count:'150+ items'},
  {id:'footwear',name:'Footwear',icon:'fa-shoe-prints',count:'90+ items'},
  {id:'accessories',name:'Accessories',icon:'fa-watch',count:'180+ items'}
];

const PRODUCTS = [
  {id:1,title:'iPhone 14 Pro Max',price:1099,oldPrice:1199,rating:5,reviews:128,badge:'New',img:'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=600&q=80',category:'phones'},
  {id:2,title:'MacBook Pro 14"',price:1999,rating:4,reviews:86,img:'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80',category:'laptops'},
  {id:3,title:'Apple Watch Series 8',price:349,oldPrice:399,rating:5,reviews:214,badge:'Sale',img:'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=600&q=80',category:'accessories'},
  {id:4,title:'Nike Air Max 270',price:150,rating:4,reviews:53,img:'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=600&q=80',category:'footwear'},
  {id:5,title:'Sony A7 IV Camera',price:2499,rating:5,reviews:42,img:'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80',category:'gadgets'},
  {id:6,title:'Chanel No. 5',price:120,rating:5,reviews:189,img:'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80',category:'accessories'},
  {id:7,title:'Travel Backpack Pro',price:79,oldPrice:99,rating:4,reviews:67,img:'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80',category:'accessories'},
  {id:8,title:'Sony WH-1000XM5',price:399,rating:5,reviews:156,img:'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=600&q=80',category:'gadgets'}
];

let cartCount=0;

function escHtml(t){return String(t).replace(/[&<>"']/g,s=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[s]))}

function renderCategories(){
  const g=document.getElementById('categoriesGrid');
  g.innerHTML='';
  CATEGORIES.forEach(c=>{
    const el=document.createElement('div');
    el.className='cat-card';
    el.innerHTML=`<div class="cat-icon"><i class="fas ${c.icon}"></i></div><h4>${c.name}</h4><p>${c.count}</p>`;
    el.onclick=()=>{
      document.getElementById('searchInput').value=c.name;
      filterProducts(c.name);
      document.getElementById('productsGrid').scrollIntoView({behavior:'smooth',block:'start'});
    };
    g.appendChild(el);
  });
}

function renderProducts(list){
  const g=document.getElementById('productsGrid');
  g.innerHTML='';
  if(!list.length){g.innerHTML='<div style="grid-column:1/-1;text-align:center;padding:48px;color:var(--muted)">No products found.</div>';return;}
  list.forEach(p=>{
    const el=document.createElement('article');
    el.className='product';
    const badgeHtml=p.badge?`<span class="product-badge ${p.badge==='New'?'badge-new':'badge-sale'}">${p.badge}</span>`:'';
    const oldHtml=p.oldPrice?`<span class="old-price">$${p.oldPrice}</span>`:'';
    el.innerHTML=`
      <div class="product-img">
        <img src="${p.img}" alt="${escHtml(p.title)}" loading="lazy">
        ${badgeHtml}
        <button class="product-wish" aria-label="Wishlist"><i class="far fa-heart"></i></button>
      </div>
      <div class="product-body">
        <div class="product-cat">${p.category}</div>
        <h5>${escHtml(p.title)}</h5>
        <div><span class="stars">${'★'.repeat(p.rating)}${'☆'.repeat(5-p.rating)}</span><span class="reviews-count">(${p.reviews})</span></div>
        <div class="price-row"><span class="price">$${p.price.toLocaleString()}</span>${oldHtml}</div>
      </div>
      <div class="product-footer">
        <button class="add-btn" data-id="${p.id}"><i class="fas fa-bag-shopping"></i> Add to Cart</button>
      </div>`;
    g.appendChild(el);
  });
  g.querySelectorAll('.add-btn').forEach(btn=>{
    btn.addEventListener('click',()=>{
      addToCart(Number(btn.dataset.id));
      btn.innerHTML='✓ Added!';btn.disabled=true;
      btn.style.background='var(--gold)';btn.style.color='#080c10';btn.style.borderColor='var(--gold)';
      setTimeout(()=>{btn.innerHTML='<i class="fas fa-bag-shopping"></i> Add to Cart';btn.disabled=false;btn.style.cssText='';},1500);
    });
  });
}

function addToCart(id){
  cartCount++;
  document.getElementById('cartCount').textContent=cartCount;
}

function filterProducts(q){
  const query=(q||'').trim().toLowerCase();
  renderProducts(query?PRODUCTS.filter(p=>p.title.toLowerCase().includes(query)||p.category.toLowerCase().includes(query)):PRODUCTS);
}

function filterAll(el){
  document.querySelectorAll('.pill').forEach(p=>p.classList.remove('active'));
  el.classList.add('active');renderProducts(PRODUCTS);
}

function filterCat(el,cat){
  document.querySelectorAll('.pill').forEach(p=>p.classList.remove('active'));
  el.classList.add('active');renderProducts(PRODUCTS.filter(p=>p.category===cat));
}

// Search
document.getElementById('searchInput').addEventListener('keydown',e=>{if(e.key==='Enter')filterProducts(e.target.value)});

// Mobile menu
document.getElementById('mobileToggle').addEventListener('click',()=>{
  const m=document.getElementById('mobileMenu');
  m.style.display=m.style.display==='block'?'none':'block';
});

// Newsletter
document.getElementById('newsletterForm').addEventListener('submit',e=>{
  e.preventDefault();
  const email=document.getElementById('newsletterEmail').value.trim();
  const msg=document.getElementById('newsletterMsg');
  if(!email||!email.includes('@')){msg.style.display='block';msg.style.color='#e05555';msg.textContent='Please enter a valid email address.';return;}
  msg.style.display='block';msg.style.color='var(--gold)';
  msg.textContent='🎉 You\'re subscribed! Welcome to NexusShop.';
  document.getElementById('newsletterEmail').value='';
  setTimeout(()=>msg.style.display='none',3500);
});

// Countdown
(function(){
  const target=new Date(Date.now()+(24*60+36)*60*1000);
  const tick=()=>{
    const d=target-new Date();
    if(d<=0)return;
    document.getElementById('dealDays').textContent=String(Math.floor(d/(24*3600*1000))).padStart(2,'0');
    document.getElementById('dealHours').textContent=String(Math.floor((d%(24*3600*1000))/(3600*1000))).padStart(2,'0');
    document.getElementById('dealMinutes').textContent=String(Math.floor((d%(3600*1000))/(60*1000))).padStart(2,'0');
    document.getElementById('dealSeconds').textContent=String(Math.floor((d%(60*1000))/1000)).padStart(2,'0');
  };tick();setInterval(tick,1000);
})();

// Buttons
document.getElementById('shopNow').onclick=()=>document.getElementById('productsGrid').scrollIntoView({behavior:'smooth'});
document.getElementById('exploreDeals').onclick=()=>document.getElementById('deals').scrollIntoView({behavior:'smooth'});
document.getElementById('buyDeal').onclick=()=>{cartCount++;document.getElementById('cartCount').textContent=cartCount;const b=document.getElementById('buyDeal');b.textContent='✓ Added to Cart!';setTimeout(()=>{b.innerHTML='Add to Cart <i class="fas fa-shopping-bag"></i>';},1500);};

// Init
renderCategories();
renderProducts(PRODUCTS);
document.getElementById('year').textContent=new Date().getFullYear();
</script>
</body>
</html>
