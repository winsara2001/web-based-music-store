<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="navbar.jsp"%>
<html>
<head>
    <title>My Wishlist - Music Store</title>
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

        .wishlist-container {
            max-width: 1200px;
            margin: 2rem auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            padding: 30px;
            transition: all 0.3s ease;
        }

        .wishlist-container:hover {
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

        .alert {
            padding: 16px;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
        }

        .alert-empty {
            background-color: #e9d8fd;
            color: #553c9a;
            border: 1px solid #d6bcfa;
        }

        .alert-success {
            background-color: #c6f6d5;
            color: #22543d;
            border: 1px solid #9ae6b4;
        }

        .alert-error {
            background-color: #fed7d7;
            color: #c53030;
            border: 1px solid #feb2b2;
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

        .btn-buy {
            flex: 1;
            background-color: #38a169;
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

        .btn-buy:hover {
            background-color: #2f855a;
            transform: translateY(-2px);
        }

        .btn-remove {
            flex: 1;
            background-color: #e53e3e;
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

        .btn-remove:hover {
            background-color: #c53030;
            transform: translateY(-2px);
        }

        .btn-comment {
            flex: 1;
            background-color: #3b82f6;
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

        .btn-comment:hover {
            background-color: #2563eb;
            transform: translateY(-2px);
        }

        .comment-input {
            width: 100%;
            padding: 8px;
            border: 1px solid #e2e8f0;
            border-radius: 4px;
            margin-bottom: 8px;
            font-size: 14px;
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
    <div class="wishlist-container">
        <div class="header">
            <h1><i class="fas fa-heart mr-2"></i>My Wishlist</h1>
            <p>Your saved songs</p>
        </div>

        <c:if test="${not empty emptyMusic}">
            <div class="alert alert-empty">
                <i class="fas fa-info-circle mr-2"></i>
                ${emptyMusic}
            </div>
        </c:if>

        <c:if test="${not empty success}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle mr-2"></i>
                ${success}
            </div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle mr-2"></i>
                ${error}
            </div>
        </c:if>

        <c:choose>
            <c:when test="${not empty mySongs}">
                <div class="songs-grid">
                    <c:forEach var="song" items="${mySongs}">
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
                                        <input type="hidden" name="type" value="wishlist">
                                        <button type="submit" class="btn-buy">
                                            <i class="fas fa-shopping-cart mr-1"></i> Buy
                                        </button>
                                    </form>
                                    <form action="/browse/remove/${song.MID}" method="get" style="display:inline; width:100%;">
                                        <button type="submit" class="btn-remove">
                                            <i class="fas fa-trash-alt mr-1"></i> Remove
                                        </button>
                                    </form><br>
                                    <c:choose>
                                    <c:when test="${not empty song.comment}">
                                    <form action="/browse/update/${song.MID}" method="post" style="display:inline; width:100%;">
                                    <input type="text" name="comment" value="${song.comment}" class="comment-input">
                                        <button type="submit" class="btn-comment">
                                            <i class="fas fa-comment mr-1"></i> Update
                                        </button>
                                    </form>
                                    </c:when>
                                    <c:otherwise>
                                    <form action="/browse/update/${song.MID}" method="post" style="display:inline; width:100%;">
                                    <input type="text" name="comment" placeholder="Add a comment" class="comment-input">
                                        <button type="submit" class="btn-comment">
                                            <i class="fas fa-comment mr-1"></i> Comment
                                        </button>
                                    </form>
                                    </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <i class="fas fa-heart-broken"></i>
                    <h3>Your wishlist is empty</h3>
                    <p>Start adding songs to see them here</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>