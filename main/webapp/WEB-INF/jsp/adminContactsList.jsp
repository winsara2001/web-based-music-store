<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="adminnavbar.jsp"%>
<html>
<head>
    <title>Complaints Management - Admin</title>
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

        .alert {
            padding: 16px;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
        }

        .alert-success {
            background-color: #c6f6d5;
            color: #22543d;
            border: 1px solid #9ae6b4;
        }

        .complaints-container {
            max-width: 800px;
            margin: 2rem auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            padding: 30px;
            transition: all 0.3s ease;
        }

        .complaints-container:hover {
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

        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            padding: 15px;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            text-align: center;
            border-left: 4px solid #7c3aed;
        }

        .stat-number {
            font-size: 1.5rem;
            font-weight: bold;
            color: #7c3aed;
            margin-bottom: 0.25rem;
        }

        .stat-label {
            color: #718096;
            font-size: 0.8rem;
        }

        .complaints-list {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .complaint-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            border-left: 4px solid #7c3aed;
        }

        .complaint-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
        }

        .complaint-link {
            display: flex;
            align-items: center;
            text-decoration: none;
            color: #4a5568;
            font-weight: 500;
            font-size: 1.1rem;
            transition: color 0.3s;
        }

        .complaint-link:hover {
            color: #7c3aed;
        }

        .complaint-icon {
            margin-right: 12px;
            color: #7c3aed;
            font-size: 1.2rem;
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

        .empty-state h3 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
            color: #4a5568;
        }

        .empty-state p {
            color: #718096;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.75rem;
            font-weight: 500;
            margin-left: auto;
        }

        .status-pending {
            background-color: #f59e0b;
            color: white;
        }

        .status-resolved {
            background-color: #10b981;
            color: white;
        }

        .status-review {
            background-color: #3b82f6;
            color: white;
        }

        @media (max-width: 768px) {
            .complaints-container {
                padding: 20px;
            }

            .header h1 {
                font-size: 2rem;
            }

            .stats-container {
                grid-template-columns: repeat(2, 1fr);
            }
        }
    </style>
</head>
<body>
    <div class="complaints-container">
        <div class="header">
            <h1><i class="fas fa-headset mr-2"></i>Complaints Management</h1>
            <p>Manage user complaints and feedback</p>
            <c:if test="${not empty success}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle mr-2"></i>
                ${success}
            </div>
        </c:if>
        </div>

        <c:choose>
            <c:when test="${not empty contacts}">
                <div class="complaints-list">
                    <c:forEach var="contact" items="${contacts}">
                        <div class="complaint-card">
                            <a href="/admin/contacts/view/${contact.id}" class="complaint-link">
                                <i class="fas fa-envelope complaint-icon"></i>
                                ${contact.title}
                            </a>
                        </div>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-state">
                    <i class="fas fa-check-circle"></i>
                    <h3>No Complaints</h3>
                    <p>There are no complaints to display at this time</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>