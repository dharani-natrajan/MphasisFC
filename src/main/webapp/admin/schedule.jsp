<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plan Schedule - Cafeteria Admin</title>
    
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- FontAwesome CDN -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            /* Colors from reference image */
            --primary-purple: #7C5CDB;
            --primary-pink: #E84393;
            --accent-cyan: #4FD1C5;
            --dark-bg: #1E1E2E;
            --darker-bg: #16161F;
            --card-bg: rgba(255, 255, 255, 0.95);
            --text-light: #E0E0E0;
            --text-muted: #A0A0B0;
            --shadow-soft: 0 8px 32px rgba(0, 0, 0, 0.3);
            --shadow-hover: 0 16px 48px rgba(124, 92, 219, 0.4);
            --gradient-purple-pink: linear-gradient(135deg, #7C5CDB, #E84393);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
            padding: 2rem 0;
        }
        
        body::before {
            content: '';
            position: fixed;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(232, 67, 147, 0.15) 0%, transparent 70%);
            animation: rotate 30s linear infinite;
            pointer-events: none;
            z-index: 0;
        }
        
        body::after {
            content: '';
            position: fixed;
            bottom: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(79, 209, 197, 0.1) 0%, transparent 70%);
            animation: rotate 40s linear infinite reverse;
            pointer-events: none;
            z-index: 0;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        /* Main Container */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 2rem;
            position: relative;
            z-index: 10;
        }
        
        /* Page Header */
        .page-header {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: var(--shadow-soft);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border: 2px solid rgba(255, 255, 255, 0.3);
            animation: slideDown 0.6s ease-out;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .page-title {
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        
        .page-title h2 {
            font-size: 2rem;
            font-weight: 700;
            background: var(--gradient-purple-pink);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin: 0;
        }
        
        .page-title i {
            font-size: 2rem;
            color: var(--primary-purple);
        }
        
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.875rem 1.75rem;
            background: rgba(108, 117, 125, 0.1);
            color: #6c757d;
            border: 2px solid rgba(108, 117, 125, 0.3);
            border-radius: 16px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        
        .back-btn:hover {
            background: rgba(108, 117, 125, 0.2);
            color: #495057;
            border-color: #6c757d;
            transform: translateY(-2px);
        }
        
        /* Content Row */
        .content-row {
            display: grid;
            grid-template-columns: 400px 1fr;
            gap: 2rem;
            animation: slideUp 0.6s ease-out 0.2s both;
        }
        
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        /* Form Card */
        .form-card {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 2rem;
            box-shadow: var(--shadow-soft);
            border: 2px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
            height: fit-content;
        }
        
        .form-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: var(--gradient-purple-pink);
        }
        
        .card-header-custom {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 2rem;
        }
        
        .card-header-custom i {
            font-size: 1.5rem;
            color: var(--primary-purple);
        }
        
        .card-header-custom h3 {
            font-size: 1.35rem;
            font-weight: 700;
            color: #2d3748;
            margin: 0;
        }
        
        /* Form Groups */
        .form-group {
            margin-bottom: 1.75rem;
        }
        
        .form-label {
            display: block;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.75rem;
            font-size: 0.95rem;
        }
        
        .required-star {
            color: var(--primary-pink);
            margin-left: 0.25rem;
        }
        
        .form-select,
        .form-control {
            width: 100%;
            padding: 1rem 1.25rem;
            border: 2px solid rgba(124, 92, 219, 0.2);
            border-radius: 16px;
            font-size: 1rem;
            font-family: 'Poppins', sans-serif;
            color: #2d3748;
            background: rgba(255, 255, 255, 0.8);
            transition: all 0.3s ease;
        }
        
        .form-select:focus,
        .form-control:focus {
            outline: none;
            border-color: var(--primary-purple);
            background: white;
            box-shadow: 0 0 0 4px rgba(124, 92, 219, 0.1);
            transform: translateY(-2px);
        }
        
        .form-select {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 16 16'%3E%3Cpath fill='%237C5CDB' d='M8 11L3 6h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 1.25rem center;
            padding-right: 3rem;
        }
        
        .form-text {
            display: block;
            margin-top: 0.5rem;
            font-size: 0.875rem;
            color: #6c757d;
        }
        
        /* Submit Button */
        .btn-submit {
            width: 100%;
            padding: 1rem 2rem;
            background: var(--gradient-purple-pink);
            color: white;
            border: none;
            border-radius: 16px;
            font-weight: 600;
            font-size: 1.05rem;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 24px rgba(124, 92, 219, 0.4);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }
        
        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 32px rgba(124, 92, 219, 0.6);
        }
        
        .btn-submit:active {
            transform: translateY(-1px);
        }
        
        /* Schedule Card */
        .schedule-card {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            box-shadow: var(--shadow-soft);
            border: 2px solid rgba(255, 255, 255, 0.3);
            position: relative;
            overflow: hidden;
        }
        
        .schedule-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(135deg, #4FD1C5, #10b981);
        }
        
        .schedule-header {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            padding: 2rem 2rem 1.5rem;
            border-bottom: 2px solid rgba(124, 92, 219, 0.1);
        }
        
        .schedule-header i {
            font-size: 1.5rem;
            color: #10b981;
        }
        
        .schedule-header h3 {
            font-size: 1.35rem;
            font-weight: 700;
            color: #2d3748;
            margin: 0;
        }
        
        /* Schedule Table */
        .schedule-table {
            width: 100%;
        }
        
        .schedule-table thead {
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.05), rgba(232, 67, 147, 0.05));
        }
        
        .schedule-table thead th {
            padding: 1.25rem 2rem;
            font-weight: 600;
            color: #2d3748;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border: none;
        }
        
        .schedule-table tbody tr {
            border-bottom: 1px solid rgba(124, 92, 219, 0.1);
            transition: all 0.3s ease;
        }
        
        .schedule-table tbody tr:hover {
            background: rgba(124, 92, 219, 0.05);
        }
        
        .schedule-table tbody tr:last-child {
            border-bottom: none;
        }
        
        .schedule-table tbody td {
            padding: 1.25rem 2rem;
            color: #2d3748;
            border: none;
        }
        
        .item-name {
            font-weight: 600;
            color: #2d3748;
        }
        
        /* Badges */
        .badge {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .badge-session {
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.15), rgba(124, 92, 219, 0.1));
            color: var(--primary-purple);
            border: 1px solid rgba(124, 92, 219, 0.3);
        }
        
        .badge-unlimited {
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.15), rgba(16, 185, 129, 0.1));
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.3);
        }
        
        .stock-count {
            font-weight: 700;
            color: var(--primary-purple);
        }
        
        /* Delete Button */
        .btn-delete {
            padding: 0.5rem 1rem;
            background: linear-gradient(135deg, rgba(239, 68, 68, 0.15), rgba(239, 68, 68, 0.1));
            color: #ef4444;
            border: 2px solid rgba(239, 68, 68, 0.3);
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.875rem;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
        }
        
        .btn-delete:hover {
            background: #ef4444;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(239, 68, 68, 0.4);
        }
        
        /* Empty State */
        .empty-state {
            padding: 4rem 2rem;
            text-align: center;
        }
        
        .empty-icon {
            width: 100px;
            height: 100px;
            margin: 0 auto 1.5rem;
            border-radius: 50%;
            background: linear-gradient(135deg, rgba(124, 92, 219, 0.1), rgba(232, 67, 147, 0.1));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            color: var(--primary-purple);
            animation: pulse-icon 2s ease-in-out infinite;
        }
        
        @keyframes pulse-icon {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }
        
        .empty-state h4 {
            font-size: 1.25rem;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 0.5rem;
        }
        
        .empty-state p {
            color: #6c757d;
            margin: 0;
        }
        
        /* Responsive Design */
        @media (max-width: 1024px) {
            .content-row {
                grid-template-columns: 1fr;
            }
        }
        
        @media (max-width: 768px) {
            .main-container {
                padding: 0 1rem;
            }
            
            .page-header {
                flex-direction: column;
                gap: 1rem;
                text-align: center;
            }
            
            .page-title h2 {
                font-size: 1.5rem;
            }
            
            .form-card,
            .schedule-card {
                padding: 1.5rem;
            }
            
            .schedule-table thead th,
            .schedule-table tbody td {
                padding: 1rem;
                font-size: 0.875rem;
            }
            
            .schedule-header {
                padding: 1.5rem 1.5rem 1rem;
            }
        }
        
        /* Loading Animation */
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        
        .btn-submit.loading {
            pointer-events: none;
            opacity: 0.7;
        }
        
        .btn-submit.loading::after {
            content: '';
            width: 16px;
            height: 16px;
            border: 2px solid white;
            border-top-color: transparent;
            border-radius: 50%;
            animation: spin 0.6s linear infinite;
            margin-left: 0.5rem;
        }
    </style>
</head>
<body>
    <div class="main-container">
        <!-- Page Header -->
        <div class="page-header">
            <div class="page-title">
                <i class="fas fa-calendar-alt"></i>
                <h2>Today's Schedule Planner</h2>
            </div>
            <a href="${pageContext.request.contextPath}/admin/dashboard-view.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
        </div>
        
        <!-- Content Row -->
        <div class="content-row">
            <!-- Left Column: Add to Schedule Form -->
            <div class="form-card">
                <div class="card-header-custom">
                    <i class="fas fa-plus-circle"></i>
                    <h3>Add to Today's Menu</h3>
                </div>
                
                <form action="${pageContext.request.contextPath}/admin/saveSchedule" method="post" id="scheduleForm">
                    <!-- Select Food Item -->
                    <div class="form-group">
                        <label class="form-label">
                            Select Food Item
                            <span class="required-star">*</span>
                        </label>
                        <select name="menuItemId" class="form-select" required>
                            <option value="" disabled selected>-- Choose from Menu --</option>
                            <c:forEach items="${menuList}" var="item">
                                <option value="${item.id}">${item.name} (Rs. ${item.price})</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <!-- Session Type -->
                    <div class="form-group">
                        <label class="form-label">
                            Session
                            <span class="required-star">*</span>
                        </label>
                        <select name="sessionType" class="form-select" required>
                            <option value="BREAKFAST">Breakfast</option>
                            <option value="LUNCH" selected>Lunch</option>
                            <option value="EVENING">Evening Snacks</option>
                        </select>
                    </div>
                    
                    <!-- Stock Quantity -->
                    <div class="form-group">
                        <label class="form-label">Stock Quantity</label>
                        <input type="number" name="stockQty" class="form-control" placeholder="Leave empty for unlimited" min="1">
                        <small class="form-text">How many portions are prepared?</small>
                    </div>
                    
                    <!-- Submit Button -->
                    <button type="submit" class="btn-submit">
                        <i class="fas fa-save"></i>
                        Add to Schedule
                    </button>
                </form>
            </div>
            
            <!-- Right Column: Live Menu for Today -->
            <div class="schedule-card">
                <div class="schedule-header">
                    <i class="fas fa-list"></i>
                    <h3>Live Menu for Today</h3>
                </div>
                
                <table class="schedule-table">
                    <thead>
                        <tr>
                            <th>Food Item</th>
                            <th>Session</th>
                            <th>Available Stock</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty scheduleList}">
                                <tr>
                                    <td colspan="4">
                                        <div class="empty-state">
                                            <div class="empty-icon">
                                                <i class="fas fa-calendar-times"></i>
                                            </div>
                                            <h4>No items scheduled yet</h4>
                                            <p>Add your first item to today's menu using the form</p>
                                        </div>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${scheduleList}" var="sch">
                                    <tr>
                                        <td class="item-name">${sch.menuItemName}</td>
                                        <td>
                                            <span class="badge badge-session">${sch.sessionType}</span>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${empty sch.stockQty}">
                                                    <span class="badge badge-unlimited">Unlimited</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="stock-count">${sch.stockQty}</span> portions
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/deleteSchedule?id=${sch.id}" 
                                               class="btn-delete" 
                                               onclick="return confirm('Remove ' + '${sch.menuItemName}' + ' from today' + String.fromCharCode(39) + 's schedule?');">
                                                <i class="fas fa-times"></i> Remove
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Form Submit Animation (NO TEMPLATE LITERALS) -->
    <script>
        document.getElementById('scheduleForm').addEventListener('submit', function(e) {
            var submitBtn = this.querySelector('.btn-submit');
            submitBtn.classList.add('loading');
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Adding...';
        });
    </script>
</body>
</html>