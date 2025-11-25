<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="adminnavbar.jsp"%>
<html>
<head>
    <title>View Complaint - Admin</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .view-container {
            width: 100%;
            max-width: 600px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            padding: 30px;
            transition: all 0.3s ease;
        }

        .view-container:hover {
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
        }

        .header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .header h1 {
            font-size: 2rem;
            font-weight: bold;
            color: #6b21a8;
            margin-bottom: 0.5rem;
        }

        .header p {
            color: #718096;
        }

        .info-section {
            background: #f8fafc;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 1.5rem;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 1px solid #e2e8f0;
        }

        .info-label {
            font-weight: 600;
            color: #4a5568;
            display: flex;
            align-items: center;
        }

        .info-value {
            color: #2d3748;
            font-weight: 500;
        }

        .info-icon {
            margin-right: 8px;
            color: #7c3aed;
            width: 16px;
        }

        .message-section {
            margin-bottom: 2rem;
        }

        .message-label {
            display: block;
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 0.5rem;
            font-size: 1.1rem;
        }

        .message-content {
            width: 100%;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 16px;
            font-size: 16px;
            line-height: 1.5;
            color: #4a5568;
            resize: none;
            min-height: 120px;
        }

        .btn-delete {
            background: #e53e3e;
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
        }

        .btn-delete:hover {
            background: #c53030;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(229, 62, 62, 0.3);
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            margin-top: 1.5rem;
            color: #7c3aed;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }

        .back-link:hover {
            color: #6d28d9;
        }

        @media (max-width: 768px) {
            .view-container {
                padding: 20px;
            }

            .info-item {
                flex-direction: column;
                gap: 0.25rem;
            }
        }
    </style>
</head>
<body>
<div class="view-container">
    <div class="header">
        <h1><i class="fas fa-eye mr-2"></i>View Complaint</h1>
        <p>Complaint details and management</p>
    </div>

    <form action="/admin/contacts/delete/${contacts.id}" method="post" class="space-y-6">
        <div class="info-section">
            <div class="info-item">
                    <span class="info-label">
                        <i class="fas fa-user info-icon"></i>User ID:
                    </span>
                <span class="info-value">${contacts.uid}</span>
            </div>

            <div class="info-item">
                    <span class="info-label">
                        <i class="fas fa-id-card info-icon"></i>Name:
                    </span>
                <span class="info-value">${contacts.name}</span>
            </div>

            <div class="info-item">
                    <span class="info-label">
                        <i class="fas fa-hashtag info-icon"></i>Contact ID:
                    </span>
                <span class="info-value">${contacts.id}</span>
            </div>
        </div>

        <div class="info-item">
                <span class="info-label">
                    <i class="fas fa-heading info-icon"></i>Title:
                </span>
            <span class="info-value">${contacts.title}</span>
        </div>

        <div class="message-section">
            <label class="message-label">
                <i class="fas fa-envelope mr-2"></i>Message:
            </label>
            <textarea class="message-content" readonly>${contacts.message}</textarea>
        </div>

        <button type="submit" class="btn-delete" onclick="return confirm('Are you sure you want to delete this complaint? This action cannot be undone.');">
            <i class="fas fa-trash-alt mr-2"></i> Delete Complaint
        </button>
    </form>

    <a href="javascript:history.back()" class="back-link">
        <i class="fas fa-arrow-left mr-2"></i> Back to Complaints
    </a>
</div>
</body>
</html>