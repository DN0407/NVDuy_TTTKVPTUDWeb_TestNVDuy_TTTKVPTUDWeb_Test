<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phone Shop - Cửa hàng điện thoại chính hãng</title>

    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
      body {
        background-color: #f8f9fa;
      }
      .header {
        background: linear-gradient(135deg, #2c3e50, #3498db);
        padding: 15px 0;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
      }
      .header .logo {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        border: 3px solid #fff;
        transition: transform 0.3s ease;
      }
      .header .logo:hover {
        transform: scale(1.05);
      }
      .header .header-title {
        font-size: 32px;
        font-weight: 700;
        color: #fff;
        margin-left: 15px;
      }
      .header .form-control {
        border-radius: 20px;
        border: none;
        padding: 8px 20px;
      }
      .btn-custom {
        border-radius: 20px;
        padding: 8px 20px;
        background-color: #3498db;
        color: white;
        border: none;
        font-weight: 600;
        transition: all 0.3s ease;
      }
      .btn-custom:hover {
        background-color: #2980b9;
        color: white;
        transform: translateY(-2px);
      }
      .nav-container {
        position: sticky;
        top: 0;
        z-index: 1000;
        background: #fff;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        padding: 10px 0;
      }
      .nav-pills .nav-link {
        color: #333;
        font-weight: 600;
        border-radius: 25px;
        padding: 10px 25px;
        margin: 0 5px;
        transition: all 0.3s ease;
      }
      .nav-pills .nav-link:hover {
        background-color: #3498db;
        color: #fff !important;
        transform: translateY(-2px);
      }
      .banner-slider {
        width: 100%;
        margin: 0 auto;
        position: relative;
        height: 500px;
        overflow: hidden;
      }
      .banner-slider .carousel-inner, .banner-slider .carousel-item {
        height: 100%;
      }
      .banner-slider img {
        width: 100%;
        height: 100%;
        object-fit: cover;
      }

      #bannerCarousel .carousel-control-prev,
      #bannerCarousel .carousel-control-next {
          height: 45px;
          width: 45px;
          background-color: rgba(0, 0, 0, 0.4); 
          border-radius: 50%; 
          top: 50%;
          transform: translateY(-50%);
          opacity: 0.7;
          transition: all 0.3s ease;
      }
      #bannerCarousel .carousel-control-prev:hover,
      #bannerCarousel .carousel-control-next:hover {
          opacity: 1;
      }
      #bannerCarousel .carousel-control-prev { left: 20px; }
      #bannerCarousel .carousel-control-next { right: 20px; }
      
      #bannerCarousel .carousel-indicators {
          bottom: 15px;
      }
      #bannerCarousel .carousel-indicators li {
          background-color: #cccccc; 
          width: 12px;
          height: 12px;
          border-radius: 50%;
          margin: 0 6px;
          border: 1px solid rgba(255, 255, 255, 0.8);
          cursor: pointer;
          opacity: 0.8;
      }
      #bannerCarousel .carousel-indicators .active {
          background-color: #000000; 
          opacity: 1;
      }

      .news-grid {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        gap: 20px;
        padding: 20px 15px;
      }
      .news-item {
        position: relative;
        height: 200px;
        overflow: hidden;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        transition: transform 0.3s ease;
        background-color: #e9ecef; 
      }
      .news-item:hover { 
        transform: translateY(-5px);
      }
      .news-item img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.4s ease;
      }
      
      .news-item:hover img {
          transform: scale(1.1);
      }
      
      .product-card {
        border: 1px solid #eee;
        padding: 15px;
        border-radius: 10px;
        background-color: #fff;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        height: 420px;
        display: flex;
        flex-direction: column;
        margin: 10px 0;
        transition: transform 0.3s ease;
      }
      .product-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
      }
      .product-image {
        width: 100%;
        height: 200px;
        margin-bottom: 15px;
        overflow: hidden;
        border-radius: 8px;
      }
      .product-image img {
        width: 100%;
        height: 100%;
        object-fit: contain;
      }
      .product-card h4 {
        font-size: 1rem;
        margin: 10px 0;
        height: 40px;
        overflow: hidden;
        font-weight: bold;
      }
      .product-price {
        font-size: 1.1rem;
        font-weight: bold;
        color: #e74c3c;
      }
      .feature-badge {
        font-size: 0.8rem;
        padding: 3px 8px;
        margin: 2px;
        background-color: #f1f1f1;
        border-radius: 12px;
        color: #333;
      }
      .product-card .d-flex {
        margin-top: auto;
      }
      #productCarousel, #productSaleCarousel {
        padding: 0 50px;
      }
      .carousel-control-prev { left: -5px; }
      .carousel-control-next { right: -5px; }

      .footer {
        background-color: #333;
        color: #fff;
        padding: 20px 0;
      }
    </style>
</head>
<body>

<header class="header">
    <div class="container">
      <div class="d-flex align-items-center justify-content-between">
        <a href="${pageContext.request.contextPath}/home" class="d-flex align-items-center text-decoration-none">
          <img class="logo" src="${pageContext.request.contextPath}/images/logoshop.jpg" alt="Logo" />
          <h1 class="header-title">Phone Shop</h1>
        </a>
        <div class="d-flex align-items-center">
          <form class="form-inline mr-3" action="${pageContext.request.contextPath}/search" method="get">
            <div class="input-group">
              <input class="form-control" type="search" placeholder="Tìm kiếm sản phẩm..." aria-label="Search" name="keyword"/>
              <div class="input-group-append">
                <button class="btn btn-custom" type="submit" style="border-radius: 0 20px 20px 0;">
                  <i class="fas fa-search"></i> Tìm
                </button>
              </div>
            </div>
          </form>
          <c:if test="${sessionScope.account == null}">
            <%-- SỬA ĐƯỜNG DẪN ĐĂNG NHẬP --%>
            <a href="${pageContext.request.contextPath}/jsp/web/login.jsp" class="btn btn-custom mr-2">
              <i class="fas fa-sign-in-alt"></i> Đăng nhập
            </a>
            <%-- SỬA ĐƯỜNG DẪN ĐĂNG KÝ --%>
            <a href="${pageContext.request.contextPath}/jsp/web/register.jsp" class="btn btn-light" style="border-radius: 20px;">
                <i class="fas fa-user-plus"></i> Đăng ký
            </a>
          </c:if>
          <c:if test="${sessionScope.account != null}">
            <%-- SỬA ĐƯỜNG DẪN GIỎ HÀNG --%>
            <a href="${pageContext.request.contextPath}/jsp/web/cart.jsp" class="btn btn-custom position-relative mr-2">
                <i class="fas fa-shopping-cart"></i> Giỏ hàng
                <c:if test="${sessionScope.cartSize > 0}">
                    <span class="badge badge-danger position-absolute" style="top: -5px; right: -5px">${sessionScope.cartSize}</span>
                </c:if>
            </a>
            <div class="dropdown">
              <button class="btn btn-custom dropdown-toggle" type="button" data-toggle="dropdown">
                <i class="fas fa-user"></i> ${sessionScope.account.username}
              </button>
              <div class="dropdown-menu dropdown-menu-right">
                  <%-- SỬA ĐƯỜNG DẪN PROFILE --%>
                  <a class="dropdown-item" href="${pageContext.request.contextPath}/web/profile.jsp">Thông tin tài khoản</a>
                  <%-- SỬA ĐƯỜNG DẪN LỊCH SỬ ĐƠN HÀNG --%>
                  <a class="dropdown-item" href="${pageContext.request.contextPath}/web/order-history.jsp">Lịch sử đơn hàng</a>
                  <div class="dropdown-divider"></div>
                  <a class="dropdown-item" href="${pageContext.request.contextPath}/LogoutServlet">Đăng xuất</a>
              </div>
            </div>
          </c:if>
        </div>
      </div>
    </div>
</header>

<div class="nav-container">
  <div class="container">
    <nav class="nav nav-pills nav-justified" style="font-size: 0.9rem">
      <a class="nav-link" href="${pageContext.request.contextPath}/home"><i class="fas fa-home"></i> Trang Chủ</a>
      <%-- SỬA ĐƯỜNG DẪN SẢN PHẨM (trỏ đến trang tìm kiếm) --%>
      <a class="nav-link" href="${pageContext.request.contextPath}/search"><i class="fas fa-box"></i> Sản Phẩm</a>
      <a class="nav-link" href="#newest-products"><i class="fas fa-star"></i> Mới Nhất</a>
      <a class="nav-link" href="#sale-products"><i class="fas fa-percentage"></i> Khuyến Mãi</a>
      <%-- SỬA ĐƯỜNG DẪN GIỚI THIỆU --%>
      <a class="nav-link" href="${pageContext.request.contextPath}/jsp/web/introduce.jsp"><i class="fas fa-info-circle"></i> Giới Thiệu</a>
      <%-- SỬA ĐƯỜNG DẪN LIÊN HỆ --%>
      <a class="nav-link" href="${pageContext.request.contextPath}/jsp/web/contact.jsp"><i class="fas fa-phone"></i> Liên Hệ</a>
    </nav>
  </div>
</div>

<div class="container-fluid px-0">
  <div id="bannerCarousel" class="carousel slide banner-slider" data-ride="carousel">
    <ol class="carousel-indicators">
        <li data-target="#bannerCarousel" data-slide-to="0" class="active"></li>
        <li data-target="#bannerCarousel" data-slide-to="1"></li>
        <li data-target="#bannerCarousel" data-slide-to="2"></li>
    </ol>

    <div class="carousel-inner">
      <div class="carousel-item active">
        <img src="${pageContext.request.contextPath}/images/banner1.png" alt="Banner 1" />
      </div>
      <div class="carousel-item">
        <img src="${pageContext.request.contextPath}/images/banner2.jpg" alt="Banner 2" />
      </div>
      <div class="carousel-item">
        <img src="${pageContext.request.contextPath}/images/banner3.png" alt="Banner 3" />
      </div>
    </div>

    <a class="carousel-control-prev" href="#bannerCarousel" role="button" data-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        <span class="sr-only">Previous</span>
    </a>
    <a class="carousel-control-next" href="#bannerCarousel" role="button" data-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
        <span class="sr-only">Next</span>
    </a>
  </div>
</div>


<div class="container-fluid" id="news">
  <div class="news-grid">
    <div class="news-item">
      <img src="${pageContext.request.contextPath}/images/test1.jpg" alt="News 1" />
    </div>
    <div class="news-item">
      <img src="${pageContext.request.contextPath}/images/test2.jpg" alt="News 2" />
    </div>
    <div class="news-item">
      <img src="${pageContext.request.contextPath}/images/test3.png" alt="News 3" />
    </div>
    <div class="news-item">
      <img src="${pageContext.request.contextPath}/images/test4.jpg" alt="News 4" />
    </div>
  </div>
</div>

<div class="container mt-5" id="newest-products">
    <h2 class="btn btn-primary" style="border-radius: 40px; font-size: 20px; pointer-events: none;">
      <i class="fas fa-bolt"></i>&nbsp;Điện thoại mới nhất
    </h2>
    <div id="productCarousel" class="carousel slide" data-ride="carousel">
        <div class="carousel-inner">
            <c:forEach items="${productList}" var="p" varStatus="loop">
                <c:if test="${loop.index % 4 == 0}">
                    <div class="carousel-item ${loop.index == 0 ? 'active' : ''}">
                        <div class="row">
                </c:if>

                <div class="col-md-3">
                  <div class="product-card">
                    <div class="product-image">
                        <%-- Đường dẫn đến chi tiết sản phẩm --%>
                        <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
                            <img src="${pageContext.request.contextPath}/images/${p.image}" alt="${p.name}"/>
                        </a>
                    </div>
                    <h4 class="px-2">${p.name}</h4>
                    <div class="feature-badges mb-2 px-2">
                        <span class="feature-badge">8GB RAM</span>
                        <span class="feature-badge">128GB</span>
                        <span class="feature-badge">6.7"</span>
                    </div>
                    <p class="px-2">
                        <span class="product-price">
                            <fmt:formatNumber value="${p.price}" type="number" pattern="#,##0" /> VND
                        </span>
                        
                        <%-- HIỂN THỊ GIẢM GIÁ ĐỘNG --%>
                        <c:if test="${p.discountPercentag != null && p.discountPercentag > 0}">
                            <span class="badge badge-danger">Giảm <fmt:formatNumber value="${p.discountPercentag * 100}" type="number" maxFractionDigits="0"/>%</span>
                        </c:if>
                        <%-- HIỂN THỊ HẾT HÀNG --%>
                        <c:if test="${p.stock <= 0}">
                            <span class="badge badge-secondary">Hết hàng</span>
                        </c:if>
                    </p>
                    <div class="d-flex justify-content-between px-2 pb-2">
                      <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}" class="btn btn-primary">Chi tiết</a>
                      <a href="${pageContext.request.contextPath}/add-to-cart?id=${p.id}" class="btn btn-warning text-white"><i class="fas fa-shopping-cart"></i></a>
                    </div>
                  </div>
                </div>

                <c:if test="${loop.index % 4 == 3 or loop.last}">
                        </div>
                    </div>
                </c:if>
            </c:forEach>
        </div>
        <a class="carousel-control-prev" href="#productCarousel" role="button" data-slide="prev">
          <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        </a>
        <a class="carousel-control-next" href="#productCarousel" role="button" data-slide="next">
          <span class="carousel-control-next-icon" aria-hidden="true"></span>
        </a>
    </div>
</div>

<div class="container mt-5" id="sale-products">
    <h2 class="btn btn-danger" style="border-radius: 40px; font-size: 20px; pointer-events: none;">
        <i class="fas fa-fire"></i>&nbsp;Khuyến mãi hot
    </h2>
    <div id="productSaleCarousel" class="carousel slide" data-ride="carousel">
        <div class="carousel-inner">
            <c:forEach items="${productSale}" var="p" varStatus="loop">
                <c:if test="${loop.index % 4 == 0}">
                    <div class="carousel-item ${loop.index == 0 ? 'active' : ''}">
                        <div class="row">
                </c:if>

                <div class="col-md-3">
                  <div class="product-card">
                    <div class="product-image">
                        <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
                            <img src="${pageContext.request.contextPath}/images/${p.image}" alt="${p.name}"/>
                        </a>
                    </div>
                    <h4 class="px-2">${p.name}</h4>
                    <div class="feature-badges mb-2 px-2">
                        <span class="feature-badge">8GB RAM</span>
                        <span class="feature-badge">128GB</span>
                        <span class="feature-badge">6.7"</span>
                    </div>
                    <p class="px-2">
                        <span class="product-price">
                             <fmt:formatNumber value="${p.price}" type="number" pattern="#,##0" /> VND
                        </span>
                         <%-- HIỂN THỊ GIẢM GIÁ ĐỘNG --%>
                        <c:if test="${p.discountPercentag != null && p.discountPercentag > 0}">
                            <span class="badge badge-danger">Giảm <fmt:formatNumber value="${p.discountPercentag * 100}" type="number" maxFractionDigits="0"/>%</span>
                        </c:if>
                        <%-- HIỂN THỊ HẾT HÀNG --%>
                        <c:if test="${p.stock <= 0}">
                            <span class="badge badge-secondary">Hết hàng</span>
                        </c:if>
                    </p>
                    <div class="d-flex justify-content-between px-2 pb-2">
                      <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}" class="btn btn-primary">Chi tiết</a>
                      <a href="${pageContext.request.contextPath}/add-to-cart?id=${p.id}" class="btn btn-warning text-white"><i class="fas fa-shopping-cart"></i></a>
                    </div>
                  </div>
                </div>

                <c:if test="${loop.index % 4 == 3 or loop.last}">
                        </div>
                    </div>
                </c:if>
            </c:forEach>
        </div>
        <a class="carousel-control-prev" href="#productSaleCarousel" role="button" data-slide="prev">
          <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        </a>
        <a class="carousel-control-next" href="#productSaleCarousel" role="button" data-slide="next">
          <span class="carousel-control-next-icon" aria-hidden="true"></span>
        </a>
    </div>
</div>


<footer class="footer mt-5">
    <div class="container text-center">
        <p>&copy; 2025 Phone Shop. All rights reserved.</p>
        <a href="#" class="text-white-50">Chính sách bảo mật</a> | 
        <a href="#" class="text-white-50">Điều khoản sử dụng</a>
    </div>
</footer>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        // Xử lý cuộn mượt khi click vào link menu
        document.querySelectorAll('.nav-link[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                document.querySelector(this.getAttribute('href')).scrollIntoView({
                    behavior: 'smooth'
                });
            });
        });
    });
</script>

</body>
</html>