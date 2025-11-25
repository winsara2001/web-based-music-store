<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="navbar.jsp"%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Browse Music - Music Store</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #6b21a8 0%, #4c1d95 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .browse-container {
            max-width: 1200px;
            margin: 2rem auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            padding: 30px;
            transition: all 0.3s ease;
        }

        .browse-container:hover {
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
        }

        .header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .header h1 {
            font-size: 2.5rem;
            font-weight: bold;
            color: #6b21a8;
            margin-bottom: 0.5rem;
        }

        .header p {
            color: #718096;
            font-size: 1.1rem;
        }

        .search-form {
            background: #f8fafc;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 2rem;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        }

        .search-input {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 16px;
            margin-bottom: 1rem;
            transition: all 0.3s;
        }

        .search-input:focus {
            outline: none;
            border-color: #8b5cf6;
            box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.3);
        }

        .search-select {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 16px;
            margin-bottom: 1rem;
            background: white;
        }

        .search-button {
            width: 100%;
            background: #7c3aed;
            color: white;
            padding: 12px 16px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
        }

        .search-button:hover {
            background: #6d28d9;
            transform: translateY(-2px);
        }

        .songs-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
            margin-bottom: 2rem;
        }

        .song-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .song-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
        }

        .song-header {
            background: linear-gradient(135deg, #7c3aed 0%, #6d28d9 100%);
            color: white;
            padding: 15px;
            text-align: center;
        }

        .song-title {
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .song-body {
            padding: 15px;
        }

        .song-detail {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 8px;
            border-bottom: 1px solid #f1f1f1;
        }

        .detail-label {
            font-weight: 500;
            color: #718096;
        }

        .detail-value {
            color: #4a5568;
        }

        .song-price {
            font-size: 1.3rem;
            font-weight: 700;
            color: #7c3aed;
            text-align: center;
            margin: 15px 0;
        }

        .song-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }

        .btn-cart {
            flex: 1;
            background-color: #f59e0b;
            color: white;
            padding: 10px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 500;
        }

        .btn-cart:hover {
            background-color: #d97706;
            transform: translateY(-2px);
        }

        .btn-wishlist {
            flex: 1;
            background-color: #ef4444;
            color: white;
            padding: 10px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 500;
        }

        .btn-wishlist:hover {
            background-color: #dc2626;
            transform: translateY(-2px);
        }

        .empty-state {
            text-align: center;
            padding: 40px;
            color: #718096;
        }

        .empty-state i {
            font-size: 3rem;
            margin-bottom: 1rem;
            color: #a0aec0;
        }

        .alert {
            padding: 16px;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
        }

        .alert-error {
            background-color: #fed7d7;
            color: #c53030;
            border: 1px solid #feb2b2;
        }

        .alert-empty {
            background-color: #e9d8fd;
            color: #553c9a;
            border: 1px solid #d6bcfa;
        }

        @media (min-width: 768px) {
            .search-form {
                display: grid;
                grid-template-columns: 2fr 1fr 1fr;
                gap: 12px;
                align-items: end;
            }

            .search-input, .search-select, .search-button {
                margin-bottom: 0;
            }
        }

        @media (max-width: 767px) {
            .songs-grid {
                grid-template-columns: 1fr;
            }

            .song-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="browse-container">
        <div class="header">
            <h1><i class="fas fa-search mr-2"></i>Browse Music</h1>
            <p>Discover your next favorite song</p>
        </div>

        <form action="/browse/search" method="get" class="search-form">
            <input type="text" name="query" placeholder="Search for music..." class="search-input">
            <select name="searchtype" id="searchtype" class="search-select">
                <option value="song">Song</option>
                <option value="artist">Artist</option>
            </select>
            <button type="submit" class="search-button">
                <i class="fas fa-search mr-2"></i> Search
            </button>
        </form>

        <c:if test="${not empty notFound}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle mr-2"></i>
                ${notFound}
            </div>
        </c:if>

        <c:if test="${not empty emptyMusic}">
            <div class="alert alert-empty">
                <i class="fas fa-info-circle mr-2"></i>
                ${emptyMusic}
            </div>
        </c:if>

        <c:if test="${not empty songs}">
            <div class="songs-grid">
                <c:forEach var="song" items="${songs}">
                    <div class="song-card">
                        <div class="song-header">
                            <div class="song-title">${song.name}</div>
                        </div>
                        <div class="song-body">
                            <div class="song-detail">
                                <span class="detail-label">Artist:</span>
                                <span class="detail-value">${song.artist}</span>
                            </div>
                            <div class="song-detail">
                                <span class="detail-label">Band:</span>
                                <span class="detail-value">
                                    <c:choose>
                                        <c:when test="${not empty song.band}">${song.band}</c:when>
                                        <c:otherwise>—</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                            <div class="song-price">Rs ${song.price}</div>
                            <div class="song-actions">
                                <form action="/cart/add/${song.MID}" method="get" style="display:inline; width:100%;">
                                    <input type="hidden" name="type" value="browse">
                                    <button type="submit" class="btn-cart">
                                        <i class="fas fa-cart-plus mr-1"></i> Cart
                                    </button>
                                </form>
                                <form action="/browse/add/${song.MID}" method="get" style="display:inline; width:100%;">
                                    <button type="submit" class="btn-wishlist">
                                        <i class="fas fa-heart mr-1"></i> Wishlist
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>

        <c:if test="${empty songs}">
            <div class="empty-state">
                <i class="fas fa-music"></i>
                <h3>No songs found</h3>
                <p>Try searching for something else or browse our collection</p>
            </div>
        </c:if>
    </div>
</body>
</html>